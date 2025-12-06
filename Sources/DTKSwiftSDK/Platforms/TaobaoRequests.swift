import Foundation

// MARK: - ConvertByItemIDRequest

/// 高佣转链请求 (商品ID)
///
/// 将商品 ID 转换为带有高佣金的推广链接
///
/// ## 使用示例
/// ```swift
/// let request = ConvertByItemIDRequest(sid: "your_sid", pid: "mm_xxx_xxx_xxx", numIID: "123456789")
///     .relationID("your_relation_id")
///     .signURL(.withFullDetail)
/// ```
public struct ConvertByItemIDRequest: DTKRequest {
    public typealias Response = ConvertResponse
    
    public let path = "/api/open_gaoyongzhuanlian.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 淘客账号授权 ID
    public let sid: String
    
    /// 淘客 PID，格式: mm_xxx_xxx_xxx
    public let pid: String
    
    /// 商品 ID
    public let numIID: String
    
    // MARK: - Optional Parameters
    
    /// 渠道关系 ID (可选，用于返利场景)
    public var relationID: String?
    
    /// 会员运营 ID (可选)
    public var specialID: String?
    
    /// 返回结果类型
    /// - 0/1/2: 官方结果
    /// - 3: 整合高佣转链+解析商品编号
    /// - 4: 整合+简版详情
    /// - 5: 整合+全网详情+淘口令
    public var signURL: TaobaoSignURLType?
    
    // MARK: - Initialization
    
    /// 创建新的高佣转链请求
    ///
    /// - Parameters:
    ///   - sid: 淘客账号授权 ID
    ///   - pid: 淘客 PID
    ///   - numIID: 商品 ID
    public init(sid: String, pid: String, numIID: String) {
        self.sid = sid
        self.pid = pid
        self.numIID = numIID
    }
    
    // MARK: - Builder Methods
    
    /// 设置渠道关系 ID
    ///
    /// - Parameter relationID: 渠道关系 ID
    /// - Returns: 更新后的请求对象
    public func relationID(_ relationID: String) -> Self {
        var copy = self
        copy.relationID = relationID
        return copy
    }
    
    /// 设置会员运营 ID
    ///
    /// - Parameter specialID: 会员运营 ID
    /// - Returns: 更新后的请求对象
    public func specialID(_ specialID: String) -> Self {
        var copy = self
        copy.specialID = specialID
        return copy
    }
    
    /// 设置返回结果类型
    ///
    /// - Parameter signURL: 返回结果类型
    /// - Returns: 更新后的请求对象
    public func signURL(_ signURL: TaobaoSignURLType) -> Self {
        var copy = self
        copy.signURL = signURL
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case sid
        case pid
        case numIID = "num_iid"
        case relationID = "relation_id"
        case specialID = "special_id"
        case signURL = "signurl"
    }
}

// MARK: - ConvertByTKLRequest

/// 高佣转链请求 (淘口令)
///
/// 将淘口令转换为自己的推广淘口令
///
/// ## 使用示例
/// ```swift
/// let request = ConvertByTKLRequest(sid: "your_sid", pid: "mm_xxx_xxx_xxx", tkl: "淘口令内容")
///     .relationID("your_relation_id")
/// ```
public struct ConvertByTKLRequest: DTKRequest {
    public typealias Response = ConvertByTKLResponse
    
    public let path = "/api/open_gaoyongzhuanlian.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 淘客账号授权 ID
    public let sid: String
    
    /// 淘客 PID
    public let pid: String
    
    /// 淘口令文案 (会自动 URL 编码)
    public let tkl: String
    
    // MARK: - Optional Parameters
    
    /// 淘宝渠道关系 ID (可选)
    public var relationID: String?
    
    /// 京东联盟 ID (可选)
    public var unionID: String?
    
    /// 京东渠道关系 ID (可选)
    public var positionID: String?
    
    /// 拼多多自定义参数 (可选，JSON 格式)
    public var customParameters: String?
    
    /// 唯品会渠道标识 (可选)
    public var chanTag: String?
    
    /// 美团渠道关系 ID (可选)
    public var customerID: String?
    
    // MARK: - Initialization
    
    /// 创建新的淘口令转链请求
    ///
    /// - Parameters:
    ///   - sid: 淘客账号授权 ID
    ///   - pid: 淘客 PID
    ///   - tkl: 淘口令文案
    public init(sid: String, pid: String, tkl: String) {
        self.sid = sid
        self.pid = pid
        self.tkl = tkl
    }
    
    // MARK: - Builder Methods
    
    /// 设置淘宝渠道关系 ID
    public func relationID(_ relationID: String) -> Self {
        var copy = self
        copy.relationID = relationID
        return copy
    }
    
    /// 设置京东联盟 ID
    public func unionID(_ unionID: String) -> Self {
        var copy = self
        copy.unionID = unionID
        return copy
    }
    
    /// 设置京东渠道关系 ID
    public func positionID(_ positionID: String) -> Self {
        var copy = self
        copy.positionID = positionID
        return copy
    }
    
    /// 设置拼多多自定义参数
    public func customParameters(_ customParameters: String) -> Self {
        var copy = self
        copy.customParameters = customParameters
        return copy
    }
    
    /// 设置唯品会渠道标识
    public func chanTag(_ chanTag: String) -> Self {
        var copy = self
        copy.chanTag = chanTag
        return copy
    }
    
    /// 设置美团渠道关系 ID
    public func customerID(_ customerID: String) -> Self {
        var copy = self
        copy.customerID = customerID
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case sid
        case pid
        case tkl
        case relationID = "relation_id"
        case unionID = "union_id"
        case positionID = "position_id"
        case customParameters = "custom_parameters"
        case chanTag = "chan_tag"
        case customerID = "customer_id"
    }
}

// MARK: - BatchConvertRequest

/// 批量高佣转链请求
///
/// 同时获取多个渠道 ID 的转链结果
///
/// ## 使用示例
/// ```swift
/// let request = BatchConvertRequest(sid: "your_sid", pid: "mm_xxx_xxx_xxx", numIID: "123456789")
///     .relationIDs("rel1,rel2,rel3")
/// ```
public struct BatchConvertRequest: DTKRequest {
    public typealias Response = BatchConvertResponse
    
    public let path = "/api/open_gaoyongzhuanlian.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 淘客账号授权 ID
    public let sid: String
    
    /// 淘客 PID
    public let pid: String
    
    /// 商品 ID
    public let numIID: String
    
    // MARK: - Optional Parameters
    
    /// 渠道关系 ID 列表 (用逗号分隔)
    public var relationIDs: String?
    
    /// 返回结果类型
    public var signURL: TaobaoSignURLType?
    
    // MARK: - Initialization
    
    /// 创建新的批量转链请求
    ///
    /// - Parameters:
    ///   - sid: 淘客账号授权 ID
    ///   - pid: 淘客 PID
    ///   - numIID: 商品 ID
    public init(sid: String, pid: String, numIID: String) {
        self.sid = sid
        self.pid = pid
        self.numIID = numIID
    }
    
    // MARK: - Builder Methods
    
    /// 设置渠道关系 ID 列表
    public func relationIDs(_ relationIDs: String) -> Self {
        var copy = self
        copy.relationIDs = relationIDs
        return copy
    }
    
    /// 设置返回结果类型
    public func signURL(_ signURL: TaobaoSignURLType) -> Self {
        var copy = self
        copy.signURL = signURL
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case sid
        case pid
        case numIID = "num_iid"
        case relationIDs = "relation_ids"
        case signURL = "signurl"
    }
}

// MARK: - QueryOrdersRequest

/// 订单查询请求
///
/// 查询淘宝联盟订单
///
/// ## 使用示例
/// ```swift
/// let request = QueryOrdersRequest(sid: "your_sid", startTime: "2024-01-01 00:00:00")
///     .endTime("2024-01-31 23:59:59")
///     .queryType(.orderTime)
///     .pageNo(1)
///     .pageSize(20)
/// ```
public struct QueryOrdersRequest: DTKRequest {
    public typealias Response = QueryOrdersResponse
    
    public let path = "/api/open_dingdanchaxun.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 淘客账号授权 ID
    public let sid: String
    
    /// 查询开始时间 (格式: yyyy-MM-dd HH:mm:ss)
    public let startTime: String
    
    // MARK: - Optional Parameters
    
    /// 查询结束时间 (格式: yyyy-MM-dd HH:mm:ss)
    public var endTime: String?
    
    /// 查询类型
    public var queryType: OrderQueryType?
    
    /// 订单状态
    public var tkStatus: Int?
    
    /// 页码 (从 1 开始)
    public var pageNo: Int?
    
    /// 每页数量 (最大 100)
    public var pageSize: Int?
    
    /// 渠道关系 ID (可选)
    public var relationID: String?
    
    /// 会员运营 ID (可选)
    public var specialID: String?
    
    // MARK: - Initialization
    
    /// 创建新的订单查询请求
    ///
    /// - Parameters:
    ///   - sid: 淘客账号授权 ID
    ///   - startTime: 查询开始时间
    public init(sid: String, startTime: String) {
        self.sid = sid
        self.startTime = startTime
    }
    
    // MARK: - Builder Methods
    
    /// 设置查询结束时间
    public func endTime(_ endTime: String) -> Self {
        var copy = self
        copy.endTime = endTime
        return copy
    }
    
    /// 设置查询类型
    public func queryType(_ queryType: OrderQueryType) -> Self {
        var copy = self
        copy.queryType = queryType
        return copy
    }
    
    /// 设置订单状态
    public func tkStatus(_ tkStatus: Int) -> Self {
        var copy = self
        copy.tkStatus = tkStatus
        return copy
    }
    
    /// 设置页码
    public func pageNo(_ pageNo: Int) -> Self {
        var copy = self
        copy.pageNo = pageNo
        return copy
    }
    
    /// 设置每页数量
    public func pageSize(_ pageSize: Int) -> Self {
        var copy = self
        copy.pageSize = pageSize
        return copy
    }
    
    /// 设置渠道关系 ID
    public func relationID(_ relationID: String) -> Self {
        var copy = self
        copy.relationID = relationID
        return copy
    }
    
    /// 设置会员运营 ID
    public func specialID(_ specialID: String) -> Self {
        var copy = self
        copy.specialID = specialID
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case sid
        case startTime = "start_time"
        case endTime = "end_time"
        case queryType = "query_type"
        case tkStatus = "tk_status"
        case pageNo = "page_no"
        case pageSize = "page_size"
        case relationID = "relation_id"
        case specialID = "special_id"
    }
}

// MARK: - CreateTKLRequest

/// 创建淘口令请求
///
/// 生成淘口令
///
/// ## 使用示例
/// ```swift
/// let request = CreateTKLRequest(sid: "your_sid", pid: "mm_xxx_xxx_xxx")
///     .numIID("123456789")
///     .text("推荐好物")
/// ```
public struct CreateTKLRequest: DTKRequest {
    public typealias Response = CreateTKLResponse
    
    public let path = "/api/open_chuangkouling.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 淘客账号授权 ID
    public let sid: String
    
    /// 淘客 PID
    public let pid: String
    
    // MARK: - Optional Parameters
    
    /// 商品 ID
    public var numIID: String?
    
    /// 推广链接 URL
    public var url: String?
    
    /// 淘口令文案
    public var text: String?
    
    /// 淘口令 logo 图片 URL
    public var logo: String?
    
    /// 渠道关系 ID (可选)
    public var relationID: String?
    
    // MARK: - Initialization
    
    /// 创建新的淘口令生成请求
    ///
    /// - Parameters:
    ///   - sid: 淘客账号授权 ID
    ///   - pid: 淘客 PID
    public init(sid: String, pid: String) {
        self.sid = sid
        self.pid = pid
    }
    
    // MARK: - Builder Methods
    
    /// 设置商品 ID
    public func numIID(_ numIID: String) -> Self {
        var copy = self
        copy.numIID = numIID
        return copy
    }
    
    /// 设置推广链接 URL
    public func url(_ url: String) -> Self {
        var copy = self
        copy.url = url
        return copy
    }
    
    /// 设置淘口令文案
    public func text(_ text: String) -> Self {
        var copy = self
        copy.text = text
        return copy
    }
    
    /// 设置淘口令 logo 图片 URL
    public func logo(_ logo: String) -> Self {
        var copy = self
        copy.logo = logo
        return copy
    }
    
    /// 设置渠道关系 ID
    public func relationID(_ relationID: String) -> Self {
        var copy = self
        copy.relationID = relationID
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case sid
        case pid
        case numIID = "num_iid"
        case url
        case text
        case logo
        case relationID = "relation_id"
    }
}

// MARK: - ParseItemIDRequest

/// 解析商品编号请求
///
/// 从淘口令或链接中提取商品 ID
///
/// ## 使用示例
/// ```swift
/// let request = ParseItemIDRequest(content: "https://item.taobao.com/item.htm?id=123456")
/// ```
public struct ParseItemIDRequest: DTKRequest {
    public typealias Response = ParseItemIDResponse
    
    public let path = "/api/open_jieximokuai.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 淘口令或商品链接
    public let content: String
    
    // MARK: - Initialization
    
    /// 创建新的解析商品编号请求
    ///
    /// - Parameter content: 淘口令或商品链接
    public init(content: String) {
        self.content = content
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case content
    }
}

// MARK: - SearchGoodsRequest

/// 全网搜索商品请求
///
/// 根据关键字搜索商品，返回动态描述分≥4.6的商品列表
///
/// ## 使用示例
/// ```swift
/// let request = SearchGoodsRequest(sid: "sid123", pid: "mm_xxx_xxx_xxx")
///     .keyword("内存条")
///     .page(1)
///     .pageSize(20)
///     .sort("sale_num_desc")
/// ```
public struct SearchGoodsRequest: DTKRequest {
    public typealias Response = SearchGoodsResponse
    
    public let path = "/api/open_shangpinsousuo.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 淘客账号授权 ID
    public let sid: String
    
    /// 淘客 PID，格式: mm_xxx_xxx_xxx
    public let pid: String
    
    // MARK: - Optional Parameters
    
    /// 搜索关键词
    public var q: String?
    
    /// 页码 (从 1 开始)
    public var page: Int?
    
    /// 每页数量 (1-50，默认 20)
    public var pageSize: Int?
    
    /// 排序方式
    /// - new: 综合排序
    /// - total_sale_num_desc: 总销量从大到小
    /// - sale_num_desc: 年销量从大到小
    /// - commission_rate_desc: 佣金比例从大到小
    /// - price_asc: 价格从小到大
    /// - price_desc: 价格从大到小
    public var sort: String?
    
    /// 是否有券，1 为有券
    public var youquan: String?
    
    /// 是否天猫商品，tmall 为天猫
    public var tj: String?
    
    /// 是否海外商品，1 为海外
    public var haiwai: String?
    
    /// 商品所在地 (城市名称，如：北京、上海、广州)
    public var itemloc: String?
    
    /// 淘客佣金比率下限 (如：20 表示 >=20%)
    public var startTKRate: String?
    
    /// 淘客佣金比率上限 (如：50 表示 <=50%)
    public var endTKRate: String?
    
    /// 折扣价格下限 (如：100 表示 >=100 元)
    public var startPrice: String?
    
    /// 折扣价格上限 (如：200 表示 <=200 元)
    public var endPrice: String?
    
    /// 过滤值: 0-不过滤, 1-轻度过滤, 2-中度过滤 (推荐)
    public var filterType: String?
    
    /// 后台类目 ID
    public var cat: String?
    
    // MARK: - Initialization
    
    /// 创建新的全网搜索商品请求
    ///
    /// - Parameters:
    ///   - sid: 淘客账号授权 ID
    ///   - pid: 淘客 PID
    public init(sid: String, pid: String) {
        self.sid = sid
        self.pid = pid
    }
    
    // MARK: - Builder Methods
    
    /// 设置搜索关键词
    public func keyword(_ keyword: String) -> Self {
        var copy = self
        copy.q = keyword
        return copy
    }
    
    /// 设置页码
    public func page(_ page: Int) -> Self {
        var copy = self
        copy.page = page
        return copy
    }
    
    /// 设置每页数量
    public func pageSize(_ pageSize: Int) -> Self {
        var copy = self
        copy.pageSize = pageSize
        return copy
    }
    
    /// 设置排序方式
    public func sort(_ sort: String) -> Self {
        var copy = self
        copy.sort = sort
        return copy
    }
    
    /// 只返回有券商品
    public func withCoupon() -> Self {
        var copy = self
        copy.youquan = "1"
        return copy
    }
    
    /// 只返回天猫商品
    public func tmallOnly() -> Self {
        var copy = self
        copy.tj = "tmall"
        return copy
    }
    
    /// 只返回海外商品
    public func overseasOnly() -> Self {
        var copy = self
        copy.haiwai = "1"
        return copy
    }
    
    /// 设置商品所在地
    public func location(_ location: String) -> Self {
        var copy = self
        copy.itemloc = location
        return copy
    }
    
    /// 设置佣金比率范围
    public func commissionRateRange(start: Int, end: Int) -> Self {
        var copy = self
        copy.startTKRate = String(start)
        copy.endTKRate = String(end)
        return copy
    }
    
    /// 设置价格范围
    public func priceRange(start: Double, end: Double) -> Self {
        var copy = self
        copy.startPrice = String(start)
        copy.endPrice = String(end)
        return copy
    }
    
    /// 设置过滤级别 (推荐使用 2)
    public func filter(_ level: Int) -> Self {
        var copy = self
        copy.filterType = String(level)
        return copy
    }
    
    /// 设置后台类目 ID
    public func category(_ cat: String) -> Self {
        var copy = self
        copy.cat = cat
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case sid
        case pid
        case q
        case page
        case pageSize = "page_size"
        case sort
        case youquan
        case tj
        case haiwai
        case itemloc
        case startTKRate = "start_tk_rate"
        case endTKRate = "end_tk_rate"
        case startPrice = "start_price"
        case endPrice = "end_price"
        case filterType = "type"
        case cat
    }
}

// Response types are now defined in TaobaoResponses.swift
