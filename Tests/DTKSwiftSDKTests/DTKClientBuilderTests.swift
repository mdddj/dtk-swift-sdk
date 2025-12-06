import XCTest
@testable import DTKSwiftSDK

/// DTKClientBuilder 测试
final class DTKClientBuilderTests: XCTestCase {
    
    // MARK: - Basic Builder Tests
    
    /// 测试使用默认配置创建客户端
    func testBuildWithDefaultConfiguration() throws {
        let appKey = "test-app-key"
        let client = try DTKClientBuilder(appKey: appKey).build()
        
        XCTAssertEqual(client.appKey, appKey)
        XCTAssertEqual(client.baseURL, DTKClientBuilder.defaultBaseURL)
        XCTAssertEqual(client.timeout, DTKClientBuilder.defaultTimeout)
        XCTAssertEqual(client.retryPolicy, DTKClientBuilder.defaultRetryPolicy)
    }
    
    /// 测试使用自定义 baseURL
    func testBuildWithCustomBaseURL() throws {
        let appKey = "test-app-key"
        let customURL = URL(string: "https://custom.api.com")!
        
        let client = try DTKClientBuilder(appKey: appKey)
            .baseURL(customURL)
            .build()
        
        XCTAssertEqual(client.baseURL, customURL)
    }
    
    /// 测试使用自定义超时时间
    func testBuildWithCustomTimeout() throws {
        let appKey = "test-app-key"
        let customTimeout: TimeInterval = 60.0
        
        let client = try DTKClientBuilder(appKey: appKey)
            .timeout(customTimeout)
            .build()
        
        XCTAssertEqual(client.timeout, customTimeout)
    }
    
    /// 测试使用自定义重试策略
    func testBuildWithCustomRetryPolicy() throws {
        let appKey = "test-app-key"
        let customPolicy = RetryPolicy.aggressive
        
        let client = try DTKClientBuilder(appKey: appKey)
            .retryPolicy(customPolicy)
            .build()
        
        XCTAssertEqual(client.retryPolicy, customPolicy)
    }
    
    // MARK: - Chain Call Tests
    
    /// 测试链式调用保留所有配置
    func testChainedConfiguration() throws {
        let appKey = "test-app-key"
        let customURL = URL(string: "https://custom.api.com")!
        let customTimeout: TimeInterval = 45.0
        let customPolicy = RetryPolicy.conservative
        
        let client = try DTKClientBuilder(appKey: appKey)
            .baseURL(customURL)
            .timeout(customTimeout)
            .retryPolicy(customPolicy)
            .build()
        
        XCTAssertEqual(client.appKey, appKey)
        XCTAssertEqual(client.baseURL, customURL)
        XCTAssertEqual(client.timeout, customTimeout)
        XCTAssertEqual(client.retryPolicy, customPolicy)
    }
    
    /// 测试链式调用顺序不影响结果
    func testChainedConfigurationOrder() throws {
        let appKey = "test-app-key"
        let customURL = URL(string: "https://custom.api.com")!
        let customTimeout: TimeInterval = 45.0
        let customPolicy = RetryPolicy.conservative
        
        // 不同的调用顺序
        let client1 = try DTKClientBuilder(appKey: appKey)
            .baseURL(customURL)
            .timeout(customTimeout)
            .retryPolicy(customPolicy)
            .build()
        
        let client2 = try DTKClientBuilder(appKey: appKey)
            .retryPolicy(customPolicy)
            .timeout(customTimeout)
            .baseURL(customURL)
            .build()
        
        XCTAssertEqual(client1.appKey, client2.appKey)
        XCTAssertEqual(client1.baseURL, client2.baseURL)
        XCTAssertEqual(client1.timeout, client2.timeout)
        XCTAssertEqual(client1.retryPolicy, client2.retryPolicy)
    }
    
    // MARK: - Validation Tests
    
    /// 测试空 AppKey 抛出错误
    func testBuildWithEmptyAppKeyThrowsError() {
        let builder = DTKClientBuilder(appKey: "")
        
        XCTAssertThrowsError(try builder.build()) { error in
            XCTAssertEqual(error as? DTKError, DTKError.invalidAppKey)
        }
    }
    
    /// 测试只包含空格的 AppKey 抛出错误
    func testBuildWithWhitespaceAppKeyThrowsError() {
        let builder = DTKClientBuilder(appKey: "   ")
        
        XCTAssertThrowsError(try builder.build()) { error in
            XCTAssertEqual(error as? DTKError, DTKError.invalidAppKey)
        }
    }
    
    /// 测试负数超时时间抛出错误
    func testBuildWithNegativeTimeoutThrowsError() {
        let builder = DTKClientBuilder(appKey: "test-app-key")
            .timeout(-1.0)
        
        XCTAssertThrowsError(try builder.build()) { error in
            if case DTKError.validationError(let message) = error {
                XCTAssertTrue(message.contains("超时时间"))
            } else {
                XCTFail("Expected validationError")
            }
        }
    }
    
    /// 测试零超时时间抛出错误
    func testBuildWithZeroTimeoutThrowsError() {
        let builder = DTKClientBuilder(appKey: "test-app-key")
            .timeout(0)
        
        XCTAssertThrowsError(try builder.build()) { error in
            if case DTKError.validationError(let message) = error {
                XCTAssertTrue(message.contains("超时时间"))
            } else {
                XCTFail("Expected validationError")
            }
        }
    }
    
    /// 测试无效的重试策略（负数最大重试次数）
    func testBuildWithInvalidRetryPolicyMaxRetriesThrowsError() {
        let invalidPolicy = RetryPolicy(
            maxRetries: -1,
            baseDelay: 1.0,
            maxDelay: 10.0,
            shouldRetry: { _ in false }
        )
        
        let builder = DTKClientBuilder(appKey: "test-app-key")
            .retryPolicy(invalidPolicy)
        
        XCTAssertThrowsError(try builder.build()) { error in
            if case DTKError.validationError(let message) = error {
                XCTAssertTrue(message.contains("重试次数"))
            } else {
                XCTFail("Expected validationError")
            }
        }
    }
    
    /// 测试无效的重试策略（负数基础延迟）
    func testBuildWithInvalidRetryPolicyBaseDelayThrowsError() {
        let invalidPolicy = RetryPolicy(
            maxRetries: 3,
            baseDelay: -1.0,
            maxDelay: 10.0,
            shouldRetry: { _ in false }
        )
        
        let builder = DTKClientBuilder(appKey: "test-app-key")
            .retryPolicy(invalidPolicy)
        
        XCTAssertThrowsError(try builder.build()) { error in
            if case DTKError.validationError(let message) = error {
                XCTAssertTrue(message.contains("基础延迟"))
            } else {
                XCTFail("Expected validationError")
            }
        }
    }
    
    /// 测试无效的重试策略（负数最大延迟）
    func testBuildWithInvalidRetryPolicyMaxDelayThrowsError() {
        let invalidPolicy = RetryPolicy(
            maxRetries: 3,
            baseDelay: 1.0,
            maxDelay: -1.0,
            shouldRetry: { _ in false }
        )
        
        let builder = DTKClientBuilder(appKey: "test-app-key")
            .retryPolicy(invalidPolicy)
        
        XCTAssertThrowsError(try builder.build()) { error in
            if case DTKError.validationError(let message) = error {
                XCTAssertTrue(message.contains("最大延迟"))
            } else {
                XCTFail("Expected validationError")
            }
        }
    }
    
    /// 测试无效的重试策略（基础延迟大于最大延迟）
    func testBuildWithInvalidRetryPolicyDelayRangeThrowsError() {
        let invalidPolicy = RetryPolicy(
            maxRetries: 3,
            baseDelay: 10.0,
            maxDelay: 5.0,
            shouldRetry: { _ in false }
        )
        
        let builder = DTKClientBuilder(appKey: "test-app-key")
            .retryPolicy(invalidPolicy)
        
        XCTAssertThrowsError(try builder.build()) { error in
            if case DTKError.validationError(let message) = error {
                XCTAssertTrue(message.contains("基础延迟") && message.contains("最大延迟"))
            } else {
                XCTFail("Expected validationError")
            }
        }
    }
    
    // MARK: - Convenience Method Tests
    
    /// 测试便捷方法创建默认客户端
    func testDefaultClientConvenienceMethod() throws {
        let appKey = "test-app-key"
        let client = try DTKClientBuilder.defaultClient(appKey: appKey)
        
        XCTAssertEqual(client.appKey, appKey)
        XCTAssertEqual(client.baseURL, DTKClientBuilder.defaultBaseURL)
        XCTAssertEqual(client.timeout, DTKClientBuilder.defaultTimeout)
        XCTAssertEqual(client.retryPolicy, DTKClientBuilder.defaultRetryPolicy)
    }
    
    /// 测试便捷方法使用空 AppKey 抛出错误
    func testDefaultClientWithEmptyAppKeyThrowsError() {
        XCTAssertThrowsError(try DTKClientBuilder.defaultClient(appKey: "")) { error in
            XCTAssertEqual(error as? DTKError, DTKError.invalidAppKey)
        }
    }
    
    // MARK: - Description Tests
    
    /// 测试构建器的字符串描述
    func testBuilderDescription() {
        let builder = DTKClientBuilder(appKey: "test-app-key-12345")
        let description = builder.description
        
        XCTAssertTrue(description.contains("DTKClientBuilder"))
        XCTAssertTrue(description.contains("test-app"))
        XCTAssertTrue(description.contains("default"))
    }
    
    /// 测试客户端的字符串描述
    func testClientDescription() throws {
        let client = try DTKClientBuilder(appKey: "test-app-key-12345").build()
        let description = client.description
        
        XCTAssertTrue(description.contains("DTKClient"))
        XCTAssertTrue(description.contains("test-app"))
    }
}
