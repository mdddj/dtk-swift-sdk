import Foundation

/// 抖音平台 API
///
/// 提供抖音平台的所有 API 方法，包括商品、直播间、活动转链，以及订单查询等。
///
/// ## 使用示例
/// ```swift
/// let client = try DTKClientBuilder(appKey: "your-app-key").build()
/// let request = DouyinGoodsConvertRequest(content: "https://haohuo.jinritemai.com/views/product/item2?id=3456789")
/// let response = try await client.douyin.convertGoods(request)
/// ```
public struct DouyinAPI {
    /// DTK 客户端引用
    private let client: DTKClient
    
    /// 内部初始化器
    ///
    /// - Parameter client: DTK 客户端实例
    internal init(client: DTKClient) {
        self.client = client
    }
    
    // MARK: - API Methods
    
    /// 抖音商品转链
    ///
    /// 将抖音商品 URL 或商品 ID 转换为推广链接。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = DouyinGoodsConvertRequest(content: "https://haohuo.jinritemai.com/views/product/item2?id=3456789")
    ///     .externalInfo("user123")
    /// let response = try await client.douyin.convertGoods(request)
    /// if response.isSuccess {
    ///     print("推广链接: \(response.promotionURL ?? "")")
    ///     print("商品 ID: \(response.productID ?? "")")
    /// }
    /// ```
    ///
    /// - Parameter request: 抖音商品转链请求
    /// - Returns: 转链响应，包含推广链接和商品 ID
    /// - Throws: DTKError
    public func convertGoods(_ request: DouyinGoodsConvertRequest) async throws -> DouyinGoodsConvertResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["content"] = request.content
        
        if let externalInfo = request.externalInfo {
            parameters["external_info"] = externalInfo
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 抖音直播间转链
    ///
    /// 将抖音直播间 URL 或直播间 ID 转换为推广链接。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = DouyinLiveConvertRequest(content: "https://live.douyin.com/123456")
    ///     .externalInfo("user123")
    /// let response = try await client.douyin.convertLive(request)
    /// if response.isSuccess {
    ///     print("推广链接: \(response.promotionURL ?? "")")
    ///     print("直播间 ID: \(response.roomID ?? "")")
    /// }
    /// ```
    ///
    /// - Parameter request: 抖音直播间转链请求
    /// - Returns: 转链响应，包含推广链接和直播间 ID
    /// - Throws: DTKError
    public func convertLive(_ request: DouyinLiveConvertRequest) async throws -> DouyinLiveConvertResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["content"] = request.content
        
        if let externalInfo = request.externalInfo {
            parameters["external_info"] = externalInfo
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 抖音活动转链
    ///
    /// 将抖音活动 URL 或活动 ID 转换为推广链接。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = DouyinActivityConvertRequest(content: "https://haohuo.jinritemai.com/views/activity/123456")
    ///     .externalInfo("user123")
    /// let response = try await client.douyin.convertActivity(request)
    /// if response.isSuccess {
    ///     print("推广链接: \(response.promotionURL ?? "")")
    ///     print("活动 ID: \(response.activityID ?? "")")
    /// }
    /// ```
    ///
    /// - Parameter request: 抖音活动转链请求
    /// - Returns: 转链响应，包含推广链接和活动 ID
    /// - Throws: DTKError
    public func convertActivity(_ request: DouyinActivityConvertRequest) async throws -> DouyinActivityConvertResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["content"] = request.content
        
        if let externalInfo = request.externalInfo {
            parameters["external_info"] = externalInfo
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 抖音商品搜索
    ///
    /// 根据关键词搜索抖音商品。
    /// 搜索关键词会自动进行 URL 编码。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = DouyinSearchGoodsRequest()
    ///     .keyword("手机")
    ///     .page(1)
    ///     .pageSize(20)
    ///     .sortType(1)
    /// let response = try await client.douyin.searchGoods(request)
    /// if response.isSuccess, let items = response.list {
    ///     for item in items {
    ///         print("\(item.title ?? ""): ¥\(Double(item.price ?? 0) / 100)")
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 抖音商品搜索请求
    /// - Returns: 搜索响应，包含商品列表
    /// - Throws: DTKError
    public func searchGoods(_ request: DouyinSearchGoodsRequest) async throws -> DouyinSearchGoodsResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        
        // 自动 URL 编码搜索关键词
        if let keyword = request.keyword {
            parameters["keyword"] = keyword.urlEncoded
        }
        if let page = request.page {
            parameters["page"] = String(page)
        }
        if let pageSize = request.pageSize {
            parameters["page_size"] = String(pageSize)
        }
        if let sortType = request.sortType {
            parameters["sort_type"] = String(sortType)
        }
        if let priceMin = request.priceMin {
            parameters["price_min"] = String(priceMin)
        }
        if let priceMax = request.priceMax {
            parameters["price_max"] = String(priceMax)
        }
        if let cosRatioMin = request.cosRatioMin {
            parameters["cos_ratio_min"] = String(cosRatioMin)
        }
        if let cosRatioMax = request.cosRatioMax {
            parameters["cos_ratio_max"] = String(cosRatioMax)
        }
        if let categoryID = request.categoryID {
            parameters["category_id"] = categoryID
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 抖音商品详情
    ///
    /// 获取抖音商品的详细信息。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = DouyinGoodsDetailRequest(productID: "3456789012345678901")
    /// let response = try await client.douyin.goodsDetail(request)
    /// if response.isSuccess, let detail = response.detail {
    ///     print("商品: \(detail.title ?? "")")
    ///     print("价格: ¥\(Double(detail.price ?? 0) / 100)")
    ///     print("佣金比例: \(detail.commissionRate ?? 0)%")
    /// }
    /// ```
    ///
    /// - Parameter request: 抖音商品详情请求
    /// - Returns: 商品详情响应，包含商品完整信息
    /// - Throws: DTKError
    public func goodsDetail(_ request: DouyinGoodsDetailRequest) async throws -> DouyinGoodsDetailResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["product_id"] = request.productID
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 抖音口令解析
    ///
    /// 解析抖音口令，提取商品或直播间信息。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = DouyinParseCommandRequest(content: "抖音口令内容")
    /// let response = try await client.douyin.parseCommand(request)
    /// if response.isSuccess {
    ///     if response.type == 1 {
    ///         print("商品 ID: \(response.id ?? "")")
    ///     } else if response.type == 2 {
    ///         print("直播间 ID: \(response.id ?? "")")
    ///     }
    ///     print("标题: \(response.title ?? "")")
    /// }
    /// ```
    ///
    /// - Parameter request: 抖音口令解析请求
    /// - Returns: 口令解析响应，包含解析结果
    /// - Throws: DTKError
    public func parseCommand(_ request: DouyinParseCommandRequest) async throws -> DouyinParseCommandResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["content"] = request.content
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 抖音订单查询
    ///
    /// 查询抖音推广订单。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = DouyinOrderQueryRequest(startTime: "2024-01-01 00:00:00", endTime: "2024-01-31 23:59:59")
    ///     .page(1)
    ///     .pageSize(50)
    ///     .orderType(0)
    /// let response = try await client.douyin.queryOrders(request)
    /// if response.isSuccess, let orders = response.list {
    ///     for order in orders {
    ///         print("订单号: \(order.orderID ?? "")")
    ///         print("商品: \(order.productName ?? "")")
    ///         print("订单金额: ¥\(Double(order.orderAmount ?? 0) / 100)")
    ///         print("预估佣金: ¥\(Double(order.estimatedCommission ?? 0) / 100)")
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 抖音订单查询请求
    /// - Returns: 订单查询响应，包含订单列表
    /// - Throws: DTKError
    public func queryOrders(_ request: DouyinOrderQueryRequest) async throws -> DouyinOrderQueryResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["start_time"] = request.startTime
        parameters["end_time"] = request.endTime
        
        if let page = request.page {
            parameters["page"] = String(page)
        }
        if let pageSize = request.pageSize {
            parameters["page_size"] = String(pageSize)
        }
        if let orderType = request.orderType {
            parameters["order_type"] = String(orderType)
        }
        if let queryType = request.queryType {
            parameters["query_type"] = String(queryType)
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
}
