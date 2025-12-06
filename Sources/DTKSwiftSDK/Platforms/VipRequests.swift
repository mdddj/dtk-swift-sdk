import Foundation

// MARK: - VipConvertRequest

/// 唯品会商品转链请求
///
/// 根据唯品会商品 ID 或链接生成联盟推广链接
///
/// ## 使用示例
/// ```swift
/// let request = VipConvertRequest(sid: "your-sid", url: "6919173790682972930")
///     .chanTag("your_pid")
///     .statParam("custom_param")
/// ```
public struct VipConvertRequest: DTKRequest {
    public typealias Response = VipConvertResponse
    
    public let path = "/api/open_vip_genByVIPUrlWithOauth.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 唯品会账号授权 SID
    public let sid: String
    
    /// 唯品会商品 ID 或链接
    /// 商品 ID 例子: 6919173790682972930
    /// 链接例子: https://t.vip.com/URKiMYwbrW6
    public let url: String
    
    // MARK: - Optional Parameters
    
    /// 渠道标识，即推广位 PID (可选)
    public var chanTag: String?
    
    /// 自定义渠道统计参数 (可选，最大长度 256 字符)
    public var statParam: String?
    
    // MARK: - Initialization
    
    /// 创建新的唯品会转链请求
    ///
    /// - Parameters:
    ///   - sid: 唯品会账号授权 SID
    ///   - url: 唯品会商品 ID 或链接
    public init(sid: String, url: String) {
        self.sid = sid
        self.url = url
    }
    
    // MARK: - Builder Methods
    
    /// 设置渠道标识 (推广位 PID)
    ///
    /// - Parameter chanTag: 渠道标识
    /// - Returns: 更新后的请求对象
    public func chanTag(_ chanTag: String) -> Self {
        var copy = self
        copy.chanTag = chanTag
        return copy
    }
    
    /// 设置自定义渠道统计参数
    ///
    /// - Parameter statParam: 自定义参数
    /// - Returns: 更新后的请求对象
    public func statParam(_ statParam: String) -> Self {
        var copy = self
        copy.statParam = statParam
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case sid
        case url
        case chanTag
        case statParam
    }
}

// MARK: - VipAuthorizeRequest

/// 唯品会账号授权请求
///
/// 获取唯品会账号授权 URL
///
/// ## 使用示例
/// ```swift
/// let request = VipAuthorizeRequest(backurl: "https://www.example.com/callback")
/// ```
public struct VipAuthorizeRequest: DTKRequest {
    public typealias Response = VipAuthorizeResponse
    
    public let path = "/api/vip_shouquan.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 授权回调地址
    /// 唯品会账号授权后，将授权信息返回至此回调地址
    /// 回调地址必须以 http:// 或 https:// 开头
    public let backurl: String
    
    // MARK: - Initialization
    
    /// 创建新的唯品会账号授权请求
    ///
    /// - Parameter backurl: 授权回调地址
    public init(backurl: String) {
        self.backurl = backurl
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case backurl
    }
}

// MARK: - VipAuthorizeListRequest

/// 唯品会授权列表查询请求
///
/// 获取唯品会账户授权列表
///
/// ## 使用示例
/// ```swift
/// let request = VipAuthorizeListRequest()
///     .page(1)
///     .expireDay(3)
/// ```
public struct VipAuthorizeListRequest: DTKRequest {
    public typealias Response = VipAuthorizeListResponse
    
    public let path = "/api/vip_shouquaninfo.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Optional Parameters
    
    /// 页码 (可选，每页最多返回 100 个)
    public var page: Int?
    
    /// 还剩下几天授权过期 (可选，取值范围 0-7)
    /// 比如值为 3，表示获取还剩下 3 天授权过期的账号信息
    public var expireDay: Int?
    
    /// 唯品会账号授权 SID (可选，查询指定账号)
    public var sid: String?
    
    // MARK: - Initialization
    
    /// 创建新的唯品会授权列表查询请求
    public init() {}
    
    // MARK: - Builder Methods
    
    /// 设置页码
    ///
    /// - Parameter page: 页码
    /// - Returns: 更新后的请求对象
    public func page(_ page: Int) -> Self {
        var copy = self
        copy.page = page
        return copy
    }
    
    /// 设置过期天数筛选
    ///
    /// - Parameter expireDay: 过期天数 (0-7)
    /// - Returns: 更新后的请求对象
    public func expireDay(_ expireDay: Int) -> Self {
        var copy = self
        copy.expireDay = expireDay
        return copy
    }
    
    /// 设置指定 SID 查询
    ///
    /// - Parameter sid: 唯品会账号授权 SID
    /// - Returns: 更新后的请求对象
    public func sid(_ sid: String) -> Self {
        var copy = self
        copy.sid = sid
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case page
        case expireDay = "expire_day"
        case sid
    }
}

// MARK: - VipOrderQueryRequest

/// 唯品会订单查询请求
///
/// 查询唯品会推广订单列表
///
/// ## 使用示例
/// ```swift
/// let request = VipOrderQueryRequest(sid: "your-sid")
///     .page(1)
///     .pageSize(20)
///     .status(2)
/// ```
public struct VipOrderQueryRequest: DTKRequest {
    public typealias Response = VipOrderResponse
    
    public let path = "/api/open_vip_orderListWithOauth.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 唯品会账号授权 SID
    public let sid: String
    
    // MARK: - Optional Parameters
    
    /// 订单状态 (可选): 0-不合格，1-待定，2-已完结
    /// 不设置默认代表全部状态
    public var status: Int?
    
    /// 订单时间起始 (可选，13 位毫秒级时间戳)
    public var orderTimeStart: Int64?
    
    /// 订单时间结束 (可选，13 位毫秒级时间戳)
    public var orderTimeEnd: Int64?
    
    /// 更新时间起始 (可选，13 位毫秒级时间戳)
    public var updateTimeStart: Int64?
    
    /// 更新时间结束 (可选，13 位毫秒级时间戳)
    public var updateTimeEnd: Int64?
    
    /// 页码 (可选，从 1 开始)
    public var page: Int?
    
    /// 每页数量 (可选，默认 20)
    public var pageSize: Int?
    
    /// 订单号列表 (可选，多个订单号用英文逗号分隔)
    /// 传入订单号列表时，订单时间和更新时间区间可不传入
    public var orderSnList: String?
    
    /// 渠道标识，即推广位 PID (可选)
    public var chanTag: String?
    
    // MARK: - Initialization
    
    /// 创建新的唯品会订单查询请求
    ///
    /// - Parameter sid: 唯品会账号授权 SID
    public init(sid: String) {
        self.sid = sid
    }
    
    // MARK: - Builder Methods
    
    /// 设置订单状态
    ///
    /// - Parameter status: 订单状态 (0-不合格，1-待定，2-已完结)
    /// - Returns: 更新后的请求对象
    public func status(_ status: Int) -> Self {
        var copy = self
        copy.status = status
        return copy
    }
    
    /// 设置订单时间范围
    ///
    /// - Parameters:
    ///   - start: 开始时间 (13 位毫秒级时间戳)
    ///   - end: 结束时间 (13 位毫秒级时间戳)
    /// - Returns: 更新后的请求对象
    public func orderTimeRange(start: Int64, end: Int64) -> Self {
        var copy = self
        copy.orderTimeStart = start
        copy.orderTimeEnd = end
        return copy
    }
    
    /// 设置更新时间范围
    ///
    /// - Parameters:
    ///   - start: 开始时间 (13 位毫秒级时间戳)
    ///   - end: 结束时间 (13 位毫秒级时间戳)
    /// - Returns: 更新后的请求对象
    public func updateTimeRange(start: Int64, end: Int64) -> Self {
        var copy = self
        copy.updateTimeStart = start
        copy.updateTimeEnd = end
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
    /// - Parameter pageSize: 每页数量
    /// - Returns: 更新后的请求对象
    public func pageSize(_ pageSize: Int) -> Self {
        var copy = self
        copy.pageSize = pageSize
        return copy
    }
    
    /// 设置订单号列表
    ///
    /// - Parameter orderSnList: 订单号列表 (多个订单号用英文逗号分隔)
    /// - Returns: 更新后的请求对象
    public func orderSnList(_ orderSnList: String) -> Self {
        var copy = self
        copy.orderSnList = orderSnList
        return copy
    }
    
    /// 设置渠道标识
    ///
    /// - Parameter chanTag: 渠道标识
    /// - Returns: 更新后的请求对象
    public func chanTag(_ chanTag: String) -> Self {
        var copy = self
        copy.chanTag = chanTag
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case sid
        case status
        case orderTimeStart
        case orderTimeEnd
        case updateTimeStart
        case updateTimeEnd
        case page
        case pageSize
        case orderSnList
        case chanTag
    }
}

// MARK: - VipGoodsDetailRequest

/// 唯品会商品详情请求 (V2 版本)
///
/// 根据商品 ID 或链接获取商品详情信息
///
/// ## 使用示例
/// ```swift
/// let request = VipGoodsDetailRequest(sid: "your-sid", id: "6919173790682972930")
///     .queryDetail(true)
///     .extendSku(true)
/// ```
public struct VipGoodsDetailRequest: DTKRequest {
    public typealias Response = VipGoodsDetailResponse
    
    public let path = "/api/open_vip_getByGoodsIdsV2WithOauth.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 唯品会账号授权 SID
    public let sid: String
    
    /// 唯品会商品 ID 或链接
    public let id: String
    
    // MARK: - Optional Parameters
    
    /// 是否查询详情信息 (可选，默认 false)
    /// 设为 true 将查询出商品轮播图和详情图
    public var queryDetail: Bool?
    
    /// 是否查询商品库存状态 (可选，默认 false)
    public var queryStock: Bool?
    
    /// 是否查询商品评价信息 (可选，默认 false)
    public var queryReputation: Bool?
    
    /// 是否查询商品所属店铺服务能力信息 (可选，默认 false)
    public var queryStoreServiceCapability: Bool?
    
    /// 是否查询商品活动信息 (可选，默认 false)
    public var queryPMSAct: Bool?
    
    /// 是否按照同 SPU 扩展 (可选，默认 false)
    /// 设为 true 将根据传入的商品 ID 扩展查询出同 SPU 下的所有商品 ID
    public var extendBySpu: Bool?
    
    /// 是否查询渠道专属红包信息 (可选，默认不查询)
    public var queryExclusiveCoupon: Bool?
    
    /// 是否扩展查询商品 SKU 信息 (可选，默认 false)
    /// 设为 true 将根据传入的商品 ID 扩展查询出对应的 SKU 信息
    /// 注意: 此参数查询较耗时，建议单个查询
    public var extendSku: Bool?
    
    // MARK: - Initialization
    
    /// 创建新的唯品会商品详情请求
    ///
    /// - Parameters:
    ///   - sid: 唯品会账号授权 SID
    ///   - id: 唯品会商品 ID 或链接
    public init(sid: String, id: String) {
        self.sid = sid
        self.id = id
    }
    
    // MARK: - Builder Methods
    
    /// 设置是否查询详情信息
    ///
    /// - Parameter queryDetail: 是否查询详情
    /// - Returns: 更新后的请求对象
    public func queryDetail(_ queryDetail: Bool) -> Self {
        var copy = self
        copy.queryDetail = queryDetail
        return copy
    }
    
    /// 设置是否查询库存状态
    ///
    /// - Parameter queryStock: 是否查询库存
    /// - Returns: 更新后的请求对象
    public func queryStock(_ queryStock: Bool) -> Self {
        var copy = self
        copy.queryStock = queryStock
        return copy
    }
    
    /// 设置是否查询评价信息
    ///
    /// - Parameter queryReputation: 是否查询评价
    /// - Returns: 更新后的请求对象
    public func queryReputation(_ queryReputation: Bool) -> Self {
        var copy = self
        copy.queryReputation = queryReputation
        return copy
    }
    
    /// 设置是否查询店铺服务能力信息
    ///
    /// - Parameter query: 是否查询
    /// - Returns: 更新后的请求对象
    public func queryStoreServiceCapability(_ query: Bool) -> Self {
        var copy = self
        copy.queryStoreServiceCapability = query
        return copy
    }
    
    /// 设置是否查询活动信息
    ///
    /// - Parameter queryPMSAct: 是否查询活动
    /// - Returns: 更新后的请求对象
    public func queryPMSAct(_ queryPMSAct: Bool) -> Self {
        var copy = self
        copy.queryPMSAct = queryPMSAct
        return copy
    }
    
    /// 设置是否按同 SPU 扩展
    ///
    /// - Parameter extendBySpu: 是否扩展
    /// - Returns: 更新后的请求对象
    public func extendBySpu(_ extendBySpu: Bool) -> Self {
        var copy = self
        copy.extendBySpu = extendBySpu
        return copy
    }
    
    /// 设置是否查询渠道专属红包信息
    ///
    /// - Parameter query: 是否查询
    /// - Returns: 更新后的请求对象
    public func queryExclusiveCoupon(_ query: Bool) -> Self {
        var copy = self
        copy.queryExclusiveCoupon = query
        return copy
    }
    
    /// 设置是否扩展查询 SKU 信息
    ///
    /// - Parameter extendSku: 是否扩展
    /// - Returns: 更新后的请求对象
    public func extendSku(_ extendSku: Bool) -> Self {
        var copy = self
        copy.extendSku = extendSku
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case sid
        case id
        case queryDetail
        case queryStock
        case queryReputation
        case queryStoreServiceCapability
        case queryPMSAct
        case extendBySpu
        case queryExclusiveCoupon
        case extendSku
    }
}

// MARK: - VipSearchGoodsRequest

/// 唯品会商品搜索请求
///
/// 根据关键词搜索唯品会商品列表
///
/// ## 使用示例
/// ```swift
/// let request = VipSearchGoodsRequest(sid: "your-sid", keyword: "球鞋")
///     .page(1)
///     .pageSize(20)
///     .fieldName("PRICE")
///     .order(0)
/// ```
public struct VipSearchGoodsRequest: DTKRequest {
    public typealias Response = VipSearchGoodsResponse
    
    public let path = "/api/open_vip_queryWithOauth.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 唯品会账号授权 SID
    public let sid: String
    
    /// 搜索关键词
    public let keyword: String
    
    // MARK: - Optional Parameters
    
    /// 排序字段 (可选): PRICE-价格，DISCOUNT-折扣，SALES-销量
    public var fieldName: String?
    
    /// 排序顺序 (可选): 0-正序，1-逆序，默认正序
    public var order: Int?
    
    /// 页码 (可选)
    public var page: Int?
    
    /// 每页数量 (可选，默认 20，范围 1-50)
    public var pageSize: Int?
    
    /// 价格区间起始 (可选)
    public var priceStart: String?
    
    /// 价格区间结束 (可选)
    public var priceEnd: String?
    
    // MARK: - Initialization
    
    /// 创建新的唯品会商品搜索请求
    ///
    /// - Parameters:
    ///   - sid: 唯品会账号授权 SID
    ///   - keyword: 搜索关键词
    public init(sid: String, keyword: String) {
        self.sid = sid
        self.keyword = keyword
    }
    
    // MARK: - Builder Methods
    
    /// 设置排序字段
    ///
    /// - Parameter fieldName: 排序字段 (PRICE-价格，DISCOUNT-折扣，SALES-销量)
    /// - Returns: 更新后的请求对象
    public func fieldName(_ fieldName: String) -> Self {
        var copy = self
        copy.fieldName = fieldName
        return copy
    }
    
    /// 设置排序顺序
    ///
    /// - Parameter order: 排序顺序 (0-正序，1-逆序)
    /// - Returns: 更新后的请求对象
    public func order(_ order: Int) -> Self {
        var copy = self
        copy.order = order
        return copy
    }
    
    /// 设置页码
    ///
    /// - Parameter page: 页码
    /// - Returns: 更新后的请求对象
    public func page(_ page: Int) -> Self {
        var copy = self
        copy.page = page
        return copy
    }
    
    /// 设置每页数量
    ///
    /// - Parameter pageSize: 每页数量 (1-50)
    /// - Returns: 更新后的请求对象
    public func pageSize(_ pageSize: Int) -> Self {
        var copy = self
        copy.pageSize = pageSize
        return copy
    }
    
    /// 设置价格区间
    ///
    /// - Parameters:
    ///   - start: 起始价格
    ///   - end: 结束价格
    /// - Returns: 更新后的请求对象
    public func priceRange(start: String, end: String) -> Self {
        var copy = self
        copy.priceStart = start
        copy.priceEnd = end
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case sid
        case keyword
        case fieldName
        case order
        case page
        case pageSize
        case priceStart
        case priceEnd
    }
}
