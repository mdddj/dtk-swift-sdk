import Foundation

// MARK: - MeituanConvertRequest

/// 美团商品转链请求
///
/// 根据美团活动 ID 或链接生成联盟推广链接
///
/// ## 使用示例
/// ```swift
/// let request = MeituanConvertRequest(sid: "your-sid", actId: "7")
///     .linkType(2)
///     .customerId("100000")
/// ```
public struct MeituanConvertRequest: DTKRequest {
    public typealias Response = MeituanConvertResponse
    
    public let path = "/api/open_meituan_generateLink.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 淘客账号授权 SID
    public let sid: String
    
    /// 美团活动 ID 或活动链接
    /// 活动ID：7，美团外卖节，帮你吃更好，佣金比例3%起
    /// 活动ID：272，【商超果蔬】超值爆款鲜花全场3折起
    /// 活动ID：273，【美团闪购】红包天天领
    /// 活动ID：284，【玩乐变美】天天可领红包
    /// 活动ID：309，【美食团购】红包天天领
    /// 活动ID：442，【高佣专场】吃喝玩乐全品类好货
    /// 活动ID：529，【特惠券包】4.9元购180元神券包
    /// 活动ID：689，【美团拼好饭】爆品一口价会场
    public let actId: String
    
    // MARK: - Optional Parameters
    
    /// 链接类型 (可选，默认 1)
    /// 1: H5长链接
    /// 2: H5短链接
    /// 3: deeplink(唤起)链接
    /// 4: 微信小程序唤起路径
    /// 5: 团口令
    public var linkType: Int?
    
    /// 是否生成小程序二维码 (可选)
    /// 1: 生成，如果不需要此图，请忽略该参数，会降低转链性能
    public var miniCode: String?
    
    /// 是否生成长链接二维码推广大图 (可选)
    /// 1: 生成，如果不需要此图，请忽略该参数，会降低转链性能
    /// 如果需要此图，miniCode 参数必须等于 1
    public var miniCode2: String?
    
    /// 是否生成小程序二维码推广大图 (可选)
    /// 1: 生成，如果不需要此图，请忽略该参数，会降低转链性能
    /// 如果需要此图，miniCode 参数必须等于 1
    public var miniCode3: String?
    
    /// 自定义平台名称 (可选)
    /// 此参数需要联系折淘客官方进行备案审核
    public var platform: String?
    
    /// 自定义参数 (可选)
    /// 只允许数字，最大长度11位
    /// 此字段可以用来区分用户，进行下级返利
    public var customerId: String?
    
    // MARK: - Initialization
    
    /// 创建新的美团转链请求
    ///
    /// - Parameters:
    ///   - sid: 淘客账号授权 SID
    ///   - actId: 美团活动 ID 或活动链接
    public init(sid: String, actId: String) {
        self.sid = sid
        self.actId = actId
    }
    
    // MARK: - Builder Methods
    
    /// 设置链接类型
    ///
    /// - Parameter linkType: 链接类型 (1: H5长链接, 2: H5短链接, 3: deeplink, 4: 小程序路径, 5: 团口令)
    /// - Returns: 更新后的请求对象
    public func linkType(_ linkType: Int) -> Self {
        var copy = self
        copy.linkType = linkType
        return copy
    }
    
    /// 设置是否生成小程序二维码
    ///
    /// - Parameter generate: 是否生成
    /// - Returns: 更新后的请求对象
    public func miniCode(_ generate: Bool) -> Self {
        var copy = self
        copy.miniCode = generate ? "1" : nil
        return copy
    }
    
    /// 设置是否生成长链接二维码推广大图
    ///
    /// - Parameter generate: 是否生成
    /// - Returns: 更新后的请求对象
    public func miniCode2(_ generate: Bool) -> Self {
        var copy = self
        copy.miniCode2 = generate ? "1" : nil
        return copy
    }
    
    /// 设置是否生成小程序二维码推广大图
    ///
    /// - Parameter generate: 是否生成
    /// - Returns: 更新后的请求对象
    public func miniCode3(_ generate: Bool) -> Self {
        var copy = self
        copy.miniCode3 = generate ? "1" : nil
        return copy
    }
    
    /// 设置自定义平台名称
    ///
    /// - Parameter platform: 平台名称
    /// - Returns: 更新后的请求对象
    public func platform(_ platform: String) -> Self {
        var copy = self
        copy.platform = platform
        return copy
    }
    
    /// 设置自定义参数 (用于用户区分和返利)
    ///
    /// - Parameter customerId: 自定义参数 (只允许数字，最大长度11位)
    /// - Returns: 更新后的请求对象
    public func customerId(_ customerId: String) -> Self {
        var copy = self
        copy.customerId = customerId
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case sid
        case actId
        case linkType
        case miniCode
        case miniCode2
        case miniCode3
        case platform
        case customerId = "customer_id"
    }
}

// MARK: - MeituanOrderQueryRequest

/// 美团订单查询请求
///
/// 查询美团推广订单列表
///
/// ## 使用示例
/// ```swift
/// let request = MeituanOrderQueryRequest(queryType: 1, page: 1, pageSize: 20)
///     .timeRange(start: "2021-04-30 08:00:00", end: "2021-04-30 09:00:00")
///     .sid("your-sid")
/// ```
public struct MeituanOrderQueryRequest: DTKRequest {
    public typealias Response = MeituanOrderResponse
    
    public let path = "/api/open_meituan_orderList2.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 时间类型
    /// 1: 按照订单支付时间获取
    /// 2: 按照订单更新时间获取
    public let queryType: Int
    
    /// 页码 (从 1 开始)
    public let page: Int
    
    /// 每页数量 (默认 50，最大 50)
    public let pageSize: Int
    
    // MARK: - Optional Parameters
    
    /// 订单开始时间 (可选)
    /// 格式: 2021-04-30 08:00:00
    public var startTime: String?
    
    /// 订单结束时间 (可选)
    /// 格式: 2021-04-30 09:00:00
    public var endTime: String?
    
    /// 订单编号 (可选)
    /// 必须输入完整的订单编号
    public var orderId: String?
    
    /// 折淘客授权 SID (可选)
    /// 无值表示获取 appkey 下所有美团订单
    public var sid: String?
    
    // MARK: - Initialization
    
    /// 创建新的美团订单查询请求
    ///
    /// - Parameters:
    ///   - queryType: 时间类型 (1: 按支付时间, 2: 按更新时间)
    ///   - page: 页码 (从 1 开始)
    ///   - pageSize: 每页数量 (最大 50)
    public init(queryType: Int, page: Int, pageSize: Int = 50) {
        self.queryType = queryType
        self.page = page
        self.pageSize = min(pageSize, 50)
    }
    
    // MARK: - Builder Methods
    
    /// 设置订单开始时间
    ///
    /// - Parameter startTime: 开始时间 (格式: 2021-04-30 08:00:00)
    /// - Returns: 更新后的请求对象
    public func startTime(_ startTime: String) -> Self {
        var copy = self
        copy.startTime = startTime
        return copy
    }
    
    /// 设置订单结束时间
    ///
    /// - Parameter endTime: 结束时间 (格式: 2021-04-30 09:00:00)
    /// - Returns: 更新后的请求对象
    public func endTime(_ endTime: String) -> Self {
        var copy = self
        copy.endTime = endTime
        return copy
    }
    
    /// 设置时间范围
    ///
    /// - Parameters:
    ///   - start: 开始时间 (格式: 2021-04-30 08:00:00)
    ///   - end: 结束时间 (格式: 2021-04-30 09:00:00)
    /// - Returns: 更新后的请求对象
    public func timeRange(start: String, end: String) -> Self {
        var copy = self
        copy.startTime = start
        copy.endTime = end
        return copy
    }
    
    /// 设置订单编号
    ///
    /// - Parameter orderId: 订单编号
    /// - Returns: 更新后的请求对象
    public func orderId(_ orderId: String) -> Self {
        var copy = self
        copy.orderId = orderId
        return copy
    }
    
    /// 设置折淘客授权 SID
    ///
    /// - Parameter sid: 折淘客授权 SID
    /// - Returns: 更新后的请求对象
    public func sid(_ sid: String) -> Self {
        var copy = self
        copy.sid = sid
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case queryType = "type"
        case page
        case pageSize = "page_size"
        case startTime
        case endTime
        case orderId = "orderid"
        case sid
    }
}
