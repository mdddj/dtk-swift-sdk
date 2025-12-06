import Foundation

/// 重试策略
///
/// 定义了网络请求失败时的重试行为，包括最大重试次数、延迟时间和重试条件。
/// 支持指数退避算法，避免对服务器造成过大压力。
public struct RetryPolicy {
    /// 最大重试次数
    public let maxRetries: Int
    
    /// 基础延迟时间（秒）
    ///
    /// 第一次重试的延迟时间，后续重试将使用指数退避算法计算延迟
    public let baseDelay: TimeInterval
    
    /// 最大延迟时间（秒）
    ///
    /// 限制指数退避算法计算出的延迟时间上限
    public let maxDelay: TimeInterval
    
    /// 判断错误是否应该重试的闭包
    ///
    /// - Parameter error: 发生的错误
    /// - Returns: 如果应该重试返回 `true`，否则返回 `false`
    public let shouldRetry: (Error) -> Bool
    
    /// 创建自定义重试策略
    ///
    /// - Parameters:
    ///   - maxRetries: 最大重试次数，默认为 3
    ///   - baseDelay: 基础延迟时间（秒），默认为 1.0
    ///   - maxDelay: 最大延迟时间（秒），默认为 10.0
    ///   - shouldRetry: 判断是否应该重试的闭包
    public init(
        maxRetries: Int,
        baseDelay: TimeInterval,
        maxDelay: TimeInterval,
        shouldRetry: @escaping (Error) -> Bool
    ) {
        self.maxRetries = maxRetries
        self.baseDelay = baseDelay
        self.maxDelay = maxDelay
        self.shouldRetry = shouldRetry
    }
}

// MARK: - Predefined Policies

extension RetryPolicy {
    /// 默认重试策略
    ///
    /// - 最大重试次数: 3
    /// - 基础延迟: 1.0 秒
    /// - 最大延迟: 10.0 秒
    /// - 重试条件: 网络错误和超时错误
    ///
    /// 使用指数退避算法：
    /// - 第 1 次重试: 1 秒后
    /// - 第 2 次重试: 2 秒后
    /// - 第 3 次重试: 4 秒后
    public static let `default` = RetryPolicy(
        maxRetries: 3,
        baseDelay: 1.0,
        maxDelay: 10.0,
        shouldRetry: { error in
            // 只重试网络错误和超时错误
            if let dtkError = error as? DTKError {
                return dtkError.isRetryable
            }
            
            // 对于非 DTKError，检查是否是 URLError
            if let urlError = error as? URLError {
                switch urlError.code {
                case .timedOut, .networkConnectionLost, .notConnectedToInternet,
                     .cannotFindHost, .cannotConnectToHost, .dnsLookupFailed:
                    return true
                default:
                    return false
                }
            }
            
            return false
        }
    )
    
    /// 无重试策略
    ///
    /// 不进行任何重试，请求失败后立即返回错误
    public static let none = RetryPolicy(
        maxRetries: 0,
        baseDelay: 0,
        maxDelay: 0,
        shouldRetry: { _ in false }
    )
}

// MARK: - Retry Calculation

extension RetryPolicy {
    /// 计算指定重试次数的延迟时间（使用指数退避算法）
    ///
    /// 指数退避算法公式: delay = min(baseDelay * 2^(attempt), maxDelay)
    ///
    /// - Parameter attempt: 重试次数（从 0 开始）
    /// - Returns: 延迟时间（秒）
    ///
    /// 示例（baseDelay = 1.0, maxDelay = 10.0）:
    /// - attempt 0: 1.0 秒
    /// - attempt 1: 2.0 秒
    /// - attempt 2: 4.0 秒
    /// - attempt 3: 8.0 秒
    /// - attempt 4: 10.0 秒（达到上限）
    public func delay(for attempt: Int) -> TimeInterval {
        guard attempt >= 0 else { return 0 }
        
        // 计算指数退避延迟: baseDelay * 2^attempt
        let exponentialDelay = baseDelay * pow(2.0, Double(attempt))
        
        // 限制在最大延迟时间内
        return min(exponentialDelay, maxDelay)
    }
    
    /// 判断是否应该继续重试
    ///
    /// - Parameters:
    ///   - error: 发生的错误
    ///   - attemptCount: 当前已经尝试的次数（包括首次请求）
    /// - Returns: 如果应该重试返回 `true`，否则返回 `false`
    public func shouldRetry(error: Error, attemptCount: Int) -> Bool {
        // 检查是否还有重试次数
        guard attemptCount <= maxRetries else {
            return false
        }
        
        // 检查错误类型是否可重试
        return shouldRetry(error)
    }
}

// MARK: - Custom Policies

extension RetryPolicy {
    /// 创建自定义重试策略（简化版本）
    ///
    /// 使用默认的重试条件（网络错误和超时错误）
    ///
    /// - Parameters:
    ///   - maxRetries: 最大重试次数
    ///   - baseDelay: 基础延迟时间（秒）
    ///   - maxDelay: 最大延迟时间（秒）
    /// - Returns: 自定义重试策略
    public static func custom(
        maxRetries: Int,
        baseDelay: TimeInterval = 1.0,
        maxDelay: TimeInterval = 10.0
    ) -> RetryPolicy {
        return RetryPolicy(
            maxRetries: maxRetries,
            baseDelay: baseDelay,
            maxDelay: maxDelay,
            shouldRetry: RetryPolicy.default.shouldRetry
        )
    }
    
    /// 创建激进的重试策略
    ///
    /// - 最大重试次数: 5
    /// - 基础延迟: 0.5 秒
    /// - 最大延迟: 5.0 秒
    /// - 重试条件: 与默认策略相同
    ///
    /// 适用于对延迟敏感的场景
    public static let aggressive = RetryPolicy(
        maxRetries: 5,
        baseDelay: 0.5,
        maxDelay: 5.0,
        shouldRetry: RetryPolicy.default.shouldRetry
    )
    
    /// 创建保守的重试策略
    ///
    /// - 最大重试次数: 2
    /// - 基础延迟: 2.0 秒
    /// - 最大延迟: 15.0 秒
    /// - 重试条件: 与默认策略相同
    ///
    /// 适用于对服务器压力敏感的场景
    public static let conservative = RetryPolicy(
        maxRetries: 2,
        baseDelay: 2.0,
        maxDelay: 15.0,
        shouldRetry: RetryPolicy.default.shouldRetry
    )
}

// MARK: - Equatable

extension RetryPolicy: Equatable {
    /// 比较两个重试策略是否相等
    ///
    /// 注意: 由于 `shouldRetry` 是闭包，无法直接比较，
    /// 因此只比较数值属性
    public static func == (lhs: RetryPolicy, rhs: RetryPolicy) -> Bool {
        return lhs.maxRetries == rhs.maxRetries &&
               lhs.baseDelay == rhs.baseDelay &&
               lhs.maxDelay == rhs.maxDelay
    }
}

// MARK: - CustomStringConvertible

extension RetryPolicy: CustomStringConvertible {
    /// 重试策略的字符串描述
    public var description: String {
        return "RetryPolicy(maxRetries: \(maxRetries), baseDelay: \(baseDelay)s, maxDelay: \(maxDelay)s)"
    }
}
