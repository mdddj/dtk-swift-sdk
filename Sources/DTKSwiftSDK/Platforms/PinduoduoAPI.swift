import Foundation

/// 拼多多平台 API
///
/// 提供拼多多平台的所有 API 方法，包括商品转链、详情查询、订单查询等。
///
/// ## 使用示例
/// ```swift
/// let client = try DTKClientBuilder(appKey: "your-app-key").build()
/// let request = PinduoduoConvertRequest(
///     pddAppKey: "your_pdd_app_key",
///     pddAppSecret: "your_pdd_app_secret",
///     pid: "your_pid",
///     content: "453581732819"
/// )
/// let response = try await client.pinduoduo.convert(request)
/// ```
public struct PinduoduoAPI {
    /// DTK 客户端引用
    private let client: DTKClient
    
    /// 内部初始化器
    ///
    /// - Parameter client: DTK 客户端实例
    internal init(client: DTKClient) {
        self.client = client
    }
    
    // MARK: - API Methods
    
    /// 拼多多转链
    ///
    /// 将商品 ID 或推广短链转换为推广链接。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = PinduoduoConvertRequest(
    ///     pddAppKey: "your_pdd_app_key",
    ///     pddAppSecret: "your_pdd_app_secret",
    ///     pid: "your_pid",
    ///     content: "453581732819"
    /// ).customParameters("{\"uid\":\"user123\"}")
    /// let response = try await client.pinduoduo.convert(request)
    /// if response.isSuccess {
    ///     print("推广链接: \(response.mobileShortURL ?? "")")
    ///     print("短链接: \(response.shortURL ?? "")")
    /// }
    /// ```
    ///
    /// - Parameter request: 拼多多转链请求
    /// - Returns: 转链响应，包含推广链接、短链接等信息
    /// - Throws: DTKError
    public func convert(_ request: PinduoduoConvertRequest) async throws -> PinduoduoConvertResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["pdd_app_key"] = request.pddAppKey
        parameters["pdd_app_secret"] = request.pddAppSecret
        parameters["pid"] = request.pid
        parameters["content"] = request.content
        
        if let customParameters = request.customParameters {
            parameters["custom_parameters"] = customParameters
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 拼多多商品详情（简版）
    ///
    /// 获取拼多多商品的基本详情信息。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = PinduoduoGoodsDetailSimpleRequest(
    ///     pddAppKey: "your_pdd_app_key",
    ///     pddAppSecret: "your_pdd_app_secret",
    ///     pid: "your_pid",
    ///     content: "453581732819"
    /// )
    /// let response = try await client.pinduoduo.goodsDetailSimple(request)
    /// if response.isSuccess {
    ///     print("商品名称: \(response.goodsName ?? "")")
    ///     print("商品价格: \(response.minGroupPrice ?? 0) 分")
    /// }
    /// ```
    ///
    /// - Parameter request: 拼多多商品详情请求（简版）
    /// - Returns: 商品详情响应，包含基本商品信息
    /// - Throws: DTKError
    public func goodsDetailSimple(_ request: PinduoduoGoodsDetailSimpleRequest) async throws -> PinduoduoGoodsDetailSimpleResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["pdd_app_key"] = request.pddAppKey
        parameters["pdd_app_secret"] = request.pddAppSecret
        parameters["pid"] = request.pid
        parameters["content"] = request.content
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 拼多多商品详情（详版）
    ///
    /// 获取拼多多商品的详细信息，支持多种筛选条件。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = PinduoduoGoodsDetailFullRequest(
    ///     pddAppKey: "your_pdd_app_key",
    ///     pddAppSecret: "your_pdd_app_secret",
    ///     pid: "your_pid",
    ///     keyword: "453581732819"
    /// )
    /// .customParameters("{\"uid\":\"user123\"}")
    /// .sortType(2)
    /// .withCoupon(true)
    /// let response = try await client.pinduoduo.goodsDetailFull(request)
    /// if response.isSuccess, let items = response.goodsList {
    ///     for item in items {
    ///         print("商品: \(item.goodsName ?? "")")
    ///         print("价格: \(item.minGroupPrice ?? 0) 分")
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 拼多多商品详情请求（详版）
    /// - Returns: 商品详情响应，包含商品列表和筛选结果
    /// - Throws: DTKError
    public func goodsDetailFull(_ request: PinduoduoGoodsDetailFullRequest) async throws -> PinduoduoGoodsDetailFullResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["pdd_app_key"] = request.pddAppKey
        parameters["pdd_app_secret"] = request.pddAppSecret
        parameters["pid"] = request.pid
        parameters["keyword"] = request.keyword
        
        if let customParameters = request.customParameters {
            parameters["custom_parameters"] = customParameters
        }
        if let catID = request.catID {
            parameters["cat_id"] = catID
        }
        if let activityTags = request.activityTags {
            parameters["activity_tags"] = activityTags
        }
        if let blockCatPackages = request.blockCatPackages {
            parameters["block_cat_packages"] = blockCatPackages
        }
        if let blockCats = request.blockCats {
            parameters["block_cats"] = blockCats
        }
        if let isBrandGoods = request.isBrandGoods {
            parameters["is_brand_goods"] = isBrandGoods ? "true" : "false"
        }
        if let merchantType = request.merchantType {
            parameters["merchant_type"] = String(merchantType)
        }
        if let sortType = request.sortType {
            parameters["sort_type"] = String(sortType)
        }
        if let useCustomized = request.useCustomized {
            parameters["use_customized"] = useCustomized ? "true" : "false"
        }
        if let withCoupon = request.withCoupon {
            parameters["with_coupon"] = withCoupon ? "true" : "false"
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 拼多多订单查询
    ///
    /// 查询拼多多推广订单。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = PinduoduoOrderQueryRequest(
    ///     pddAppKey: "your_pdd_app_key",
    ///     pddAppSecret: "your_pdd_app_secret",
    ///     startUpdateTime: 1699200000,
    ///     endUpdateTime: 1699286400
    /// )
    /// .page(1)
    /// .pageSize(50)
    /// let response = try await client.pinduoduo.queryOrders(request)
    /// if response.isSuccess, let orders = response.orderList {
    ///     for order in orders {
    ///         print("订单号: \(order.orderSN ?? "")")
    ///         print("订单金额: \(order.orderAmount ?? 0) 分")
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 拼多多订单查询请求
    /// - Returns: 订单查询响应，包含订单列表
    /// - Throws: DTKError
    public func queryOrders(_ request: PinduoduoOrderQueryRequest) async throws -> PinduoduoOrderResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["pdd_app_key"] = request.pddAppKey
        parameters["pdd_app_secret"] = request.pddAppSecret
        parameters["start_update_time"] = String(request.startUpdateTime)
        parameters["end_update_time"] = String(request.endUpdateTime)
        
        if let queryOrderType = request.queryOrderType {
            parameters["query_order_type"] = String(queryOrderType)
        }
        if let page = request.page {
            parameters["page"] = String(page)
        }
        if let pageSize = request.pageSize {
            parameters["page_size"] = String(pageSize)
        }
        if let cashGiftOrder = request.cashGiftOrder {
            parameters["cash_gift_order"] = cashGiftOrder ? "true" : "false"
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
    
    /// 拼多多授权备案
    ///
    /// 获取授权备案 URL，用于在服务器上进行 PID 授权备案。
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = PinduoduoAuthorizeRequest(
    ///     pddAppKey: "your_pdd_app_key",
    ///     pddAppSecret: "your_pdd_app_secret",
    ///     pid: "your_pid"
    /// )
    /// .generateWeApp(true)
    /// let response = try await client.pinduoduo.authorize(request)
    /// if response.isSuccess {
    ///     print("授权 URL: \(response.authorizeURL ?? "")")
    ///     if let weAppInfo = response.weAppInfo {
    ///         print("微信小程序路径: \(weAppInfo.pagePath ?? "")")
    ///     }
    /// }
    /// ```
    ///
    /// - Parameter request: 拼多多授权备案请求
    /// - Returns: 授权备案响应，包含授权 URL 和小程序信息
    /// - Throws: DTKError
    public func authorize(_ request: PinduoduoAuthorizeRequest) async throws -> PinduoduoAuthorizeResponse {
        // 构建请求参数
        var parameters = [String: String]()
        parameters["appkey"] = client.appKey
        parameters["pdd_app_key"] = request.pddAppKey
        parameters["pdd_app_secret"] = request.pddAppSecret
        parameters["pid"] = request.pid
        
        if let customParameters = request.customParameters {
            parameters["custom_parameters"] = customParameters
        }
        if let generateQQApp = request.generateQQApp {
            parameters["generate_qq_app"] = generateQQApp ? "true" : "false"
        }
        if let generateWeApp = request.generateWeApp {
            parameters["generate_we_app"] = generateWeApp ? "true" : "false"
        }
        
        // 发起 GET 请求
        return try await client.httpClient.get(
            path: request.path,
            parameters: parameters
        )
    }
}
