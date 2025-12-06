import Foundation

/// 美团平台 API
///
/// 提供美团平台的所有 API 方法，包括商品转链、订单查询等。
///
/// ## 使用示例
/// ```swift
/// let client = try DTKClientBuilder(appKey: "your-app-key").build()
/// let request = MeituanConvertRequest(sid: "your-sid", actId: "7")
/// let response = try await client.meituan.convert(request)
/// ```
public struct MeituanAPI {
    /// DTK 客户端引用
    private let client: DTKClient
    
    /// 内部初始化器
    ///
    /// - Parameter client: DTK 客户端实例
    internal init(client: DTKClient) {
        self.client = client
    }
    
    // MARK: - API Methods
    
    /// 美团商品转链
    ///
    /// 根据美团活动 ID 或链接生成联盟推广链接。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = MeituanConvertRequest(sid: "your-sid", actId: "7")
    ///     .linkType(2)
    ///     .customerId("100000")
    /// let response = try await client.meituan.convert(request)
    /// if let link = response.data {
    ///     print("推广链接: \(link)")
    /// }
    /// if let miniPic = response.wxMiniPic {
    ///     print("小程序二维码: \(miniPic)")
    /// }
    /// ```
    ///
    /// - Parameter request: 美团转链请求
    /// - Returns: 转链响应，包含推广链接和二维码图片
    /// - Throws: DTKError
    public func convert(_ request: MeituanConvertRequest) async throws -> MeituanConvertResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["sid"] = request.sid
        parameters["actId"] = request.actId
        
        if let linkType = request.linkType {
            parameters["linkType"] = String(linkType)
        }
        if let miniCode = request.miniCode {
            parameters["miniCode"] = miniCode
        }
        if let miniCode2 = request.miniCode2 {
            parameters["miniCode2"] = miniCode2
        }
        if let miniCode3 = request.miniCode3 {
            parameters["miniCode3"] = miniCode3
        }
        if let platform = request.platform {
            parameters["platform"] = platform
        }
        if let customerId = request.customerId {
            parameters["customer_id"] = customerId
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 美团订单查询
    ///
    /// 根据订单支付时间或更新时间获取最近 90 天内的美团订单数据。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = MeituanOrderQueryRequest(queryType: 1, page: 1, pageSize: 20)
    ///     .timeRange(start: "2021-04-30 08:00:00", end: "2021-04-30 09:00:00")
    ///     .sid("your-sid")
    /// let response = try await client.meituan.queryOrders(request)
    /// if let orders = response.content {
    ///     for order in orders {
    ///         print("订单号: \(order.orderId ?? "")")
    ///         print("订单金额: ¥\(order.payPrice ?? "")")
    ///         print("佣金: ¥\(order.profit ?? 0)")
    ///         print("订单状态: \(order.status ?? "")")
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 美团订单查询请求
    /// - Returns: 订单查询响应，包含订单列表
    /// - Throws: DTKError
    public func queryOrders(_ request: MeituanOrderQueryRequest) async throws -> MeituanOrderResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["type"] = String(request.queryType)
        parameters["page"] = String(request.page)
        parameters["page_size"] = String(request.pageSize)
        
        if let startTime = request.startTime {
            parameters["startTime"] = startTime
        }
        if let endTime = request.endTime {
            parameters["endTime"] = endTime
        }
        if let orderId = request.orderId {
            parameters["orderid"] = orderId
        }
        if let sid = request.sid {
            parameters["sid"] = sid
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
}
