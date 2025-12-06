import Foundation

// MARK: - ElemeConvertResponse

/// 饿了么转链响应
///
/// convert 接口的响应
public struct ElemeConvertResponse: DTKResponse {
    /// 阿里本地生活联盟饿了么推广响应
    public let response: ElemePromotionResponse?
    
    /// 状态码 (用于 DTKResponse 协议)
    public var status: Int {
        return response?.resultCode == 0 ? 200 : 400
    }
    
    private enum CodingKeys: String, CodingKey {
        case response = "alibaba_alsc_union_eleme_promotion_officialactivity_get_response"
    }
}

// MARK: - ElemePromotionResponse

/// 饿了么推广活动响应
public struct ElemePromotionResponse: Decodable {
    /// 活动数据
    public let data: ElemeActivityData?
    
    /// 响应消息
    public let message: String?
    
    /// 请求 ID
    public let requestId: String?
    
    /// 结果码，0 表示成功
    public let resultCode: Int?
    
    private enum CodingKeys: String, CodingKey {
        case data
        case message
        case requestId = "request_id"
        case resultCode = "result_code"
    }
}

// MARK: - ElemeActivityData

/// 饿了么活动数据
public struct ElemeActivityData: Decodable {
    /// 活动描述
    public let description: String?
    
    /// 结束时间（秒）
    public let endTime: Int64?
    
    /// 活动 ID
    public let id: String?
    
    /// 推广链接信息
    public let link: ElemeLink?
    
    /// 活动创意图片
    public let picture: String?
    
    /// 起始时间（秒）
    public let startTime: Int64?
    
    /// 活动标题
    public let title: String?
    
    private enum CodingKeys: String, CodingKey {
        case description
        case endTime = "end_time"
        case id
        case link
        case picture
        case startTime = "start_time"
        case title
    }
}

// MARK: - ElemeLink

/// 饿了么推广链接信息
public struct ElemeLink: Decodable {
    /// 支付宝小程序推广链接
    public let alipayMiniUrl: String?
    
    /// 饿了么唤端链接
    public let eleSchemeUrl: String?
    
    /// H5 推广地址短链
    public let h5ShortLink: String?
    
    /// H5 推广地址
    public let h5Url: String?
    
    /// 微信独立二维码
    public let miniQrcode: String?
    
    /// 推广图片地址
    public let picture: String?
    
    /// 淘宝独立二维码
    public let tbMiniQrcode: String?
    
    /// 淘宝二维码图片地址
    public let tbQrCode: String?
    
    /// 小程序 appId
    public let wxAppid: String?
    
    /// 微信小程序 path 链接
    public let wxPath: String?
    
    private enum CodingKeys: String, CodingKey {
        case alipayMiniUrl = "alipay_mini_url"
        case eleSchemeUrl = "ele_scheme_url"
        case h5ShortLink = "h5_short_link"
        case h5Url = "h5_url"
        case miniQrcode = "mini_qrcode"
        case picture
        case tbMiniQrcode = "tb_mini_qrcode"
        case tbQrCode = "tb_qr_code"
        case wxAppid = "wx_appid"
        case wxPath = "wx_path"
    }
}

// MARK: - ElemeOrderResponse

/// 饿了么订单查询响应
///
/// queryOrders 接口的响应
public struct ElemeOrderResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 订单列表
    public let content: [ElemeOrderInfo]?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case content
    }
}

// MARK: - ElemeOrderInfo

/// 饿了么订单信息
public struct ElemeOrderInfo: Decodable {
    /// 折淘客自动增长列
    public let code: String?
    
    /// 折淘客账号
    public let account: String?
    
    /// 折淘客 appkey
    public let appkeyZtk: String?
    
    /// 原始推广位 SID
    public let sid: String?
    
    /// 折淘客是否结算: 0-未结算, 1-已结算
    public let isJiesuan: String?
    
    /// 折淘客结算时间
    public let jiesuanTime: String?
    
    /// 折淘客结算金额
    public let jiesuanProfit: String?
    
    /// 订单编号
    public let orderId: String?
    
    /// 订单支付时间
    public let payTime: String?
    
    /// 订单实际支付金额
    public let payPrice: String?
    
    /// 预估佣金
    public let profit: Double?
    
    /// 订单标题
    public let smsTitle: String?
    
    /// 退款金额
    public let refundPrice: Double?
    
    /// 退款时间
    public let refundTime: String?
    
    /// 订单状态: 1-已付款, 8-已完成, 9-已退款或风控
    public let status: String?
    
    /// 数据最后更新时间
    public let updateTime: String?
    
    /// 订单类型
    public let orderType: String?
    
    /// 折淘客授权 SID
    public let sidZtk: String?
    
    /// 推广者自定义编号
    public let customerIdZtk: String?
    
    /// 推广者平台类型，默认 zhetaoke
    public let platformZtk: String?
    
    /// 活动 ID
    public let actId: String?
    
    /// 订单所属平台名称
    public let sanPingtai: String?
    
    /// 订单所属平台 ID
    /// 1美团、2考拉、3苏宁、4淘宝、5京东、6拼多多、7唯品会、8饿了么、9抖音
    public let sanPingtaiId: String?
    
    private enum CodingKeys: String, CodingKey {
        case code
        case account
        case appkeyZtk = "appkey_ztk"
        case sid
        case isJiesuan = "is_jiesuan"
        case jiesuanTime = "jiesuan_time"
        case jiesuanProfit = "jiesuan_profit"
        case orderId = "orderid"
        case payTime = "paytime"
        case payPrice = "payprice"
        case profit
        case smsTitle = "smstitle"
        case refundPrice = "refundprice"
        case refundTime = "refundtime"
        case status
        case updateTime = "update_time"
        case orderType = "type"
        case sidZtk = "sid_ztk"
        case customerIdZtk = "customer_id_ztk"
        case platformZtk = "platform_ztk"
        case actId
        case sanPingtai = "san_pingtai"
        case sanPingtaiId = "san_pingtai_id"
    }
}
