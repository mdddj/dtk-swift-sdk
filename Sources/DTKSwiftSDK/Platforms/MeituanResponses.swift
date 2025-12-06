import Foundation

// MARK: - MeituanConvertResponse

/// 美团转链响应
///
/// convert 接口的响应
public struct MeituanConvertResponse: DTKResponse {
    /// 状态码，0 表示成功
    public let statusCode: Int?
    
    /// 状态描述
    public let des: String?
    
    /// 推广链接
    public let data: String?
    
    /// 小程序二维码推广小图
    public let wxMiniPic: String?
    
    /// 长链接二维码推广大图
    public let qrcodeChangPic: String?
    
    /// 小程序二维码推广大图
    public let qrcodeWxPic: String?
    
    /// 状态码 (用于 DTKResponse 协议)
    public var status: Int {
        return statusCode == 0 ? 200 : 400
    }
    
    private enum CodingKeys: String, CodingKey {
        case statusCode = "status"
        case des
        case data
        case wxMiniPic = "wx_mini_pic"
        case qrcodeChangPic = "qrcode_chang_pic"
        case qrcodeWxPic = "qrcode_wx_pic"
    }
}

// MARK: - MeituanOrderResponse

/// 美团订单查询响应
///
/// queryOrders 接口的响应
public struct MeituanOrderResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 订单列表
    public let content: [MeituanOrderInfo]?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case content
    }
}

// MARK: - MeituanOrderInfo

/// 美团订单信息
public struct MeituanOrderInfo: Decodable {
    /// 折淘客自动增长列
    public let code: String?
    
    /// 折淘客账号
    public let account: String?
    
    /// 折淘客 appkey
    public let appkeyZtk: String?
    
    /// 美团原始推广位 SID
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
    /// 0: 团购订单
    /// 2: 酒店订单
    /// 4: 外卖订单
    /// 5: 话费&团好货订单
    /// 6: 闪购订单
    /// 8: 优选订单
    public let orderType: String?
    
    /// 折淘客授权 SID
    public let sidZtk: String?
    
    /// 推广者自定义编号
    public let customerIdZtk: String?
    
    /// 推广者平台类型，默认 zhetaoke
    public let platformZtk: String?
    
    /// 活动 ID
    public let actId: String?
    
    /// 业务线类型
    /// 1: 平台
    /// 2: 外卖/闪购
    /// 3: 酒店
    /// 4: 优选
    /// 5: 团APP拉新
    public let businessLine: String?
    
    /// 子业务线
    /// 当是外卖订单时，subBusinessLine=1
    /// 当是闪购订单时，subBusinessLine=2
    public let subBusinessLine: String?
    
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
        case businessLine
        case subBusinessLine
    }
}
