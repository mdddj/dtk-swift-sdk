import Foundation

// MARK: - DTKRequest Protocol

/// 请求协议
///
/// 所有 API 请求类型都应该实现此协议。
/// 该协议定义了请求的基本属性，包括关联的响应类型、API 路径和 HTTP 方法。
///
/// ## 使用示例
///
/// ```swift
/// struct MyRequest: DTKRequest {
///     typealias Response = MyResponse
///     
///     let path = "/api/my_endpoint.ashx"
///     let method = HTTPMethod.get
///     
///     let requiredParam: String
///     var optionalParam: String?
/// }
/// ```
public protocol DTKRequest: Encodable {
    /// 关联的响应类型
    associatedtype Response: DTKResponse
    
    /// API 路径（相对于 baseURL）
    ///
    /// 例如: "/api/open_gaoyongzhuanlian.ashx"
    var path: String { get }
    
    /// HTTP 请求方法
    ///
    /// 通常为 `.get` 或 `.post`
    var method: HTTPMethod { get }
}

// MARK: - DTKResponse Protocol

/// 响应协议
///
/// 所有 API 响应类型都应该实现此协议。
/// 该协议定义了响应的基本属性，包括状态码和成功判断。
///
/// ## 使用示例
///
/// ```swift
/// struct MyResponse: DTKResponse {
///     let status: Int
///     let data: String?
///     
///     var isSuccess: Bool {
///         status == 200
///     }
/// }
/// ```
public protocol DTKResponse: Decodable {
    /// 响应状态码
    ///
    /// 通常 200 表示成功，其他值表示各种错误
    var status: Int { get }
    
    /// 判断响应是否成功
    ///
    /// 默认实现检查 status 是否为 200
    var isSuccess: Bool { get }
}

// MARK: - DTKResponse Default Implementation

extension DTKResponse {
    /// 默认的成功判断实现
    ///
    /// 当 status 为 200 时返回 true
    public var isSuccess: Bool {
        status == 200
    }
}
