import Foundation

// MARK: - ElemeConvertRequest

/// 饿了么商品转链请求
///
/// 根据饿了么活动 ID 生成联盟推广链接
///
/// ## 使用示例
/// ```swift
/// let request = ElemeConvertRequest(sid: "your-sid", activityId: "10144")
///     .customerId("100000")
/// ```
public struct ElemeConvertRequest: DTKRequest {
    public typealias Response = ElemeConvertResponse
    
    public let path = "/api/open_eleme_generateLink.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 淘客账号授权 SID
    public let sid: String
    
    /// 饿了么活动 ID
    /// 活动ID：10144，饿了么天天领红包，最高抢66元大额红包，预估佣金收益6%
    /// 活动ID：11862，限时快闪，最高领18元红包
    /// 活动ID：12819，闪购天天领红包，预估佣金收益6%
    /// 活动ID：12628，淘宝闪购，领最高15元红包，预估佣金收益6%
    /// 活动ID：12688，来闪购一下 可赢免单福利，闪购大额满减红包，预估佣金收益6%
    /// 活动ID：12918，淘宝闪购惊喜福利，1分钱喝奶茶，预估佣金收益6%
    public let activityId: String
    
    // MARK: - Optional Parameters
    
    /// 自定义参数 (可选)
    /// 只允许数字，最大长度11位
    /// 此字段可以用来区分用户，进行下级返利
    public var customerId: String?
    
    // MARK: - Initialization
    
    /// 创建新的饿了么转链请求
    ///
    /// - Parameters:
    ///   - sid: 淘客账号授权 SID
    ///   - activityId: 饿了么活动 ID
    public init(sid: String, activityId: String) {
        self.sid = sid
        self.activityId = activityId
    }
    
    // MARK: - Builder Methods
    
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
        case activityId = "activity_id"
        case customerId = "customer_id"
    }
}

// MARK: - ElemeOrderQueryRequest

/// 饿了么订单查询请求
///
/// 查询饿了么推广订单列表（通过折淘客联盟订单接口）
///
/// ## 使用示例
/// ```swift
/// let request = ElemeOrderQueryRequest(queryType: 1, page: 1, pageSize: 20)
///     .timeRange(start: "2021-04-30 08:00:00", end: "2021-04-30 09:00:00")
///     .sid("your-sid")
/// ```
public struct ElemeOrderQueryRequest: DTKRequest {
    public typealias Response = ElemeOrderResponse
    
    public let path = "/api/open_lianmeng_orderList.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 时间类型
    /// 1: 按照订单支付时间获取
    /// 2: 按照订单更新时间获取
    /// 3: 按照订单编号获取
    public let queryType: Int
    
    /// 页码 (从 1 开始)
    public let page: Int
    
    /// 每页数量 (默认 50，最大 50)
    public let pageSize: Int
    
    /// 订单所属平台 ID (固定为 8 表示饿了么)
    /// 1美团、2考拉、3苏宁、4淘宝、5京东、6拼多多、7唯品会、8饿了么、9抖音
    public let sanPingtaiId: String
    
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
    /// 无值表示获取 appkey 下所有饿了么订单
    public var sid: String?
    
    // MARK: - Initialization
    
    /// 创建新的饿了么订单查询请求
    ///
    /// - Parameters:
    ///   - queryType: 时间类型 (1: 按支付时间, 2: 按更新时间, 3: 按订单编号)
    ///   - page: 页码 (从 1 开始)
    ///   - pageSize: 每页数量 (最大 50)
    public init(queryType: Int, page: Int, pageSize: Int = 50) {
        self.queryType = queryType
        self.page = page
        self.pageSize = min(pageSize, 50)
        self.sanPingtaiId = "8" // 固定为饿了么平台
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
        case sanPingtaiId = "san_pingtai_id"
        case startTime
        case endTime
        case orderId = "orderid"
        case sid
    }
}
