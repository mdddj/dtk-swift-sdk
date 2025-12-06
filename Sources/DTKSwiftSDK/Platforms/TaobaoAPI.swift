import Foundation

/// 淘宝平台 API
///
/// 提供淘宝平台的所有 API 方法，包括商品转链、订单查询、淘口令创建等。
///
/// ## 使用示例
/// ```swift
/// let client = try DTKClientBuilder(appKey: "your-app-key").build()
/// let request = ConvertByItemIDRequest(sid: "sid", pid: "pid", numIID: "123456")
/// let response = try await client.taobao.convertByItemID(request)
/// ```
public struct TaobaoAPI {
    /// DTK 客户端引用
    private let client: DTKClient
    
    /// 内部初始化器
    ///
    /// - Parameter client: DTK 客户端实例
    internal init(client: DTKClient) {
        self.client = client
    }
    
    // MARK: - API Methods
    
    /// 高佣转链 (商品ID)
    ///
    /// 将商品 ID 转换为带有高佣金的推广链接。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = ConvertByItemIDRequest(sid: "your_sid", pid: "mm_xxx_xxx_xxx", numIID: "123456789")
    ///     .relationID("your_relation_id")
    ///     .signURL(.withFullDetail)
    /// let response = try await client.taobao.convertByItemID(request)
    /// if response.isSuccess {
    ///     print("推广链接: \(response.itemURL ?? "")")
    ///     print("淘口令: \(response.tkl ?? "")")
    /// }
    /// ```
    ///
    /// - Parameter request: 高佣转链请求
    /// - Returns: 转链响应，包含推广链接、淘口令等信息
    /// - Throws: DTKError
    public func convertByItemID(_ request: ConvertByItemIDRequest) async throws -> ConvertResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["sid"] = request.sid
        parameters["pid"] = request.pid
        parameters["num_iid"] = request.numIID
        
        if let relationID = request.relationID {
            parameters["relation_id"] = relationID
        }
        if let specialID = request.specialID {
            parameters["special_id"] = specialID
        }
        if let signURL = request.signURL {
            parameters["signurl"] = String(signURL.rawValue)
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 高佣转链 (淘口令)
    ///
    /// 将淘口令转换为自己的推广淘口令。
    /// 淘口令会自动进行 URL 编码。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = ConvertByTKLRequest(sid: "your_sid", pid: "mm_xxx_xxx_xxx", tkl: "￥abc123￥")
    ///     .relationID("your_relation_id")
    /// let response = try await client.taobao.convertByTKL(request)
    /// if response.isSuccess {
    ///     print("转换后的淘口令: \(response.resultTKL ?? "")")
    ///     print("推广链接: \(response.resultURL ?? "")")
    /// }
    /// ```
    ///
    /// - Parameter request: 淘口令转链请求
    /// - Returns: 转链响应，包含转换后的淘口令和推广链接
    /// - Throws: DTKError
    public func convertByTKL(_ request: ConvertByTKLRequest) async throws -> ConvertByTKLResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["sid"] = request.sid
        parameters["pid"] = request.pid
        // 自动 URL 编码淘口令
        parameters["tkl"] = request.tkl.urlEncodedForTKL
        
        if let relationID = request.relationID {
            parameters["relation_id"] = relationID
        }
        if let unionID = request.unionID {
            parameters["union_id"] = unionID
        }
        if let positionID = request.positionID {
            parameters["position_id"] = positionID
        }
        if let customParameters = request.customParameters {
            parameters["custom_parameters"] = customParameters
        }
        if let chanTag = request.chanTag {
            parameters["chan_tag"] = chanTag
        }
        if let customerID = request.customerID {
            parameters["customer_id"] = customerID
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 批量高佣转链
    ///
    /// 同时获取多个渠道 ID 的转链结果。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = BatchConvertRequest(sid: "your_sid", pid: "mm_xxx_xxx_xxx", numIID: "123456789")
    ///     .relationIDs("rel1,rel2,rel3")
    /// let response = try await client.taobao.batchConvert(request)
    /// if response.isSuccess, let items = response.data {
    ///     for item in items {
    ///         print("渠道 \(item.relationID ?? ""): \(item.itemURL ?? "")")
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 批量转链请求
    /// - Returns: 批量转链响应，包含多个渠道的转链结果
    /// - Throws: DTKError
    public func batchConvert(_ request: BatchConvertRequest) async throws -> BatchConvertResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["sid"] = request.sid
        parameters["pid"] = request.pid
        parameters["num_iid"] = request.numIID
        
        if let relationIDs = request.relationIDs {
            parameters["relation_ids"] = relationIDs
        }
        if let signURL = request.signURL {
            parameters["signurl"] = String(signURL.rawValue)
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 订单查询
    ///
    /// 查询淘宝联盟订单。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = QueryOrdersRequest(sid: "your_sid", startTime: "2024-01-01 00:00:00")
    ///     .endTime("2024-01-31 23:59:59")
    ///     .queryType(.orderTime)
    ///     .pageNo(1)
    ///     .pageSize(20)
    /// let response = try await client.taobao.queryOrders(request)
    /// if response.isSuccess, let data = response.data {
    ///     print("是否有下一页: \(data.hasNext ?? false)")
    ///     if let orders = data.results {
    ///         for order in orders {
    ///             print("订单号: \(order.tradeID ?? "")")
    ///         }
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 订单查询请求
    /// - Returns: 订单查询响应，包含订单列表
    /// - Throws: DTKError
    public func queryOrders(_ request: QueryOrdersRequest) async throws -> QueryOrdersResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["sid"] = request.sid
        parameters["start_time"] = request.startTime
        
        if let endTime = request.endTime {
            parameters["end_time"] = endTime
        }
        if let queryType = request.queryType {
            parameters["query_type"] = String(queryType.rawValue)
        }
        if let tkStatus = request.tkStatus {
            parameters["tk_status"] = String(tkStatus)
        }
        if let pageNo = request.pageNo {
            parameters["page_no"] = String(pageNo)
        }
        if let pageSize = request.pageSize {
            parameters["page_size"] = String(pageSize)
        }
        if let relationID = request.relationID {
            parameters["relation_id"] = relationID
        }
        if let specialID = request.specialID {
            parameters["special_id"] = specialID
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 创建淘口令
    ///
    /// 生成淘口令。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = CreateTKLRequest(sid: "your_sid", pid: "mm_xxx_xxx_xxx")
    ///     .numIID("123456789")
    ///     .text("推荐好物")
    /// let response = try await client.taobao.createTKL(request)
    /// if response.isSuccess {
    ///     print("生成的淘口令: \(response.tkl ?? "")")
    /// }
    /// ```
    ///
    /// - Parameter request: 创建淘口令请求
    /// - Returns: 创建淘口令响应，包含生成的淘口令
    /// - Throws: DTKError
    public func createTKL(_ request: CreateTKLRequest) async throws -> CreateTKLResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["sid"] = request.sid
        parameters["pid"] = request.pid
        
        if let numIID = request.numIID {
            parameters["num_iid"] = numIID
        }
        if let url = request.url {
            parameters["url"] = url
        }
        if let text = request.text {
            parameters["text"] = text
        }
        if let logo = request.logo {
            parameters["logo"] = logo
        }
        if let relationID = request.relationID {
            parameters["relation_id"] = relationID
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 解析商品编号
    ///
    /// 从淘口令或链接中提取商品 ID。
    /// 内容会自动进行 URL 编码。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = ParseItemIDRequest(content: "https://item.taobao.com/item.htm?id=123456")
    /// let response = try await client.taobao.parseItemID(request)
    /// if response.isSuccess {
    ///     print("商品 ID: \(response.numIID ?? "")")
    ///     print("商品标题: \(response.title ?? "")")
    /// }
    /// ```
    ///
    /// - Parameter request: 解析商品编号请求
    /// - Returns: 解析商品编号响应，包含商品 ID 和基本信息
    /// - Throws: DTKError
    public func parseItemID(_ request: ParseItemIDRequest) async throws -> ParseItemIDResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        // 自动 URL 编码内容
        parameters["content"] = request.content.urlEncoded
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 全网搜索商品
    ///
    /// 根据关键字搜索商品，返回动态描述分≥4.6的商品列表。
    /// 搜索关键词会自动进行 URL 编码。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = SearchGoodsRequest(sid: "sid123", pid: "mm_xxx_xxx_xxx")
    ///     .keyword("内存条")
    ///     .page(1)
    ///     .pageSize(20)
    ///     .sort("sale_num_desc")
    /// let response = try await client.taobao.searchGoods(request)
    /// if response.isSuccess, let items = response.content {
    ///     for item in items {
    ///         print("\(item.title ?? ""): ¥\(item.quanhouJiage ?? "")")
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 全网搜索商品请求
    /// - Returns: 全网搜索商品响应，包含商品列表
    /// - Throws: DTKError
    public func searchGoods(_ request: SearchGoodsRequest) async throws -> SearchGoodsResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["sid"] = request.sid
        parameters["pid"] = request.pid
        
        // 自动 URL 编码搜索关键词
        if let q = request.q {
            parameters["q"] = q.urlEncoded
        }
        if let page = request.page {
            parameters["page"] = String(page)
        }
        if let pageSize = request.pageSize {
            parameters["page_size"] = String(pageSize)
        }
        if let sort = request.sort {
            parameters["sort"] = sort
        }
        if let youquan = request.youquan {
            parameters["youquan"] = youquan
        }
        if let tj = request.tj {
            parameters["tj"] = tj
        }
        if let haiwai = request.haiwai {
            parameters["haiwai"] = haiwai
        }
        // 自动 URL 编码商品所在地
        if let itemloc = request.itemloc {
            parameters["itemloc"] = itemloc.urlEncoded
        }
        if let startTKRate = request.startTKRate {
            parameters["start_tk_rate"] = startTKRate
        }
        if let endTKRate = request.endTKRate {
            parameters["end_tk_rate"] = endTKRate
        }
        if let startPrice = request.startPrice {
            parameters["start_price"] = startPrice
        }
        if let endPrice = request.endPrice {
            parameters["end_price"] = endPrice
        }
        if let filterType = request.filterType {
            parameters["type"] = filterType
        }
        if let cat = request.cat {
            parameters["cat"] = cat
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
}
