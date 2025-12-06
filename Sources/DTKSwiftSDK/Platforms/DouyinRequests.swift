import Foundation

// MARK: - DouyinGoodsConvertRequest

/// 抖音商品转链请求
///
/// 将抖音商品 URL 或商品 ID 转换为推广链接
///
/// ## 使用示例
/// ```swift
/// let request = DouyinGoodsConvertRequest(content: "https://haohuo.jinritemai.com/views/product/item2?id=3456789")
///     .externalInfo("user123")
/// ```
public struct DouyinGoodsConvertRequest: DTKRequest {
    public typealias Response = DouyinGoodsConvertResponse
    
    public let path = "/api/open_douyin_goods_zhuanlian.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 商品内容，支持抖音商品 URL 或商品 ID
    public let content: String
    
    // MARK: - Optional Parameters
    
    /// 自定义参数 (可选，用于返利场景)
    /// 用于标识用户身份，最长 1000 字符
    public var externalInfo: String?
    
    // MARK: - Initialization
    
    /// 创建新的抖音商品转链请求
    ///
    /// - Parameter content: 商品 URL 或商品 ID
    public init(content: String) {
        self.content = content
    }
    
    // MARK: - Builder Methods
    
    /// 设置自定义参数 (用于返利场景)
    ///
    /// - Parameter externalInfo: 自定义参数
    /// - Returns: 更新后的请求对象
    public func externalInfo(_ externalInfo: String) -> Self {
        var copy = self
        copy.externalInfo = externalInfo
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case content
        case externalInfo = "external_info"
    }
}

// MARK: - DouyinLiveConvertRequest

/// 抖音直播间转链请求
///
/// 将抖音直播间 URL 或直播间 ID 转换为推广链接
///
/// ## 使用示例
/// ```swift
/// let request = DouyinLiveConvertRequest(content: "https://live.douyin.com/123456")
///     .externalInfo("user123")
/// ```
public struct DouyinLiveConvertRequest: DTKRequest {
    public typealias Response = DouyinLiveConvertResponse
    
    public let path = "/api/open_douyin_live_zhuanlian.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 直播间内容，支持抖音直播间 URL 或直播间 ID
    public let content: String
    
    // MARK: - Optional Parameters
    
    /// 自定义参数 (可选，用于返利场景)
    public var externalInfo: String?
    
    // MARK: - Initialization
    
    /// 创建新的抖音直播间转链请求
    ///
    /// - Parameter content: 直播间 URL 或直播间 ID
    public init(content: String) {
        self.content = content
    }
    
    // MARK: - Builder Methods
    
    /// 设置自定义参数 (用于返利场景)
    ///
    /// - Parameter externalInfo: 自定义参数
    /// - Returns: 更新后的请求对象
    public func externalInfo(_ externalInfo: String) -> Self {
        var copy = self
        copy.externalInfo = externalInfo
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case content
        case externalInfo = "external_info"
    }
}

// MARK: - DouyinActivityConvertRequest

/// 抖音活动转链请求
///
/// 将抖音活动 URL 或活动 ID 转换为推广链接
///
/// ## 使用示例
/// ```swift
/// let request = DouyinActivityConvertRequest(content: "https://haohuo.jinritemai.com/views/activity/123456")
///     .externalInfo("user123")
/// ```
public struct DouyinActivityConvertRequest: DTKRequest {
    public typealias Response = DouyinActivityConvertResponse
    
    public let path = "/api/open_douyin_activity_zhuanlian.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 活动内容，支持抖音活动 URL 或活动 ID
    public let content: String
    
    // MARK: - Optional Parameters
    
    /// 自定义参数 (可选，用于返利场景)
    public var externalInfo: String?
    
    // MARK: - Initialization
    
    /// 创建新的抖音活动转链请求
    ///
    /// - Parameter content: 活动 URL 或活动 ID
    public init(content: String) {
        self.content = content
    }
    
    // MARK: - Builder Methods
    
    /// 设置自定义参数 (用于返利场景)
    ///
    /// - Parameter externalInfo: 自定义参数
    /// - Returns: 更新后的请求对象
    public func externalInfo(_ externalInfo: String) -> Self {
        var copy = self
        copy.externalInfo = externalInfo
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case content
        case externalInfo = "external_info"
    }
}

// MARK: - DouyinSearchGoodsRequest

/// 抖音商品搜索请求
///
/// 根据关键词搜索抖音商品
///
/// ## 使用示例
/// ```swift
/// let request = DouyinSearchGoodsRequest()
///     .keyword("手机")
///     .page(1)
///     .pageSize(20)
///     .sortType(0)
/// ```
public struct DouyinSearchGoodsRequest: DTKRequest {
    public typealias Response = DouyinSearchGoodsResponse
    
    public let path = "/api/open_douyin_goods_search.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Optional Parameters
    
    /// 搜索关键词 (可选)
    public var keyword: String?
    
    /// 页码 (可选，从 1 开始，默认 1)
    public var page: Int?
    
    /// 每页数量 (可选，默认 20，最大 100)
    public var pageSize: Int?
    
    /// 排序方式 (可选)
    /// 0-综合排序，1-销量从高到低，2-价格从低到高，3-价格从高到低
    public var sortType: Int?
    
    /// 价格区间最低价 (可选，单位：分)
    public var priceMin: Int?
    
    /// 价格区间最高价 (可选，单位：分)
    public var priceMax: Int?
    
    /// 佣金比例最低值 (可选，单位：1%，如 10 表示 10%)
    public var cosRatioMin: Int?
    
    /// 佣金比例最高值 (可选，单位：1%，如 50 表示 50%)
    public var cosRatioMax: Int?
    
    /// 商品类目 ID (可选)
    public var categoryID: String?
    
    // MARK: - Initialization
    
    /// 创建新的抖音商品搜索请求
    public init() {}
    
    // MARK: - Builder Methods
    
    /// 设置搜索关键词
    ///
    /// - Parameter keyword: 搜索关键词
    /// - Returns: 更新后的请求对象
    public func keyword(_ keyword: String) -> Self {
        var copy = self
        copy.keyword = keyword
        return copy
    }
    
    /// 设置页码
    ///
    /// - Parameter page: 页码 (从 1 开始)
    /// - Returns: 更新后的请求对象
    public func page(_ page: Int) -> Self {
        var copy = self
        copy.page = page
        return copy
    }
    
    /// 设置每页数量
    ///
    /// - Parameter pageSize: 每页数量 (最大 100)
    /// - Returns: 更新后的请求对象
    public func pageSize(_ pageSize: Int) -> Self {
        var copy = self
        copy.pageSize = pageSize
        return copy
    }
    
    /// 设置排序方式
    ///
    /// - Parameter sortType: 排序方式 (0-综合，1-销量，2-价格升序，3-价格降序)
    /// - Returns: 更新后的请求对象
    public func sortType(_ sortType: Int) -> Self {
        var copy = self
        copy.sortType = sortType
        return copy
    }
    
    /// 设置价格区间
    ///
    /// - Parameters:
    ///   - min: 最低价 (单位：分)
    ///   - max: 最高价 (单位：分)
    /// - Returns: 更新后的请求对象
    public func priceRange(min: Int, max: Int) -> Self {
        var copy = self
        copy.priceMin = min
        copy.priceMax = max
        return copy
    }
    
    /// 设置佣金比例区间
    ///
    /// - Parameters:
    ///   - min: 最低佣金比例 (单位：1%)
    ///   - max: 最高佣金比例 (单位：1%)
    /// - Returns: 更新后的请求对象
    public func commissionRatioRange(min: Int, max: Int) -> Self {
        var copy = self
        copy.cosRatioMin = min
        copy.cosRatioMax = max
        return copy
    }
    
    /// 设置商品类目 ID
    ///
    /// - Parameter categoryID: 商品类目 ID
    /// - Returns: 更新后的请求对象
    public func categoryID(_ categoryID: String) -> Self {
        var copy = self
        copy.categoryID = categoryID
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case keyword
        case page
        case pageSize = "page_size"
        case sortType = "sort_type"
        case priceMin = "price_min"
        case priceMax = "price_max"
        case cosRatioMin = "cos_ratio_min"
        case cosRatioMax = "cos_ratio_max"
        case categoryID = "category_id"
    }
}

// MARK: - DouyinGoodsDetailRequest

/// 抖音商品详情请求
///
/// 获取抖音商品的详细信息
///
/// ## 使用示例
/// ```swift
/// let request = DouyinGoodsDetailRequest(productID: "3456789012345678901")
/// ```
public struct DouyinGoodsDetailRequest: DTKRequest {
    public typealias Response = DouyinGoodsDetailResponse
    
    public let path = "/api/open_douyin_goods_detail.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 商品 ID
    public let productID: String
    
    // MARK: - Initialization
    
    /// 创建新的抖音商品详情请求
    ///
    /// - Parameter productID: 商品 ID
    public init(productID: String) {
        self.productID = productID
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case productID = "product_id"
    }
}

// MARK: - DouyinParseCommandRequest

/// 抖音口令解析请求
///
/// 解析抖音口令，提取商品或直播间信息
///
/// ## 使用示例
/// ```swift
/// let request = DouyinParseCommandRequest(content: "抖音口令内容")
/// ```
public struct DouyinParseCommandRequest: DTKRequest {
    public typealias Response = DouyinParseCommandResponse
    
    public let path = "/api/open_douyin_parse_command.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 抖音口令内容
    public let content: String
    
    // MARK: - Initialization
    
    /// 创建新的抖音口令解析请求
    ///
    /// - Parameter content: 抖音口令内容
    public init(content: String) {
        self.content = content
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case content
    }
}

// MARK: - DouyinOrderQueryRequest

/// 抖音订单查询请求
///
/// 查询抖音推广订单
///
/// ## 使用示例
/// ```swift
/// let request = DouyinOrderQueryRequest(startTime: "2024-01-01 00:00:00", endTime: "2024-01-31 23:59:59")
///     .page(1)
///     .pageSize(50)
///     .orderType(0)
/// ```
public struct DouyinOrderQueryRequest: DTKRequest {
    public typealias Response = DouyinOrderQueryResponse
    
    public let path = "/api/open_douyin_dingdan.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 查询开始时间 (格式: yyyy-MM-dd HH:mm:ss)
    public let startTime: String
    
    /// 查询结束时间 (格式: yyyy-MM-dd HH:mm:ss)
    public let endTime: String
    
    // MARK: - Optional Parameters
    
    /// 页码 (可选，从 1 开始，默认 1)
    public var page: Int?
    
    /// 每页数量 (可选，默认 20，最大 100)
    public var pageSize: Int?
    
    /// 订单类型 (可选)
    /// 0-全部订单，1-商品订单，2-直播间订单
    public var orderType: Int?
    
    /// 查询时间类型 (可选)
    /// 1-按订单创建时间查询，2-按订单更新时间查询
    public var queryType: Int?
    
    // MARK: - Initialization
    
    /// 创建新的抖音订单查询请求
    ///
    /// - Parameters:
    ///   - startTime: 查询开始时间
    ///   - endTime: 查询结束时间
    public init(startTime: String, endTime: String) {
        self.startTime = startTime
        self.endTime = endTime
    }
    
    // MARK: - Builder Methods
    
    /// 设置页码
    ///
    /// - Parameter page: 页码 (从 1 开始)
    /// - Returns: 更新后的请求对象
    public func page(_ page: Int) -> Self {
        var copy = self
        copy.page = page
        return copy
    }
    
    /// 设置每页数量
    ///
    /// - Parameter pageSize: 每页数量 (最大 100)
    /// - Returns: 更新后的请求对象
    public func pageSize(_ pageSize: Int) -> Self {
        var copy = self
        copy.pageSize = pageSize
        return copy
    }
    
    /// 设置订单类型
    ///
    /// - Parameter orderType: 订单类型 (0-全部，1-商品，2-直播间)
    /// - Returns: 更新后的请求对象
    public func orderType(_ orderType: Int) -> Self {
        var copy = self
        copy.orderType = orderType
        return copy
    }
    
    /// 设置查询时间类型
    ///
    /// - Parameter queryType: 查询时间类型 (1-创建时间，2-更新时间)
    /// - Returns: 更新后的请求对象
    public func queryType(_ queryType: Int) -> Self {
        var copy = self
        copy.queryType = queryType
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case startTime = "start_time"
        case endTime = "end_time"
        case page
        case pageSize = "page_size"
        case orderType = "order_type"
        case queryType = "query_type"
    }
}
