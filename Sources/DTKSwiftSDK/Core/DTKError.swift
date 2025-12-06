import Foundation

/// DTK SDK 错误类型
///
/// 定义了 SDK 中可能出现的所有错误类型，包括网络错误、API 错误、解析错误等。
/// 所有错误都实现了 `LocalizedError` 协议，提供中文错误描述。
public enum DTKError: Error {
    /// AppKey 无效或为空
    case invalidAppKey
    
    /// URL 无效
    case invalidURL
    
    /// 网络错误
    /// - Parameter error: 底层网络错误
    case networkError(Error)
    
    /// API 业务错误
    /// - Parameters:
    ///   - code: 错误码
    ///   - message: 错误消息
    ///   - subCode: 子错误码（可选）
    ///   - subMessage: 子错误消息（可选）
    case apiError(code: Int, message: String, subCode: String?, subMessage: String?)
    
    /// JSON 解析错误
    /// - Parameter error: 底层解析错误
    case decodingError(Error)
    
    /// 参数验证错误
    /// - Parameter message: 验证错误消息
    case validationError(String)
    
    /// 请求超时
    case timeout
    
    /// 请求已取消
    case cancelled
}

// MARK: - LocalizedError

extension DTKError: LocalizedError {
    /// 错误描述（中文）
    public var errorDescription: String? {
        switch self {
        case .invalidAppKey:
            return "AppKey 不能为空"
            
        case .invalidURL:
            return "无效的 URL"
            
        case .networkError(let error):
            return "网络错误: \(error.localizedDescription)"
            
        case .apiError(let code, let message, let subCode, let subMessage):
            var description = "API 错误 [\(code)]: \(message)"
            if let subCode = subCode, let subMessage = subMessage {
                description += " (子错误 [\(subCode)]: \(subMessage))"
            }
            return description
            
        case .decodingError(let error):
            return "JSON 解析失败: \(error.localizedDescription)"
            
        case .validationError(let message):
            return "参数验证失败: \(message)"
            
        case .timeout:
            return "请求超时"
            
        case .cancelled:
            return "请求已取消"
        }
    }
    
    /// 失败原因（可选的详细描述）
    public var failureReason: String? {
        switch self {
        case .invalidAppKey:
            return "创建客户端时必须提供有效的 AppKey"
            
        case .invalidURL:
            return "无法构建有效的请求 URL，请检查参数是否正确"
            
        case .networkError:
            return "网络连接失败，请检查网络设置"
            
        case .apiError:
            return "服务器返回错误响应"
            
        case .decodingError:
            return "无法解析服务器返回的数据"
            
        case .validationError:
            return "请求参数不符合要求"
            
        case .timeout:
            return "请求在指定时间内未完成"
            
        case .cancelled:
            return "请求被用户或系统取消"
        }
    }
    
    /// 恢复建议
    public var recoverySuggestion: String? {
        switch self {
        case .invalidAppKey:
            return "请确保在创建客户端时提供了有效的 AppKey"
            
        case .invalidURL:
            return "请检查请求参数是否包含非法字符"
            
        case .networkError:
            return "请检查网络连接，然后重试"
            
        case .apiError:
            return "请检查请求参数是否正确，或联系技术支持"
            
        case .decodingError:
            return "请确保使用的是最新版本的 SDK"
            
        case .validationError:
            return "请检查并修正请求参数"
            
        case .timeout:
            return "请检查网络连接，或增加超时时间后重试"
            
        case .cancelled:
            return "如需继续，请重新发起请求"
        }
    }
}

// MARK: - Convenience Methods

extension DTKError {
    /// 从 URLError 创建 DTKError
    /// - Parameter urlError: URLError 实例
    /// - Returns: 对应的 DTKError
    public static func from(urlError: URLError) -> DTKError {
        switch urlError.code {
        case .timedOut:
            return .timeout
        case .cancelled:
            return .cancelled
        default:
            return .networkError(urlError)
        }
    }
    
    /// 从 DecodingError 创建 DTKError
    /// - Parameter decodingError: DecodingError 实例
    /// - Returns: DTKError.decodingError
    public static func from(decodingError: DecodingError) -> DTKError {
        return .decodingError(decodingError)
    }
    
    /// 创建 API 错误（简化版本，无子错误）
    /// - Parameters:
    ///   - code: 错误码
    ///   - message: 错误消息
    /// - Returns: DTKError.apiError
    public static func api(code: Int, message: String) -> DTKError {
        return .apiError(code: code, message: message, subCode: nil, subMessage: nil)
    }
    
    /// 创建参数验证错误
    /// - Parameter message: 验证错误消息
    /// - Returns: DTKError.validationError
    public static func validation(_ message: String) -> DTKError {
        return .validationError(message)
    }
}

// MARK: - Error Properties

extension DTKError {
    /// 判断错误是否可重试
    ///
    /// 网络错误和超时错误通常可以重试，而 API 错误、验证错误等不应重试
    public var isRetryable: Bool {
        switch self {
        case .networkError, .timeout:
            return true
        case .invalidAppKey, .invalidURL, .apiError, .decodingError, .validationError, .cancelled:
            return false
        }
    }
    
    /// 获取错误码（如果有）
    public var code: Int? {
        switch self {
        case .apiError(let code, _, _, _):
            return code
        default:
            return nil
        }
    }
    
    /// 获取底层错误（如果有）
    public var underlyingError: Error? {
        switch self {
        case .networkError(let error), .decodingError(let error):
            return error
        default:
            return nil
        }
    }
}

// MARK: - Equatable

extension DTKError: Equatable {
    /// 比较两个错误是否相等
    ///
    /// 注意: 对于包含底层错误的情况（networkError, decodingError），
    /// 我们比较错误的本地化描述，因为 Error 协议本身不支持 Equatable
    public static func == (lhs: DTKError, rhs: DTKError) -> Bool {
        switch (lhs, rhs) {
        case (.invalidAppKey, .invalidAppKey):
            return true
        case (.invalidURL, .invalidURL):
            return true
        case (.timeout, .timeout):
            return true
        case (.cancelled, .cancelled):
            return true
        case (.validationError(let lhsMessage), .validationError(let rhsMessage)):
            return lhsMessage == rhsMessage
        case (.apiError(let lhsCode, let lhsMessage, let lhsSubCode, let lhsSubMessage),
              .apiError(let rhsCode, let rhsMessage, let rhsSubCode, let rhsSubMessage)):
            return lhsCode == rhsCode &&
                   lhsMessage == rhsMessage &&
                   lhsSubCode == rhsSubCode &&
                   lhsSubMessage == rhsSubMessage
        case (.networkError(let lhsError), .networkError(let rhsError)):
            return lhsError.localizedDescription == rhsError.localizedDescription
        case (.decodingError(let lhsError), .decodingError(let rhsError)):
            return lhsError.localizedDescription == rhsError.localizedDescription
        default:
            return false
        }
    }
}
