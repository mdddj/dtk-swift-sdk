import Foundation

/// HTTP 客户端
///
/// 封装 URLSession，提供类型安全的 HTTP 请求功能。
/// 支持 GET 和 POST 方法，自动处理 JSON 编解码，集成重试机制和日志记录。
internal final class HTTPClient {
    // MARK: - Properties
    
    /// URLSession 实例
    private let session: URLSession
    
    /// API 基础 URL
    private let baseURL: URL
    
    /// 请求超时时间（秒）
    private let timeout: TimeInterval
    
    /// 重试策略
    private let retryPolicy: RetryPolicy
    
    /// 请求日志记录器
    private let logger: DTKRequestLogger?
    
    /// JSON 解码器
    private let decoder: JSONDecoder
    
    // MARK: - Initialization
    
    /// 创建 HTTP 客户端
    ///
    /// - Parameters:
    ///   - baseURL: API 基础 URL
    ///   - timeout: 请求超时时间（秒）
    ///   - retryPolicy: 重试策略
    ///   - logger: 请求日志记录器（可选）
    init(baseURL: URL, timeout: TimeInterval, retryPolicy: RetryPolicy, logger: DTKRequestLogger? = nil) {
        self.baseURL = baseURL
        self.timeout = timeout
        self.retryPolicy = retryPolicy
        self.logger = logger
        
        // 配置 URLSession
        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = timeout
        configuration.timeoutIntervalForResource = timeout * 2
        self.session = URLSession(configuration: configuration)
        
        // 配置 JSON 解码器
        self.decoder = JSONDecoder()
    }
    
    // MARK: - Public Methods
    
    /// 发起 GET 请求
    ///
    /// - Parameters:
    ///   - path: API 路径（相对于 baseURL）
    ///   - parameters: 查询参数
    /// - Returns: 解码后的响应对象
    /// - Throws: DTKError
    func get<T: Decodable>(
        path: String,
        parameters: [String: String]
    ) async throws -> T {
        let url = try buildURL(path: path, parameters: parameters)
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = timeout
        
        return try await executeRequest(request)
    }
    
    /// 发起 POST 请求
    ///
    /// - Parameters:
    ///   - path: API 路径（相对于 baseURL）
    ///   - parameters: 表单参数
    /// - Returns: 解码后的响应对象
    /// - Throws: DTKError
    func post<T: Decodable>(
        path: String,
        parameters: [String: String]
    ) async throws -> T {
        guard let urlComponents = URLComponents(url: baseURL.appendingPathComponent(path), resolvingAgainstBaseURL: true) else {
            throw DTKError.invalidURL
        }
        
        guard let url = urlComponents.url else {
            throw DTKError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.timeoutInterval = timeout
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        
        // 构建表单数据（使用自定义 URL 编码）
        let formData = parameters.urlQueryString
        
        request.httpBody = formData.data(using: .utf8)
        
        return try await executeRequest(request)
    }
    
    // MARK: - Private Methods
    
    /// 构建完整的请求 URL
    ///
    /// - Parameters:
    ///   - path: API 路径
    ///   - parameters: 查询参数
    /// - Returns: 完整的 URL
    /// - Throws: DTKError.invalidURL
    private func buildURL(path: String, parameters: [String: String]) throws -> URL {
        guard var urlComponents = URLComponents(url: baseURL.appendingPathComponent(path), resolvingAgainstBaseURL: true) else {
            throw DTKError.invalidURL
        }
        
        // 添加查询参数
        if !parameters.isEmpty {
            urlComponents.queryItems = parameters.map { key, value in
                URLQueryItem(name: key, value: value)
            }
        }
        
        guard let url = urlComponents.url else {
            throw DTKError.invalidURL
        }
        
        return url
    }
    
    /// 执行请求（带重试机制）
    ///
    /// - Parameter request: URLRequest
    /// - Returns: 解码后的响应对象
    /// - Throws: DTKError
    private func executeRequest<T: Decodable>(_ request: URLRequest) async throws -> T {
        return try await retryIfNeeded {
            try await self.performRequest(request)
        }
    }
    
    /// 执行单次请求
    ///
    /// - Parameter request: URLRequest
    /// - Returns: 解码后的响应对象
    /// - Throws: DTKError
    private func performRequest<T: Decodable>(_ request: URLRequest) async throws -> T {
        // 记录请求日志
        logger?.logRequest(request)
        let startTime = CFAbsoluteTimeGetCurrent()
        
        let (data, response): (Data, URLResponse)
        
        do {
            (data, response) = try await session.data(for: request)
        } catch let urlError as URLError {
            let duration = CFAbsoluteTimeGetCurrent() - startTime
            let error = DTKError.from(urlError: urlError)
            logger?.logError(error, request: request, duration: duration)
            throw error
        } catch {
            let duration = CFAbsoluteTimeGetCurrent() - startTime
            let networkError = DTKError.networkError(error)
            logger?.logError(networkError, request: request, duration: duration)
            throw networkError
        }
        
        // 检查响应状态
        guard let httpResponse = response as? HTTPURLResponse else {
            let duration = CFAbsoluteTimeGetCurrent() - startTime
            let error = DTKError.networkError(URLError(.badServerResponse))
            logger?.logError(error, request: request, duration: duration)
            throw error
        }
        
        let duration = CFAbsoluteTimeGetCurrent() - startTime
        
        // 检查 HTTP 状态码
        guard (200...299).contains(httpResponse.statusCode) else {
            // 尝试解析 API 错误响应
            if let errorResponse = try? decoder.decode(APIErrorResponse.self, from: data) {
                let error = DTKError.apiError(
                    code: errorResponse.code ?? httpResponse.statusCode,
                    message: errorResponse.message ?? "未知错误",
                    subCode: errorResponse.subCode,
                    subMessage: errorResponse.subMessage
                )
                logger?.logResponse(httpResponse, data: data, duration: duration)
                throw error
            }
            
            let error = DTKError.apiError(
                code: httpResponse.statusCode,
                message: "HTTP 错误: \(httpResponse.statusCode)",
                subCode: nil,
                subMessage: nil
            )
            logger?.logResponse(httpResponse, data: data, duration: duration)
            throw error
        }
        
        // 记录成功响应日志
        logger?.logResponse(httpResponse, data: data, duration: duration)
        
        // 解码响应数据
        do {
            let decodedResponse = try decoder.decode(T.self, from: data)
            return decodedResponse
        } catch let decodingError as DecodingError {
            throw DTKError.from(decodingError: decodingError)
        } catch {
            throw DTKError.decodingError(error)
        }
    }
    
    /// 带重试机制的操作执行
    ///
    /// 根据重试策略自动重试失败的操作，使用指数退避算法
    ///
    /// - Parameter operation: 要执行的异步操作
    /// - Returns: 操作结果
    /// - Throws: 最后一次失败的错误
    private func retryIfNeeded<T>(_ operation: @escaping () async throws -> T) async throws -> T {
        var lastError: Error?
        var attemptCount = 0
        
        while attemptCount <= retryPolicy.maxRetries {
            do {
                // 尝试执行操作
                let result = try await operation()
                return result
            } catch {
                lastError = error
                attemptCount += 1
                
                // 检查是否应该重试
                guard retryPolicy.shouldRetry(error: error, attemptCount: attemptCount) else {
                    throw error
                }
                
                // 如果还有重试次数，计算延迟并等待
                if attemptCount <= retryPolicy.maxRetries {
                    let delay = retryPolicy.delay(for: attemptCount - 1)
                    try await Task.sleep(nanoseconds: UInt64(delay * 1_000_000_000))
                }
            }
        }
        
        // 达到最大重试次数，抛出最后一次的错误
        throw lastError ?? DTKError.networkError(URLError(.unknown))
    }
}

// MARK: - API Error Response

/// API 错误响应结构
///
/// 用于解析服务器返回的错误信息
private struct APIErrorResponse: Decodable {
    let code: Int?
    let message: String?
    let subCode: String?
    let subMessage: String?
    
    private enum CodingKeys: String, CodingKey {
        case code
        case message = "msg"
        case subCode = "sub_code"
        case subMessage = "sub_msg"
    }
}
