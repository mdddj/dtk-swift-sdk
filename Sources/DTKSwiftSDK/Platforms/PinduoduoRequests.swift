import Foundation

// MARK: - PinduoduoConvertRequest

/// 拼多多转链请求
///
/// 将商品 ID 或推广短链转换为推广链接
///
/// ## 使用示例
/// ```swift
/// let request = PinduoduoConvertRequest(
///     pddAppKey: "your_app_key",
///     pddAppSecret: "your_app_secret",
///     pid: "your_pid",
///     content: "453581732819"
/// ).customParameters("{\"uid\":\"user123\"}")
/// ```
public struct PinduoduoConvertRequest: DTKRequest {
    public typealias Response = PinduoduoConvertResponse
    
    public let path = "/api/open_pdd_zhuanlian_new.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 拼多多开放平台应用的 appkey
    public let pddAppKey: String
    
    /// 拼多多开放平台应用的 appsecret
    public let pddAppSecret: String
    
    /// 拼多多平台的推广位
    public let pid: String
    
    /// 商品内容，支持纯数字 ID 或拼多多推广短链
    public let content: String
    
    // MARK: - Optional Parameters
    
    /// 自定义参数，为链接打上自定义标签 (可选)
    /// 格式为 JSON: {"uid":"15611448080","sid":""}
    /// 用于返利场景，需要 URL 编码
    public var customParameters: String?
    
    // MARK: - Initialization
    
    /// 创建新的拼多多转链请求
    ///
    /// - Parameters:
    ///   - pddAppKey: 拼多多开放平台应用的 appkey
    ///   - pddAppSecret: 拼多多开放平台应用的 appsecret
    ///   - pid: 拼多多平台的推广位
    ///   - content: 商品 ID 或推广短链
    public init(pddAppKey: String, pddAppSecret: String, pid: String, content: String) {
        self.pddAppKey = pddAppKey
        self.pddAppSecret = pddAppSecret
        self.pid = pid
        self.content = content
    }
    
    // MARK: - Builder Methods
    
    /// 设置自定义参数 (用于返利场景)
    ///
    /// - Parameter customParameters: 自定义参数 JSON 字符串
    /// - Returns: 更新后的请求对象
    public func customParameters(_ customParameters: String) -> Self {
        var copy = self
        copy.customParameters = customParameters
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case pddAppKey = "pdd_app_key"
        case pddAppSecret = "pdd_app_secret"
        case pid
        case content
        case customParameters = "custom_parameters"
    }
}

// MARK: - PinduoduoGoodsDetailSimpleRequest

/// 拼多多商品详情请求 (简版)
///
/// 获取拼多多商品的基本详情信息
///
/// ## 使用示例
/// ```swift
/// let request = PinduoduoGoodsDetailSimpleRequest(
///     pddAppKey: "your_app_key",
///     pddAppSecret: "your_app_secret",
///     pid: "your_pid",
///     content: "453581732819"
/// )
/// ```
public struct PinduoduoGoodsDetailSimpleRequest: DTKRequest {
    public typealias Response = PinduoduoGoodsDetailSimpleResponse
    
    public let path = "/api/open_pdd_goods_detail_get_new.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 拼多多开放平台应用的 appkey
    public let pddAppKey: String
    
    /// 拼多多开放平台应用的 appsecret
    public let pddAppSecret: String
    
    /// 拼多多平台的推广位
    public let pid: String
    
    /// 商品 ID (纯数字)
    public let content: String
    
    // MARK: - Initialization
    
    /// 创建新的拼多多商品详情请求 (简版)
    ///
    /// - Parameters:
    ///   - pddAppKey: 拼多多开放平台应用的 appkey
    ///   - pddAppSecret: 拼多多开放平台应用的 appsecret
    ///   - pid: 拼多多平台的推广位
    ///   - content: 商品 ID
    public init(pddAppKey: String, pddAppSecret: String, pid: String, content: String) {
        self.pddAppKey = pddAppKey
        self.pddAppSecret = pddAppSecret
        self.pid = pid
        self.content = content
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case pddAppKey = "pdd_app_key"
        case pddAppSecret = "pdd_app_secret"
        case pid
        case content
    }
}

// MARK: - PinduoduoGoodsDetailFullRequest

/// 拼多多商品详情请求 (详版)
///
/// 获取拼多多商品的详细信息，支持多种筛选条件
///
/// ## 使用示例
/// ```swift
/// let request = PinduoduoGoodsDetailFullRequest(
///     pddAppKey: "your_app_key",
///     pddAppSecret: "your_app_secret",
///     pid: "your_pid",
///     keyword: "453581732819"
/// )
/// .customParameters("{\"uid\":\"user123\"}")
/// .sortType(2)
/// .withCoupon(true)
/// ```
public struct PinduoduoGoodsDetailFullRequest: DTKRequest {
    public typealias Response = PinduoduoGoodsDetailFullResponse
    
    public let path = "/api/open_pdd_goods_detail_search_new.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 拼多多开放平台应用的 appkey
    public let pddAppKey: String
    
    /// 拼多多开放平台应用的 appsecret
    public let pddAppSecret: String
    
    /// 拼多多平台的推广位
    public let pid: String
    
    /// 商品关键词，支持 goods_id、拼多多商品链接、推广长链和推广短链
    public let keyword: String
    
    // MARK: - Optional Parameters
    
    /// 自定义参数 (可选，用于返利场景)
    public var customParameters: String?
    
    /// 商品类目 ID (可选)
    public var catID: String?
    
    /// 活动商品标记数组 (可选)
    /// 例: [4,7]，4-秒杀，7-百亿补贴，10851-千万补贴
    public var activityTags: String?
    
    /// 屏蔽商品类目包 (可选)
    /// 1-拼多多小程序屏蔽的类目&关键词，2-虚拟类目，3-医疗器械等
    public var blockCatPackages: String?
    
    /// 自定义屏蔽类目 ID (可选，最多 20 个)
    public var blockCats: String?
    
    /// 是否为品牌商品 (可选)
    public var isBrandGoods: Bool?
    
    /// 店铺类型 (可选)
    /// 1-个人，2-企业，3-旗舰店，4-专卖店，5-专营店，6-普通店
    public var merchantType: Int?
    
    /// 排序方式 (可选)
    /// 0-综合排序，1-按佣金比率升序，2-按佣金比例降序，3-按价格升序，4-按价格降序等
    public var sortType: Int?
    
    /// 是否使用个性化推荐 (可选，默认 true)
    public var useCustomized: Bool?
    
    /// 是否只返回有优惠券的商品 (可选)
    public var withCoupon: Bool?
    
    // MARK: - Initialization
    
    /// 创建新的拼多多商品详情请求 (详版)
    ///
    /// - Parameters:
    ///   - pddAppKey: 拼多多开放平台应用的 appkey
    ///   - pddAppSecret: 拼多多开放平台应用的 appsecret
    ///   - pid: 拼多多平台的推广位
    ///   - keyword: 商品关键词
    public init(pddAppKey: String, pddAppSecret: String, pid: String, keyword: String) {
        self.pddAppKey = pddAppKey
        self.pddAppSecret = pddAppSecret
        self.pid = pid
        self.keyword = keyword
    }
    
    // MARK: - Builder Methods
    
    /// 设置自定义参数
    ///
    /// - Parameter customParameters: 自定义参数 JSON 字符串
    /// - Returns: 更新后的请求对象
    public func customParameters(_ customParameters: String) -> Self {
        var copy = self
        copy.customParameters = customParameters
        return copy
    }
    
    /// 设置商品类目 ID
    ///
    /// - Parameter catID: 商品类目 ID
    /// - Returns: 更新后的请求对象
    public func catID(_ catID: String) -> Self {
        var copy = self
        copy.catID = catID
        return copy
    }
    
    /// 设置活动商品标记
    ///
    /// - Parameter activityTags: 活动商品标记数组字符串
    /// - Returns: 更新后的请求对象
    public func activityTags(_ activityTags: String) -> Self {
        var copy = self
        copy.activityTags = activityTags
        return copy
    }
    
    /// 设置屏蔽商品类目包
    ///
    /// - Parameter blockCatPackages: 屏蔽商品类目包字符串
    /// - Returns: 更新后的请求对象
    public func blockCatPackages(_ blockCatPackages: String) -> Self {
        var copy = self
        copy.blockCatPackages = blockCatPackages
        return copy
    }
    
    /// 设置自定义屏蔽类目
    ///
    /// - Parameter blockCats: 自定义屏蔽类目 ID 字符串
    /// - Returns: 更新后的请求对象
    public func blockCats(_ blockCats: String) -> Self {
        var copy = self
        copy.blockCats = blockCats
        return copy
    }
    
    /// 设置是否为品牌商品
    ///
    /// - Parameter isBrandGoods: 是否为品牌商品
    /// - Returns: 更新后的请求对象
    public func isBrandGoods(_ isBrandGoods: Bool) -> Self {
        var copy = self
        copy.isBrandGoods = isBrandGoods
        return copy
    }
    
    /// 设置店铺类型
    ///
    /// - Parameter merchantType: 店铺类型 (1-6)
    /// - Returns: 更新后的请求对象
    public func merchantType(_ merchantType: Int) -> Self {
        var copy = self
        copy.merchantType = merchantType
        return copy
    }
    
    /// 设置排序方式
    ///
    /// - Parameter sortType: 排序方式
    /// - Returns: 更新后的请求对象
    public func sortType(_ sortType: Int) -> Self {
        var copy = self
        copy.sortType = sortType
        return copy
    }
    
    /// 设置是否使用个性化推荐
    ///
    /// - Parameter useCustomized: 是否使用个性化推荐
    /// - Returns: 更新后的请求对象
    public func useCustomized(_ useCustomized: Bool) -> Self {
        var copy = self
        copy.useCustomized = useCustomized
        return copy
    }
    
    /// 设置是否只返回有优惠券的商品
    ///
    /// - Parameter withCoupon: 是否只返回有优惠券的商品
    /// - Returns: 更新后的请求对象
    public func withCoupon(_ withCoupon: Bool) -> Self {
        var copy = self
        copy.withCoupon = withCoupon
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case pddAppKey = "pdd_app_key"
        case pddAppSecret = "pdd_app_secret"
        case pid
        case keyword
        case customParameters = "custom_parameters"
        case catID = "cat_id"
        case activityTags = "activity_tags"
        case blockCatPackages = "block_cat_packages"
        case blockCats = "block_cats"
        case isBrandGoods = "is_brand_goods"
        case merchantType = "merchant_type"
        case sortType = "sort_type"
        case useCustomized = "use_customized"
        case withCoupon = "with_coupon"
    }
}

// MARK: - PinduoduoOrderQueryRequest

/// 拼多多订单查询请求
///
/// 查询拼多多推广订单
///
/// ## 使用示例
/// ```swift
/// let request = PinduoduoOrderQueryRequest(
///     pddAppKey: "your_app_key",
///     pddAppSecret: "your_app_secret",
///     startUpdateTime: 1699200000,
///     endUpdateTime: 1699286400
/// )
/// .page(1)
/// .pageSize(50)
/// ```
public struct PinduoduoOrderQueryRequest: DTKRequest {
    public typealias Response = PinduoduoOrderResponse
    
    public let path = "/api/open_pdd_dingdan_new.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 拼多多开放平台应用的 appkey
    public let pddAppKey: String
    
    /// 拼多多开放平台应用的 appsecret
    public let pddAppSecret: String
    
    /// 查询开始时间 (10 位秒级时间戳)
    public let startUpdateTime: Int64
    
    /// 查询结束时间 (10 位秒级时间戳，与开始时间相差不超过 24 小时)
    public let endUpdateTime: Int64
    
    // MARK: - Optional Parameters
    
    /// 订单类型 (可选): 1-推广订单，2-直播间订单
    public var queryOrderType: Int?
    
    /// 页码 (可选，从 1 到 10000，默认 1)
    public var page: Int?
    
    /// 每页数量 (可选，默认 100，范围 10-100)
    public var pageSize: Int?
    
    /// 是否为礼金订单 (可选)
    public var cashGiftOrder: Bool?
    
    // MARK: - Initialization
    
    /// 创建新的拼多多订单查询请求
    ///
    /// - Parameters:
    ///   - pddAppKey: 拼多多开放平台应用的 appkey
    ///   - pddAppSecret: 拼多多开放平台应用的 appsecret
    ///   - startUpdateTime: 查询开始时间 (10 位秒级时间戳)
    ///   - endUpdateTime: 查询结束时间 (10 位秒级时间戳)
    public init(pddAppKey: String, pddAppSecret: String, startUpdateTime: Int64, endUpdateTime: Int64) {
        self.pddAppKey = pddAppKey
        self.pddAppSecret = pddAppSecret
        self.startUpdateTime = startUpdateTime
        self.endUpdateTime = endUpdateTime
    }
    
    // MARK: - Builder Methods
    
    /// 设置订单类型
    ///
    /// - Parameter queryOrderType: 订单类型 (1-推广订单，2-直播间订单)
    /// - Returns: 更新后的请求对象
    public func queryOrderType(_ queryOrderType: Int) -> Self {
        var copy = self
        copy.queryOrderType = queryOrderType
        return copy
    }
    
    /// 设置页码
    ///
    /// - Parameter page: 页码 (从 1 到 10000)
    /// - Returns: 更新后的请求对象
    public func page(_ page: Int) -> Self {
        var copy = self
        copy.page = page
        return copy
    }
    
    /// 设置每页数量
    ///
    /// - Parameter pageSize: 每页数量 (10-100)
    /// - Returns: 更新后的请求对象
    public func pageSize(_ pageSize: Int) -> Self {
        var copy = self
        copy.pageSize = pageSize
        return copy
    }
    
    /// 设置是否为礼金订单
    ///
    /// - Parameter cashGiftOrder: 是否为礼金订单
    /// - Returns: 更新后的请求对象
    public func cashGiftOrder(_ cashGiftOrder: Bool) -> Self {
        var copy = self
        copy.cashGiftOrder = cashGiftOrder
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case pddAppKey = "pdd_app_key"
        case pddAppSecret = "pdd_app_secret"
        case startUpdateTime = "start_update_time"
        case endUpdateTime = "end_update_time"
        case queryOrderType = "query_order_type"
        case page
        case pageSize = "page_size"
        case cashGiftOrder = "cash_gift_order"
    }
}

// MARK: - PinduoduoAuthorizeRequest

/// 拼多多授权备案请求
///
/// 获取授权备案 URL，用于在服务器上进行 PID 授权备案
///
/// ## 使用示例
/// ```swift
/// let request = PinduoduoAuthorizeRequest(
///     pddAppKey: "your_app_key",
///     pddAppSecret: "your_app_secret",
///     pid: "your_pid"
/// )
/// .generateWeApp(true)
/// ```
public struct PinduoduoAuthorizeRequest: DTKRequest {
    public typealias Response = PinduoduoAuthorizeResponse
    
    public let path = "/api/open_pdd_shouquan_new.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 拼多多开放平台应用的 appkey
    public let pddAppKey: String
    
    /// 拼多多开放平台应用的 appsecret
    public let pddAppSecret: String
    
    /// 拼多多平台的推广位
    public let pid: String
    
    // MARK: - Optional Parameters
    
    /// 自定义参数 (可选，用于返利场景)
    public var customParameters: String?
    
    /// 是否生成 QQ 小程序 (可选，默认 false)
    public var generateQQApp: Bool?
    
    /// 是否生成微信小程序推广信息 (可选，默认 false)
    public var generateWeApp: Bool?
    
    // MARK: - Initialization
    
    /// 创建新的拼多多授权备案请求
    ///
    /// - Parameters:
    ///   - pddAppKey: 拼多多开放平台应用的 appkey
    ///   - pddAppSecret: 拼多多开放平台应用的 appsecret
    ///   - pid: 拼多多平台的推广位
    public init(pddAppKey: String, pddAppSecret: String, pid: String) {
        self.pddAppKey = pddAppKey
        self.pddAppSecret = pddAppSecret
        self.pid = pid
    }
    
    // MARK: - Builder Methods
    
    /// 设置自定义参数
    ///
    /// - Parameter customParameters: 自定义参数 JSON 字符串
    /// - Returns: 更新后的请求对象
    public func customParameters(_ customParameters: String) -> Self {
        var copy = self
        copy.customParameters = customParameters
        return copy
    }
    
    /// 设置是否生成 QQ 小程序
    ///
    /// - Parameter generateQQApp: 是否生成 QQ 小程序
    /// - Returns: 更新后的请求对象
    public func generateQQApp(_ generateQQApp: Bool) -> Self {
        var copy = self
        copy.generateQQApp = generateQQApp
        return copy
    }
    
    /// 设置是否生成微信小程序推广信息
    ///
    /// - Parameter generateWeApp: 是否生成微信小程序推广信息
    /// - Returns: 更新后的请求对象
    public func generateWeApp(_ generateWeApp: Bool) -> Self {
        var copy = self
        copy.generateWeApp = generateWeApp
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case pddAppKey = "pdd_app_key"
        case pddAppSecret = "pdd_app_secret"
        case pid
        case customParameters = "custom_parameters"
        case generateQQApp = "generate_qq_app"
        case generateWeApp = "generate_we_app"
    }
}
