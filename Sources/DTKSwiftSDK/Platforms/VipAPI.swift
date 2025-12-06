import Foundation

/// 唯品会平台 API
///
/// 提供唯品会平台的所有 API 方法，包括商品转链、账号授权、订单查询和商品搜索等。
///
/// ## 使用示例
/// ```swift
/// let client = try DTKClientBuilder(appKey: "your-app-key").build()
/// let request = VipConvertRequest(sid: "your-sid", url: "6919173790682972930")
/// let response = try await client.vip.convert(request)
/// ```
public struct VipAPI {
    /// DTK 客户端引用
    private let client: DTKClient
    
    /// 内部初始化器
    ///
    /// - Parameter client: DTK 客户端实例
    internal init(client: DTKClient) {
        self.client = client
    }
    
    // MARK: - API Methods
    
    /// 唯品会商品转链
    ///
    /// 根据唯品会商品 ID 或链接生成联盟推广链接。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = VipConvertRequest(sid: "your-sid", url: "6919173790682972930")
    ///     .chanTag("your_pid")
    ///     .statParam("custom_param")
    /// let response = try await client.vip.convert(request)
    /// if let result = response.result, let urlList = result.urlInfoList {
    ///     for urlInfo in urlList {
    ///         print("推广链接: \(urlInfo.url ?? "")")
    ///         print("长链接: \(urlInfo.longUrl ?? "")")
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 唯品会转链请求
    /// - Returns: 转链响应，包含推广链接列表
    /// - Throws: DTKError
    public func convert(_ request: VipConvertRequest) async throws -> VipConvertResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["sid"] = request.sid
        parameters["url"] = request.url
        
        if let chanTag = request.chanTag {
            parameters["chanTag"] = chanTag
        }
        if let statParam = request.statParam {
            parameters["statParam"] = statParam
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 唯品会账号授权
    ///
    /// 获取唯品会账号授权 URL，用户访问该 URL 完成授权后，授权信息将返回至回调地址。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = VipAuthorizeRequest(backurl: "https://www.example.com/callback")
    /// let response = try await client.vip.authorize(request)
    /// if let url = response.url {
    ///     print("授权 URL: \(url)")
    ///     // 引导用户访问此 URL 完成授权
    /// }
    /// ```
    ///
    /// - Parameter request: 唯品会账号授权请求
    /// - Returns: 授权响应，包含授权 URL
    /// - Throws: DTKError
    public func authorize(_ request: VipAuthorizeRequest) async throws -> VipAuthorizeResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["backurl"] = request.backurl
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 唯品会授权列表查询
    ///
    /// 获取唯品会账户授权列表，可以查询所有授权账号或指定 SID 的账号信息。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = VipAuthorizeListRequest()
    ///     .page(1)
    ///     .expireDay(3)
    /// let response = try await client.vip.authorizeList(request)
    /// if let accounts = response.data {
    ///     for account in accounts {
    ///         print("SID: \(account.sid ?? "")")
    ///         print("账号: \(account.account ?? "")")
    ///         print("过期时间: \(account.expireTime ?? "")")
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 唯品会授权列表查询请求
    /// - Returns: 授权列表响应，包含授权账号信息
    /// - Throws: DTKError
    public func authorizeList(_ request: VipAuthorizeListRequest) async throws -> VipAuthorizeListResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        
        if let page = request.page {
            parameters["page"] = String(page)
        }
        if let expireDay = request.expireDay {
            parameters["expire_day"] = String(expireDay)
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
    
    /// 唯品会订单查询
    ///
    /// 查询唯品会推广订单列表，支持按订单状态、时间范围等条件筛选。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = VipOrderQueryRequest(sid: "your-sid")
    ///     .page(1)
    ///     .pageSize(20)
    ///     .status(2)
    ///     .orderTimeRange(start: 1609459200000, end: 1612137599000)
    /// let response = try await client.vip.queryOrders(request)
    /// if let result = response.result, let orders = result.orderInfoList {
    ///     for order in orders {
    ///         print("订单号: \(order.orderSn ?? "")")
    ///         print("商品: \(order.goodsName ?? "")")
    ///         print("订单金额: ¥\(order.orderAmount ?? "")")
    ///         print("佣金: ¥\(order.commission ?? "")")
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 唯品会订单查询请求
    /// - Returns: 订单查询响应，包含订单列表
    /// - Throws: DTKError
    public func queryOrders(_ request: VipOrderQueryRequest) async throws -> VipOrderResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["sid"] = request.sid
        
        if let status = request.status {
            parameters["status"] = String(status)
        }
        if let orderTimeStart = request.orderTimeStart {
            parameters["orderTimeStart"] = String(orderTimeStart)
        }
        if let orderTimeEnd = request.orderTimeEnd {
            parameters["orderTimeEnd"] = String(orderTimeEnd)
        }
        if let updateTimeStart = request.updateTimeStart {
            parameters["updateTimeStart"] = String(updateTimeStart)
        }
        if let updateTimeEnd = request.updateTimeEnd {
            parameters["updateTimeEnd"] = String(updateTimeEnd)
        }
        if let page = request.page {
            parameters["page"] = String(page)
        }
        if let pageSize = request.pageSize {
            parameters["pageSize"] = String(pageSize)
        }
        if let orderSnList = request.orderSnList {
            parameters["orderSnList"] = orderSnList
        }
        if let chanTag = request.chanTag {
            parameters["chanTag"] = chanTag
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 唯品会商品详情 (V2 版本)
    ///
    /// 根据商品 ID 或链接获取商品详情信息，支持查询轮播图、详情图、库存、评价等扩展信息。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = VipGoodsDetailRequest(sid: "your-sid", id: "6919173790682972930")
    ///     .queryDetail(true)
    ///     .queryStock(true)
    ///     .extendSku(true)
    /// let response = try await client.vip.goodsDetail(request)
    /// if let goods = response.result {
    ///     for item in goods {
    ///         print("商品: \(item.goodsName ?? "")")
    ///         print("市场价: ¥\(item.marketPrice ?? "")")
    ///         print("唯品价: ¥\(item.vipPrice ?? "")")
    ///         print("佣金比例: \(item.commissionRate ?? "")%")
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 唯品会商品详情请求
    /// - Returns: 商品详情响应，包含商品完整信息
    /// - Throws: DTKError
    public func goodsDetail(_ request: VipGoodsDetailRequest) async throws -> VipGoodsDetailResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["sid"] = request.sid
        parameters["id"] = request.id
        
        if let queryDetail = request.queryDetail {
            parameters["queryDetail"] = queryDetail ? "true" : "false"
        }
        if let queryStock = request.queryStock {
            parameters["queryStock"] = queryStock ? "true" : "false"
        }
        if let queryReputation = request.queryReputation {
            parameters["queryReputation"] = queryReputation ? "true" : "false"
        }
        if let queryStoreServiceCapability = request.queryStoreServiceCapability {
            parameters["queryStoreServiceCapability"] = queryStoreServiceCapability ? "true" : "false"
        }
        if let queryPMSAct = request.queryPMSAct {
            parameters["queryPMSAct"] = queryPMSAct ? "true" : "false"
        }
        if let extendBySpu = request.extendBySpu {
            parameters["extendBySpu"] = extendBySpu ? "true" : "false"
        }
        if let queryExclusiveCoupon = request.queryExclusiveCoupon {
            parameters["queryExclusiveCoupon"] = queryExclusiveCoupon ? "true" : "false"
        }
        if let extendSku = request.extendSku {
            parameters["extendSku"] = extendSku ? "true" : "false"
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 唯品会商品搜索
    ///
    /// 根据关键词搜索唯品会商品列表，支持按价格、折扣、销量等排序。
    /// 搜索关键词会自动进行 URL 编码。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = VipSearchGoodsRequest(sid: "your-sid", keyword: "球鞋")
    ///     .page(1)
    ///     .pageSize(20)
    ///     .fieldName("PRICE")
    ///     .order(0)
    ///     .priceRange(start: "100", end: "500")
    /// let response = try await client.vip.searchGoods(request)
    /// if let result = response.result, let goods = result.goodsInfoList {
    ///     for item in goods {
    ///         print("\(item.goodsName ?? ""): ¥\(item.vipPrice ?? "")")
    ///         print("佣金: ¥\(item.commission ?? "")")
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 唯品会商品搜索请求
    /// - Returns: 搜索响应，包含商品列表
    /// - Throws: DTKError
    public func searchGoods(_ request: VipSearchGoodsRequest) async throws -> VipSearchGoodsResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["sid"] = request.sid
        
        // 自动 URL 编码搜索关键词
        parameters["keyword"] = request.keyword.urlEncoded
        
        if let fieldName = request.fieldName {
            parameters["fieldName"] = fieldName
        }
        if let order = request.order {
            parameters["order"] = String(order)
        }
        if let page = request.page {
            parameters["page"] = String(page)
        }
        if let pageSize = request.pageSize {
            parameters["pageSize"] = String(pageSize)
        }
        if let priceStart = request.priceStart {
            parameters["priceStart"] = priceStart
        }
        if let priceEnd = request.priceEnd {
            parameters["priceEnd"] = priceEnd
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
}
