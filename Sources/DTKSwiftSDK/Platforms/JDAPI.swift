import Foundation

/// 京东平台 API
///
/// 提供京东平台的所有 API 方法，包括商品转链、精选商品查询、商品详情、热销商品和订单查询等。
///
/// ## 使用示例
/// ```swift
/// let client = try DTKClientBuilder(appKey: "your-app-key").build()
/// let request = JDConvertRequest(materialID: "https://item.jd.com/123456.html", unionID: "1000000001")
/// let response = try await client.jd.convert(request)
/// ```
public struct JDAPI {
    /// DTK 客户端引用
    private let client: DTKClient
    
    /// 内部初始化器
    ///
    /// - Parameter client: DTK 客户端实例
    internal init(client: DTKClient) {
        self.client = client
    }
    
    // MARK: - API Methods
    
    /// 京东转链
    ///
    /// 将商品链接或 SKU ID 转换为推广链接。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = JDConvertRequest(materialID: "https://item.jd.com/123456.html", unionID: "1000000001")
    ///     .positionID("12345")
    ///     .chainType(.short)
    /// let response = try await client.jd.convert(request)
    /// if response.isSuccess {
    ///     print("推广链接: \(response.clickURL ?? "")")
    ///     print("短链接: \(response.shortURL ?? "")")
    /// }
    /// ```
    ///
    /// - Parameter request: 京东转链请求
    /// - Returns: 转链响应，包含推广链接、短链接等信息
    /// - Throws: DTKError
    public func convert(_ request: JDConvertRequest) async throws -> JDConvertResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["materialId"] = request.materialID
        parameters["unionId"] = request.unionID
        
        if let positionID = request.positionID {
            parameters["positionId"] = positionID
        }
        if let pid = request.pid {
            parameters["pid"] = pid
        }
        if let couponURL = request.couponURL {
            parameters["couponUrl"] = couponURL
        }
        if let subUnionID = request.subUnionID {
            parameters["subUnionId"] = subUnionID
        }
        if let chainType = request.chainType {
            parameters["chainType"] = String(chainType.rawValue)
        }
        if let giftCouponKey = request.giftCouponKey {
            parameters["giftCouponKey"] = giftCouponKey
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 京粉精选商品
    ///
    /// 获取京粉精选商品列表。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = JingfenGoodsRequest(eliteID: .hotSale)
    ///     .pageIndex(1)
    ///     .pageSize(20)
    ///     .sortName(.commissionShare)
    ///     .sort(.desc)
    /// let response = try await client.jd.jingfenGoods(request)
    /// if response.isSuccess, let items = response.data {
    ///     for item in items {
    ///         print("\(item.skuName ?? ""): ¥\(item.price ?? "")")
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 京粉精选商品请求
    /// - Returns: 京粉精选商品响应，包含商品列表
    /// - Throws: DTKError
    public func jingfenGoods(_ request: JingfenGoodsRequest) async throws -> JingfenGoodsResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["eliteId"] = String(request.eliteID.rawValue)
        
        if let pageIndex = request.pageIndex {
            parameters["pageIndex"] = String(pageIndex)
        }
        if let pageSize = request.pageSize {
            parameters["pageSize"] = String(pageSize)
        }
        if let sortName = request.sortName {
            parameters["sortName"] = sortName.rawValue
        }
        if let sort = request.sort {
            parameters["sort"] = sort.rawValue
        }
        if let pid = request.pid {
            parameters["pid"] = pid
        }
        if let fields = request.fields {
            parameters["fields"] = fields
        }
        if let forbidTypes = request.forbidTypes {
            parameters["forbidTypes"] = forbidTypes
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 京东商品详情
    ///
    /// 获取京东商品详情信息。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = JDGoodsDetailRequest(skuIDs: "10025768652616,10025768652617")
    ///     .pid("联盟子推客身份标识")
    /// let response = try await client.jd.goodsDetail(request)
    /// if response.isSuccess, let items = response.data {
    ///     for item in items {
    ///         print("商品: \(item.skuName ?? "")")
    ///         print("价格: ¥\(item.price ?? "")")
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 京东商品详情请求
    /// - Returns: 京东商品详情响应，包含商品详情列表
    /// - Throws: DTKError
    public func goodsDetail(_ request: JDGoodsDetailRequest) async throws -> JDGoodsDetailResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["skuIds"] = request.skuIDs
        
        if let pid = request.pid {
            parameters["pid"] = pid
        }
        if let fields = request.fields {
            parameters["fields"] = fields
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 京东朋友圈火爆商品
    ///
    /// 获取京东朋友圈火爆商品列表。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = JDHotGoodsRequest()
    ///     .pageIndex(1)
    ///     .pageSize(20)
    ///     .keyword("手机")
    ///     .goodsType(7)
    /// let response = try await client.jd.hotGoods(request)
    /// if response.isSuccess, let items = response.data {
    ///     for item in items {
    ///         print("热销商品: \(item.skuName ?? "")")
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 京东朋友圈火爆商品请求
    /// - Returns: 京东朋友圈火爆商品响应，包含商品列表
    /// - Throws: DTKError
    public func hotGoods(_ request: JDHotGoodsRequest) async throws -> JDHotGoodsResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        
        if let pageIndex = request.pageIndex {
            parameters["pageIndex"] = String(pageIndex)
        }
        if let pageSize = request.pageSize {
            parameters["pageSize"] = String(pageSize)
        }
        if let goodsID = request.goodsID {
            parameters["goods_id"] = goodsID
        }
        if let keyword = request.keyword {
            parameters["keyword"] = keyword
        }
        if let goodsType = request.goodsType {
            parameters["goods_type"] = String(goodsType)
        }
        if let commissionRateStart = request.commissionRateStart {
            parameters["commission_rate_start"] = String(commissionRateStart)
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 京东订单查询
    ///
    /// 查询京东联盟订单。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = JDOrderQueryRequest(startTime: "2024-01-01 00:00:00")
    ///     .endTime("2024-01-31 23:59:59")
    ///     .queryType(.orderTime)
    ///     .pageNo(1)
    ///     .pageSize(100)
    /// let response = try await client.jd.queryOrders(request)
    /// if response.isSuccess, let data = response.data {
    ///     print("是否有更多: \(data.hasMore ?? false)")
    ///     if let orders = data.orders {
    ///         for order in orders {
    ///             print("订单号: \(order.orderID ?? "")")
    ///         }
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 京东订单查询请求
    /// - Returns: 京东订单查询响应，包含订单列表
    /// - Throws: DTKError
    public func queryOrders(_ request: JDOrderQueryRequest) async throws -> JDOrderResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["startTime"] = request.startTime
        
        if let endTime = request.endTime {
            parameters["endTime"] = endTime
        }
        if let queryType = request.queryType {
            parameters["type"] = String(queryType.rawValue)
        }
        if let pageNo = request.pageNo {
            parameters["pageNo"] = String(pageNo)
        }
        if let pageSize = request.pageSize {
            parameters["pageSize"] = String(pageSize)
        }
        if let childUnionID = request.childUnionID {
            parameters["childUnionId"] = childUnionID
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
}
