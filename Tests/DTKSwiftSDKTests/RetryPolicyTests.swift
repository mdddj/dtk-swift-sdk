import XCTest
@testable import DTKSwiftSDK

/// 重试策略测试
final class RetryPolicyTests: XCTestCase {
    
    // MARK: - Default Policy Tests
    
    func testDefaultPolicyConfiguration() {
        let policy = RetryPolicy.default
        
        XCTAssertEqual(policy.maxRetries, 3, "默认策略应该有 3 次重试")
        XCTAssertEqual(policy.baseDelay, 1.0, "默认策略基础延迟应该是 1.0 秒")
        XCTAssertEqual(policy.maxDelay, 10.0, "默认策略最大延迟应该是 10.0 秒")
    }
    
    func testNonePolicyConfiguration() {
        let policy = RetryPolicy.none
        
        XCTAssertEqual(policy.maxRetries, 0, "无重试策略应该有 0 次重试")
        XCTAssertEqual(policy.baseDelay, 0, "无重试策略基础延迟应该是 0")
        XCTAssertEqual(policy.maxDelay, 0, "无重试策略最大延迟应该是 0")
    }
    
    // MARK: - Exponential Backoff Tests
    
    func testExponentialBackoffCalculation() {
        let policy = RetryPolicy.default
        
        // 测试指数退避算法
        XCTAssertEqual(policy.delay(for: 0), 1.0, "第 0 次重试延迟应该是 1.0 秒")
        XCTAssertEqual(policy.delay(for: 1), 2.0, "第 1 次重试延迟应该是 2.0 秒")
        XCTAssertEqual(policy.delay(for: 2), 4.0, "第 2 次重试延迟应该是 4.0 秒")
        XCTAssertEqual(policy.delay(for: 3), 8.0, "第 3 次重试延迟应该是 8.0 秒")
    }
    
    func testExponentialBackoffMaxDelay() {
        let policy = RetryPolicy.default
        
        // 测试最大延迟限制
        XCTAssertEqual(policy.delay(for: 4), 10.0, "第 4 次重试延迟应该被限制在 10.0 秒")
        XCTAssertEqual(policy.delay(for: 5), 10.0, "第 5 次重试延迟应该被限制在 10.0 秒")
        XCTAssertEqual(policy.delay(for: 10), 10.0, "第 10 次重试延迟应该被限制在 10.0 秒")
    }
    
    func testExponentialBackoffNegativeAttempt() {
        let policy = RetryPolicy.default
        
        // 测试负数尝试次数
        XCTAssertEqual(policy.delay(for: -1), 0, "负数尝试次数应该返回 0")
    }
    
    // MARK: - Retry Decision Tests
    
    func testShouldRetryNetworkError() {
        let policy = RetryPolicy.default
        let error = DTKError.networkError(URLError(.networkConnectionLost))
        
        XCTAssertTrue(policy.shouldRetry(error: error, attemptCount: 1), "网络错误应该重试")
        XCTAssertTrue(policy.shouldRetry(error: error, attemptCount: 2), "网络错误应该重试")
        XCTAssertTrue(policy.shouldRetry(error: error, attemptCount: 3), "网络错误应该重试")
    }
    
    func testShouldRetryTimeout() {
        let policy = RetryPolicy.default
        let error = DTKError.timeout
        
        XCTAssertTrue(policy.shouldRetry(error: error, attemptCount: 1), "超时错误应该重试")
    }
    
    func testShouldNotRetryAPIError() {
        let policy = RetryPolicy.default
        let error = DTKError.apiError(code: 400, message: "Bad Request", subCode: nil, subMessage: nil)
        
        XCTAssertFalse(policy.shouldRetry(error: error, attemptCount: 1), "API 错误不应该重试")
    }
    
    func testShouldNotRetryValidationError() {
        let policy = RetryPolicy.default
        let error = DTKError.validationError("Invalid parameter")
        
        XCTAssertFalse(policy.shouldRetry(error: error, attemptCount: 1), "验证错误不应该重试")
    }
    
    func testShouldNotRetryWhenMaxRetriesExceeded() {
        let policy = RetryPolicy.default
        let error = DTKError.timeout
        
        XCTAssertFalse(policy.shouldRetry(error: error, attemptCount: 4), "超过最大重试次数不应该重试")
        XCTAssertFalse(policy.shouldRetry(error: error, attemptCount: 5), "超过最大重试次数不应该重试")
    }
    
    // MARK: - Custom Policy Tests
    
    func testCustomPolicy() {
        let policy = RetryPolicy.custom(maxRetries: 5, baseDelay: 0.5, maxDelay: 5.0)
        
        XCTAssertEqual(policy.maxRetries, 5, "自定义策略应该有 5 次重试")
        XCTAssertEqual(policy.baseDelay, 0.5, "自定义策略基础延迟应该是 0.5 秒")
        XCTAssertEqual(policy.maxDelay, 5.0, "自定义策略最大延迟应该是 5.0 秒")
    }
    
    func testAggressivePolicy() {
        let policy = RetryPolicy.aggressive
        
        XCTAssertEqual(policy.maxRetries, 5, "激进策略应该有 5 次重试")
        XCTAssertEqual(policy.baseDelay, 0.5, "激进策略基础延迟应该是 0.5 秒")
        XCTAssertEqual(policy.maxDelay, 5.0, "激进策略最大延迟应该是 5.0 秒")
    }
    
    func testConservativePolicy() {
        let policy = RetryPolicy.conservative
        
        XCTAssertEqual(policy.maxRetries, 2, "保守策略应该有 2 次重试")
        XCTAssertEqual(policy.baseDelay, 2.0, "保守策略基础延迟应该是 2.0 秒")
        XCTAssertEqual(policy.maxDelay, 15.0, "保守策略最大延迟应该是 15.0 秒")
    }
    
    // MARK: - Equatable Tests
    
    func testEquality() {
        let policy1 = RetryPolicy.custom(maxRetries: 3, baseDelay: 1.0, maxDelay: 10.0)
        let policy2 = RetryPolicy.custom(maxRetries: 3, baseDelay: 1.0, maxDelay: 10.0)
        let policy3 = RetryPolicy.custom(maxRetries: 5, baseDelay: 1.0, maxDelay: 10.0)
        
        XCTAssertEqual(policy1, policy2, "相同配置的策略应该相等")
        XCTAssertNotEqual(policy1, policy3, "不同配置的策略应该不相等")
    }
    
    // MARK: - Description Tests
    
    func testDescription() {
        let policy = RetryPolicy.default
        let description = policy.description
        
        XCTAssertTrue(description.contains("RetryPolicy"), "描述应该包含 RetryPolicy")
        XCTAssertTrue(description.contains("maxRetries: 3"), "描述应该包含最大重试次数")
        XCTAssertTrue(description.contains("baseDelay: 1.0"), "描述应该包含基础延迟")
        XCTAssertTrue(description.contains("maxDelay: 10.0"), "描述应该包含最大延迟")
    }
}
