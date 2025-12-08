import Foundation

/// DTK 客户端构建器
///
/// 使用 Builder 模式创建 `DTKClient` 实例，支持链式调用配置各种参数。
///
/// ## 使用示例
/// ```swift
/// // 使用默认配置
/// let client = try DTKClientBuilder(appKey: "your-app-key")
///     .build()
///
/// // 自定义配置
/// let client = try DTKClientBuilder(appKey: "your-app-key")
///     .baseURL(URL(string: "https://api.example.com")!)
///     .timeout(60)
///     .retryPolicy(.aggressive)
///     .build()
/// ```
public final class DTKClientBuilder {
    // MARK: - Default Values
    
    /// 默认 API 基础 URL
    internal static let defaultBaseURL = URL(string: "https://api.zhetaoke.com:10003")!
    
    /// 默认超时时间（秒）
    internal static let defaultTimeout: TimeInterval = 30.0
    
    /// 默认重试策略
    internal static let defaultRetryPolicy: RetryPolicy = .default
    
    // MARK: - Properties
    
    /// 应用密钥（必需）
    internal let appKey: String
    
    /// API 基础 URL（可选，默认使用 defaultBaseURL）
    internal var baseURL: URL?
    
    /// 请求超时时间（可选，默认使用 defaultTimeout）
    internal var timeout: TimeInterval?
    
    /// 重试策略（可选，默认使用 defaultRetryPolicy）
    internal var retryPolicy: RetryPolicy?
    
    /// 请求日志记录器（可选）
    internal var requestLogger: DTKRequestLogger?
    
    // MARK: - Initialization
    
    /// 创建客户端构建器
    ///
    /// - Parameter appKey: 应用密钥，不能为空
    ///
    /// ## 示例
    /// ```swift
    /// let builder = DTKClientBuilder(appKey: "your-app-key")
    /// ```
    public init(appKey: String) {
        self.appKey = appKey
    }
    
    // MARK: - Builder Methods
    
    /// 设置 API 基础 URL
    ///
    /// - Parameter url: API 基础 URL
    /// - Returns: 构建器实例（支持链式调用）
    ///
    /// ## 示例
    /// ```swift
    /// let builder = DTKClientBuilder(appKey: "your-app-key")
    ///     .baseURL(URL(string: "https://api.example.com")!)
    /// ```
    @discardableResult
    public func baseURL(_ url: URL) -> Self {
        self.baseURL = url
        return self
    }
    
    /// 设置请求超时时间
    ///
    /// - Parameter timeout: 超时时间（秒），必须大于 0
    /// - Returns: 构建器实例（支持链式调用）
    ///
    /// ## 示例
    /// ```swift
    /// let builder = DTKClientBuilder(appKey: "your-app-key")
    ///     .timeout(60)
    /// ```
    @discardableResult
    public func timeout(_ timeout: TimeInterval) -> Self {
        self.timeout = timeout
        return self
    }
    
    /// 设置重试策略
    ///
    /// - Parameter policy: 重试策略
    /// - Returns: 构建器实例（支持链式调用）
    ///
    /// ## 示例
    /// ```swift
    /// let builder = DTKClientBuilder(appKey: "your-app-key")
    ///     .retryPolicy(.aggressive)
    /// ```
    @discardableResult
    public func retryPolicy(_ policy: RetryPolicy) -> Self {
        self.retryPolicy = policy
        return self
    }
    
    /// 设置请求日志记录器
    ///
    /// - Parameter logger: 日志记录器实例
    /// - Returns: 构建器实例（支持链式调用）
    ///
    /// ## 示例
    /// ```swift
    /// // 使用默认日志记录器
    /// let builder = DTKClientBuilder(appKey: "your-app-key")
    ///     .requestLogger(.basic)
    ///
    /// // 使用完整日志记录器
    /// let builder = DTKClientBuilder(appKey: "your-app-key")
    ///     .requestLogger(.body)
    ///
    /// // 使用自定义日志记录器
    /// let customLogger = DefaultDTKRequestLogger(logLevel: .headers, prefix: "[MyApp]")
    /// let builder = DTKClientBuilder(appKey: "your-app-key")
    ///     .requestLogger(customLogger)
    /// ```
    @discardableResult
    public func requestLogger(_ logger: DTKRequestLogger) -> Self {
        self.requestLogger = logger
        return self
    }
    
    // MARK: - Build Method
    
    /// 构建客户端实例
    ///
    /// 验证配置参数并创建 `DTKClient` 实例。
    /// 未设置的可选参数将使用默认值。
    ///
    /// - Returns: 配置好的 `DTKClient` 实例
    /// - Throws: `DTKError.invalidAppKey` 如果 AppKey 为空
    /// - Throws: `DTKError.validationError` 如果配置参数无效
    ///
    /// ## 示例
    /// ```swift
    /// let client = try DTKClientBuilder(appKey: "your-app-key")
    ///     .timeout(30)
    ///     .build()
    /// ```
    public func build() throws -> DTKClient {
        // 验证 AppKey
        guard !appKey.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw DTKError.invalidAppKey
        }
        
        // 验证超时时间
        if let timeout = timeout, timeout <= 0 {
            throw DTKError.validationError("超时时间必须大于 0")
        }
        
        // 验证重试策略
        if let retryPolicy = retryPolicy {
            if retryPolicy.maxRetries < 0 {
                throw DTKError.validationError("最大重试次数不能为负数")
            }
            if retryPolicy.baseDelay < 0 {
                throw DTKError.validationError("基础延迟时间不能为负数")
            }
            if retryPolicy.maxDelay < 0 {
                throw DTKError.validationError("最大延迟时间不能为负数")
            }
            if retryPolicy.baseDelay > retryPolicy.maxDelay {
                throw DTKError.validationError("基础延迟时间不能大于最大延迟时间")
            }
        }
        
        // 创建客户端
        return DTKClient(builder: self)
    }
}

// MARK: - Convenience Initializers

extension DTKClientBuilder {
    /// 创建使用默认配置的客户端
    ///
    /// 这是一个便捷方法，等同于：
    /// ```swift
    /// try DTKClientBuilder(appKey: appKey).build()
    /// ```
    ///
    /// - Parameter appKey: 应用密钥
    /// - Returns: 使用默认配置的客户端
    /// - Throws: `DTKError.invalidAppKey` 如果 AppKey 为空
    public static func defaultClient(appKey: String) throws -> DTKClient {
        return try DTKClientBuilder(appKey: appKey).build()
    }
}

// MARK: - CustomStringConvertible

extension DTKClientBuilder: CustomStringConvertible {
    /// 构建器的字符串描述
    public var description: String {
        let baseURLString = baseURL?.absoluteString ?? "default"
        let timeoutString = timeout.map { "\($0)s" } ?? "default"
        let retryPolicyString = retryPolicy?.description ?? "default"
        
        return """
        DTKClientBuilder(
            appKey: \(appKey.prefix(8))***,
            baseURL: \(baseURLString),
            timeout: \(timeoutString),
            retryPolicy: \(retryPolicyString)
        )
        """
    }
}
