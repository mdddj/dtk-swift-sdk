import Foundation

/// 饿了么平台 API
///
/// 提供饿了么平台的所有 API 方法，包括商品转链、订单查询等。
///
/// ## 使用示例
/// ```swift
/// let client = try DTKClientBuilder(appKey: "your-app-key").build()
/// let request = ElemeConvertRequest(sid: "your-sid", activityId: "10144")
/// let response = try await client.eleme.convert(request)
/// ```
public struct ElemeAPI {
    /// DTK 客户端引用
    private let client: DTKClient
    
    /// 内部初始化器
    ///
    /// - Parameter client: DTK 客户端实例
    internal init(client: DTKClient) {
        self.client = client
    }
    
    // MARK: - API Methods
    
    /// 饿了么商品转链
    ///
    /// 根据饿了么活动 ID 生成联盟推广链接。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = ElemeConvertRequest(sid: "your-sid", activityId: "10144")
    ///     .customerId("100000")
    /// let response = try await client.eleme.convert(request)
    /// if let promotionResponse = response.response {
    ///     if let data = promotionResponse.data {
    ///         print("活动标题: \(data.title ?? "")")
    ///         if let link = data.link {
    ///             print("H5短链: \(link.h5ShortLink ?? "")")
    ///             print("小程序路径: \(link.wxPath ?? "")")
    ///         }
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 饿了么转链请求
    /// - Returns: 转链响应，包含推广链接和活动信息
    /// - Throws: DTKError
    public func convert(_ request: ElemeConvertRequest) async throws -> ElemeConvertResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["sid"] = request.sid
        parameters["activity_id"] = request.activityId
        
        if let customerId = request.customerId {
            parameters["customer_id"] = customerId
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 饿了么订单查询
    ///
    /// 根据订单支付时间或更新时间获取最近 90 天内的饿了么订单数据。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = ElemeOrderQueryRequest(queryType: 1, page: 1, pageSize: 20)
    ///     .timeRange(start: "2021-04-30 08:00:00", end: "2021-04-30 09:00:00")
    ///     .sid("your-sid")
    /// let response = try await client.eleme.queryOrders(request)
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
    /// - Parameter request: 饿了么订单查询请求
    /// - Returns: 订单查询响应，包含订单列表
    /// - Throws: DTKError
    public func queryOrders(_ request: ElemeOrderQueryRequest) async throws -> ElemeOrderResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["type"] = String(request.queryType)
        parameters["page"] = String(request.page)
        parameters["page_size"] = String(request.pageSize)
        parameters["san_pingtai_id"] = request.sanPingtaiId
        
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
