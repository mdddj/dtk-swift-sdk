import Foundation

// MARK: - Log Level

/// 日志级别
///
/// 定义日志记录的详细程度
public enum DTKLogLevel: Int, Comparable, Sendable {
    /// 不记录任何日志
    case none = 0
    /// 仅记录基本信息（URL、方法、状态码）
    case basic = 1
    /// 记录请求和响应头
    case headers = 2
    /// 记录完整信息（包括请求体和响应体）
    case body = 3
    
    public static func < (lhs: DTKLogLevel, rhs: DTKLogLevel) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

// MARK: - Request Logger Protocol

/// 请求日志记录器协议
///
/// 实现此协议以自定义日志记录行为。
/// SDK 提供了默认实现 `DefaultDTKRequestLogger`。
///
/// ## 使用示例
/// ```swift
/// class MyLogger: DTKRequestLogger {
///     var logLevel: DTKLogLevel = .body
///     
///     func logRequest(_ request: URLRequest) {
///         // 自定义请求日志
///     }
///     
///     func logResponse(_ response: HTTPURLResponse, data: Data?, duration: TimeInterval) {
///         // 自定义响应日志
///     }
///     
///     func logError(_ error: Error, request: URLRequest, duration: TimeInterval) {
///         // 自定义错误日志
///     }
/// }
/// ```
public protocol DTKRequestLogger: AnyObject, Sendable {
    /// 日志级别
    var logLevel: DTKLogLevel { get }
    
    /// 记录请求信息
    ///
    /// - Parameter request: 即将发送的请求
    func logRequest(_ request: URLRequest)
    
    /// 记录响应信息
    ///
    /// - Parameters:
    ///   - response: HTTP 响应
    ///   - data: 响应数据
    ///   - duration: 请求耗时（秒）
    func logResponse(_ response: HTTPURLResponse, data: Data?, duration: TimeInterval)
    
    /// 记录错误信息
    ///
    /// - Parameters:
    ///   - error: 发生的错误
    ///   - request: 原始请求
    ///   - duration: 请求耗时（秒）
    func logError(_ error: Error, request: URLRequest, duration: TimeInterval)
}

// MARK: - Default Logger Implementation

/// 默认请求日志记录器
///
/// 提供开箱即用的日志记录功能，输出到控制台。
/// 支持不同的日志级别以控制输出详细程度。
///
/// ## 使用示例
/// ```swift
/// let logger = DefaultDTKRequestLogger(logLevel: .body)
/// let client = try DTKClientBuilder(appKey: "your-app-key")
///     .requestLogger(logger)
///     .build()
/// ```
public final class DefaultDTKRequestLogger: DTKRequestLogger, @unchecked Sendable {
    // MARK: - Properties
    
    /// 日志级别
    public let logLevel: DTKLogLevel
    
    /// 日志前缀标识
    private let prefix: String
    
    /// 日期格式化器
    private let dateFormatter: DateFormatter
    
    // MARK: - Initialization
    
    /// 创建默认日志记录器
    ///
    /// - Parameters:
    ///   - logLevel: 日志级别，默认为 `.basic`
    ///   - prefix: 日志前缀，默认为 "[DTK]"
    public init(logLevel: DTKLogLevel = .basic, prefix: String = "[DTK]") {
        self.logLevel = logLevel
        self.prefix = prefix
        self.dateFormatter = DateFormatter()
        self.dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss.SSS"
    }
    
    // MARK: - DTKRequestLogger
    
    public func logRequest(_ request: URLRequest) {
        guard logLevel >= .basic else { return }
        
        let timestamp = dateFormatter.string(from: Date())
        let method = request.httpMethod ?? "UNKNOWN"
        let url = request.url?.absoluteString ?? "unknown"
        
        print("\(prefix) [\(timestamp)] --> \(method) \(url)")
        
        if logLevel >= .headers {
            logHeaders(request.allHTTPHeaderFields, title: "Request Headers")
        }
        
        if logLevel >= .body, let body = request.httpBody {
            logBody(body, title: "Request Body")
        }
    }
    
    public func logResponse(_ response: HTTPURLResponse, data: Data?, duration: TimeInterval) {
        guard logLevel >= .basic else { return }
        
        let timestamp = dateFormatter.string(from: Date())
        let statusCode = response.statusCode
        let url = response.url?.absoluteString ?? "unknown"
        let durationMs = String(format: "%.2f", duration * 1000)
        
        let statusEmoji = (200...299).contains(statusCode) ? "✅" : "❌"
        print("\(prefix) [\(timestamp)] <-- \(statusCode) \(statusEmoji) \(url) (\(durationMs)ms)")
        
        if logLevel >= .headers {
            logHeaders(response.allHeaderFields as? [String: String], title: "Response Headers")
        }
        
        if logLevel >= .body, let data = data {
            logBody(data, title: "Response Body")
        }
    }
    
    public func logError(_ error: Error, request: URLRequest, duration: TimeInterval) {
        guard logLevel >= .basic else { return }
        
        let timestamp = dateFormatter.string(from: Date())
        let method = request.httpMethod ?? "UNKNOWN"
        let url = request.url?.absoluteString ?? "unknown"
        let durationMs = String(format: "%.2f", duration * 1000)
        
        print("\(prefix) [\(timestamp)] <-- ❌ ERROR \(method) \(url) (\(durationMs)ms)")
        print("\(prefix)     Error: \(error.localizedDescription)")
        
        if let dtkError = error as? DTKError {
            print("\(prefix)     DTKError: \(dtkError)")
        }
    }
    
    // MARK: - Private Methods
    
    private func logHeaders(_ headers: [String: String]?, title: String) {
        guard let headers = headers, !headers.isEmpty else { return }
        
        print("\(prefix)     \(title):")
        for (key, value) in headers.sorted(by: { $0.key < $1.key }) {
            // 隐藏敏感信息
            let displayValue = sensitiveHeaders.contains(key.lowercased()) ? "***" : value
            print("\(prefix)       \(key): \(displayValue)")
        }
    }
    
    private func logBody(_ data: Data, title: String) {
        print("\(prefix)     \(title):")
        
        if let jsonObject = try? JSONSerialization.jsonObject(with: data),
           let prettyData = try? JSONSerialization.data(withJSONObject: jsonObject, options: .prettyPrinted),
           let prettyString = String(data: prettyData, encoding: .utf8) {
            // 格式化 JSON 输出
            let lines = prettyString.components(separatedBy: .newlines)
            for line in lines {
                print("\(prefix)       \(line)")
            }
        } else if let string = String(data: data, encoding: .utf8) {
            // 普通文本输出（截断过长内容）
            let maxLength = 1000
            let displayString = string.count > maxLength 
                ? String(string.prefix(maxLength)) + "... [truncated]"
                : string
            print("\(prefix)       \(displayString)")
        } else {
            print("\(prefix)       [Binary data: \(data.count) bytes]")
        }
    }
    
    /// 敏感请求头列表（值会被隐藏）
    private let sensitiveHeaders: Set<String> = [
        "authorization",
        "x-api-key",
        "api-key",
        "token",
        "cookie",
        "set-cookie"
    ]
}

// MARK: - Convenience Factory Methods

extension DTKRequestLogger where Self == DefaultDTKRequestLogger {
    /// 创建基本级别的日志记录器
    public static var basic: DefaultDTKRequestLogger {
        DefaultDTKRequestLogger(logLevel: .basic)
    }
    
    /// 创建包含请求头的日志记录器
    public static var headers: DefaultDTKRequestLogger {
        DefaultDTKRequestLogger(logLevel: .headers)
    }
    
    /// 创建完整日志记录器（包含请求体和响应体）
    public static var body: DefaultDTKRequestLogger {
        DefaultDTKRequestLogger(logLevel: .body)
    }
}
