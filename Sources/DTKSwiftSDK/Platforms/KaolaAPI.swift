import Foundation

/// 考拉平台 API
///
/// 提供考拉平台的所有 API 方法，包括商品转链、精选商品、商品搜索、订单查询等。
///
/// ## 使用示例
/// ```swift
/// let client = try DTKClientBuilder(appKey: "your-app-key").build()
/// let request = KaolaConvertRequest(sid: "your-sid", targetUrl: "6919173790682972930")
/// let response = try await client.kaola.convert(request)
/// ```
public struct KaolaAPI {
    /// DTK 客户端引用
    private let client: DTKClient
    
    /// 内部初始化器
    ///
    /// - Parameter client: DTK 客户端实例
    internal init(client: DTKClient) {
        self.client = client
    }
    
    // MARK: - API Methods
    
    /// 考拉商品转链
    ///
    /// 根据考拉商品 ID 或链接生成推广链接。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = KaolaConvertRequest(sid: "your-sid", targetUrl: "6919173790682972930")
    ///     .trackingCode2("12345")
    /// let response = try await client.kaola.convert(request)
    /// if let results = response.data {
    ///     for result in results {
    ///         print("原始链接: \(result.originalLink ?? "")")
    ///         print("推广长链接: \(result.shareLink ?? "")")
    ///         print("推广短链接: \(result.shortLink ?? "")")
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 考拉转链请求
    /// - Returns: 转链响应，包含原始链接、推广长链接和推广短链接
    /// - Throws: DTKError
    public func convert(_ request: KaolaConvertRequest) async throws -> KaolaConvertResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["sid"] = request.sid
        parameters["targetUrl"] = request.targetUrl
        
        if let trackingCode2 = request.trackingCode2 {
            parameters["trackingCode2"] = trackingCode2
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 考拉精选商品列表
    ///
    /// 获取考拉精选商品列表，只返回商品 ID 列表。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = KaolaGoodsListRequest(poolName: "1")  // 1-每日平价商品
    ///     .pageNo(1)
    ///     .pageSize(20)
    /// let response = try await client.kaola.goodsList(request)
    /// if let data = response.data, let goodsIds = data.goodsIdList {
    ///     print("商品 ID 列表: \(goodsIds)")
    ///     print("总记录数: \(data.totalRecord ?? 0)")
    /// }
    /// ```
    ///
    /// - Parameter request: 考拉精选商品列表请求
    /// - Returns: 精选商品列表响应，包含商品 ID 列表
    /// - Throws: DTKError
    public func goodsList(_ request: KaolaGoodsListRequest) async throws -> KaolaGoodsListResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["poolName"] = request.poolName
        
        if let pageNo = request.pageNo {
            parameters["pageNo"] = String(pageNo)
        }
        if let pageSize = request.pageSize {
            parameters["pageSize"] = String(pageSize)
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 考拉商品搜索
    ///
    /// 根据关键词搜索考拉商品列表。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = KaolaSearchGoodsRequest(keyword: "球鞋")
    ///     .sortType("2")  // 销量排序
    ///     .desc(true)
    ///     .pageNo(1)
    ///     .pageSize(20)
    /// let response = try await client.kaola.searchGoods(request)
    /// if let data = response.data, let goods = data.dataList {
    ///     for item in goods {
    ///         print("商品 ID: \(item.goodsId ?? 0)")
    ///         if let baseInfo = item.baseInfo {
    ///             print("商品标题: \(baseInfo.goodsTitle ?? "")")
    ///             print("品牌: \(baseInfo.brandName ?? "")")
    ///         }
    ///         if let priceInfo = item.priceInfo {
    ///             print("当前价格: ¥\(priceInfo.currentPrice ?? 0)")
    ///         }
    ///         if let commissionInfo = item.commissionInfo {
    ///             print("佣金比例: \(commissionInfo.commissionRate ?? 0)")
    ///         }
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 考拉商品搜索请求
    /// - Returns: 商品搜索响应，包含商品列表
    /// - Throws: DTKError
    public func searchGoods(_ request: KaolaSearchGoodsRequest) async throws -> KaolaSearchGoodsResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["keyWord"] = request.keyword
        
        if let sortType = request.sortType {
            parameters["type"] = sortType
        }
        if let desc = request.desc {
            parameters["desc"] = desc
        }
        if let pageNo = request.pageNo {
            parameters["pageNo"] = String(pageNo)
        }
        if let pageSize = request.pageSize {
            parameters["pageSize"] = String(pageSize)
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 考拉订单查询
    ///
    /// 查询考拉推广订单列表。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = KaolaOrderQueryRequest(queryType: "1", page: 1, pageSize: 50)
    ///     .timeRange(start: "2023-01-01 00:00:00", end: "2023-01-31 23:59:59")
    /// let response = try await client.kaola.queryOrders(request)
    /// if let data = response.data, let orders = data.orderList {
    ///     for order in orders {
    ///         print("订单号: \(order.orderSn ?? "")")
    ///         print("商品名称: \(order.goodsName ?? "")")
    ///         print("订单金额: ¥\(order.orderAmount ?? "")")
    ///         print("佣金金额: ¥\(order.commission ?? "")")
    ///         print("订单状态: \(order.statusName ?? "")")
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 考拉订单查询请求
    /// - Returns: 订单查询响应，包含订单列表
    /// - Throws: DTKError
    public func queryOrders(_ request: KaolaOrderQueryRequest) async throws -> KaolaOrderResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["type"] = request.queryType
        parameters["page"] = String(request.page)
        parameters["page_size"] = String(request.pageSize)
        
        if let startTime = request.startTime {
            parameters["startTime"] = startTime
        }
        if let endTime = request.endTime {
            parameters["endTime"] = endTime
        }
        if let orderSn = request.orderSn {
            parameters["orderSn"] = orderSn
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
}
