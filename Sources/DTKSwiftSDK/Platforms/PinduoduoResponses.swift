import Foundation

// MARK: - PinduoduoConvertResponse

/// 拼多多转链响应
///
/// convert 接口的响应
///
/// ## 使用示例
/// ```swift
/// let response = try await client.pinduoduo.convert(request)
/// if response.isSuccess {
///     print("推广链接: \(response.mobileShortURL ?? "")")
///     print("短链接: \(response.shortURL ?? "")")
/// }
/// ```
public struct PinduoduoConvertResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 商品 ID
    public let goodsID: String?
    
    /// 商品名称
    public let goodsName: String?
    
    /// 商品图片 URL
    public let goodsImageURL: String?
    
    /// 商品价格（单位：分）
    public let minGroupPrice: Int?
    
    /// 商品原价（单位：分）
    public let minNormalPrice: Int?
    
    /// 优惠券面额（单位：分）
    public let couponDiscount: Int?
    
    /// 优惠券开始时间（秒级时间戳）
    public let couponStartTime: Int64?
    
    /// 优惠券结束时间（秒级时间戳）
    public let couponEndTime: Int64?
    
    /// 优惠券总量
    public let couponTotalQuantity: Int?
    
    /// 优惠券剩余量
    public let couponRemainQuantity: Int?
    
    /// 佣金比例（千分比）
    public let promotionRate: Int?
    
    /// 推广链接
    public let mobileURL: String?
    
    /// 推广短链接
    public let mobileShortURL: String?
    
    /// 推广长链接
    public let url: String?
    
    /// 推广短链接
    public let shortURL: String?
    
    /// 二维码 URL
    public let qrcodeURL: String?
    
    /// 微信小程序信息
    public let weAppInfo: PinduoduoWeAppInfo?
    
    /// QQ 小程序信息
    public let qqAppInfo: PinduoduoQQAppInfo?
    
    /// 商品描述
    public let goodsDesc: String?
    
    /// 商品类目 ID
    public let catID: String?
    
    /// 商品类目名称
    public let catName: String?
    
    /// 店铺名称
    public let mallName: String?
    
    /// 商家类型：1-个人，2-企业，3-旗舰店，4-专卖店，5-专营店，6-普通店
    public let merchantType: Int?
    
    /// 已售卖件数
    public let salesTip: String?
    
    /// 服务标签列表
    public let serviceTags: [Int]?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case goodsID = "goods_id"
        case goodsName = "goods_name"
        case goodsImageURL = "goods_image_url"
        case minGroupPrice = "min_group_price"
        case minNormalPrice = "min_normal_price"
        case couponDiscount = "coupon_discount"
        case couponStartTime = "coupon_start_time"
        case couponEndTime = "coupon_end_time"
        case couponTotalQuantity = "coupon_total_quantity"
        case couponRemainQuantity = "coupon_remain_quantity"
        case promotionRate = "promotion_rate"
        case mobileURL = "mobile_url"
        case mobileShortURL = "mobile_short_url"
        case url
        case shortURL = "short_url"
        case qrcodeURL = "qrcode_url"
        case weAppInfo = "we_app_info"
        case qqAppInfo = "qq_app_info"
        case goodsDesc = "goods_desc"
        case catID = "cat_id"
        case catName = "cat_name"
        case mallName = "mall_name"
        case merchantType = "merchant_type"
        case salesTip = "sales_tip"
        case serviceTags = "service_tags"
    }
}

/// 拼多多微信小程序信息
public struct PinduoduoWeAppInfo: Codable {
    /// 小程序 AppID
    public let appID: String?
    
    /// 小程序页面路径
    public let pagePath: String?
    
    /// 小程序标题
    public let title: String?
    
    /// 小程序图片 URL
    public let imageURL: String?
    
    private enum CodingKeys: String, CodingKey {
        case appID = "app_id"
        case pagePath = "page_path"
        case title
        case imageURL = "image_url"
    }
}

/// 拼多多 QQ 小程序信息
public struct PinduoduoQQAppInfo: Codable {
    /// 小程序 AppID
    public let appID: String?
    
    /// 小程序页面路径
    public let pagePath: String?
    
    /// 小程序标题
    public let title: String?
    
    /// 小程序图片 URL
    public let imageURL: String?
    
    private enum CodingKeys: String, CodingKey {
        case appID = "app_id"
        case pagePath = "page_path"
        case title
        case imageURL = "image_url"
    }
}

// MARK: - PinduoduoGoodsDetailSimpleResponse

/// 拼多多商品详情响应（简版）
///
/// goods_detail_simple 接口的响应
///
/// ## 使用示例
/// ```swift
/// let response = try await client.pinduoduo.goodsDetailSimple(request)
/// if response.isSuccess {
///     print("商品名称: \(response.goodsName ?? "")")
///     print("商品价格: \(response.minGroupPrice ?? 0) 分")
/// }
/// ```
public struct PinduoduoGoodsDetailSimpleResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 商品 ID
    public let goodsID: String?
    
    /// 商品名称
    public let goodsName: String?
    
    /// 商品图片 URL
    public let goodsImageURL: String?
    
    /// 商品轮播图列表
    public let goodsGalleryURLs: [String]?
    
    /// 商品价格（单位：分）
    public let minGroupPrice: Int?
    
    /// 商品原价（单位：分）
    public let minNormalPrice: Int?
    
    /// 优惠券面额（单位：分）
    public let couponDiscount: Int?
    
    /// 优惠券开始时间（秒级时间戳）
    public let couponStartTime: Int64?
    
    /// 优惠券结束时间（秒级时间戳）
    public let couponEndTime: Int64?
    
    /// 优惠券总量
    public let couponTotalQuantity: Int?
    
    /// 优惠券剩余量
    public let couponRemainQuantity: Int?
    
    /// 佣金比例（千分比）
    public let promotionRate: Int?
    
    /// 商品描述
    public let goodsDesc: String?
    
    /// 商品详情图片列表
    public let goodsDetailImages: [String]?
    
    /// 商品类目 ID
    public let catID: String?
    
    /// 商品类目名称
    public let catName: String?
    
    /// 店铺名称
    public let mallName: String?
    
    /// 商家类型：1-个人，2-企业，3-旗舰店，4-专卖店，5-专营店，6-普通店
    public let merchantType: Int?
    
    /// 已售卖件数
    public let salesTip: String?
    
    /// 服务标签列表
    public let serviceTags: [Int]?
    
    /// 商品评价数
    public let goodsEvalCount: Int?
    
    /// 商品好评率（千分比）
    public let goodsEvalScore: Int?
    
    /// 是否有优惠券
    public let hasCoupon: Bool?
    
    /// 是否有店铺券
    public let hasMallCoupon: Bool?
    
    /// 优惠标签列表
    public let promotionTags: [String]?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case goodsID = "goods_id"
        case goodsName = "goods_name"
        case goodsImageURL = "goods_image_url"
        case goodsGalleryURLs = "goods_gallery_urls"
        case minGroupPrice = "min_group_price"
        case minNormalPrice = "min_normal_price"
        case couponDiscount = "coupon_discount"
        case couponStartTime = "coupon_start_time"
        case couponEndTime = "coupon_end_time"
        case couponTotalQuantity = "coupon_total_quantity"
        case couponRemainQuantity = "coupon_remain_quantity"
        case promotionRate = "promotion_rate"
        case goodsDesc = "goods_desc"
        case goodsDetailImages = "goods_detail_images"
        case catID = "cat_id"
        case catName = "cat_name"
        case mallName = "mall_name"
        case merchantType = "merchant_type"
        case salesTip = "sales_tip"
        case serviceTags = "service_tags"
        case goodsEvalCount = "goods_eval_count"
        case goodsEvalScore = "goods_eval_score"
        case hasCoupon = "has_coupon"
        case hasMallCoupon = "has_mall_coupon"
        case promotionTags = "promotion_tags"
    }
}

// MARK: - PinduoduoGoodsDetailFullResponse

/// 拼多多商品详情响应（详版）
///
/// goods_detail_full 接口的响应
///
/// ## 使用示例
/// ```swift
/// let response = try await client.pinduoduo.goodsDetailFull(request)
/// if response.isSuccess, let items = response.goodsList {
///     for item in items {
///         print("商品: \(item.goodsName ?? "")")
///         print("价格: \(item.minGroupPrice ?? 0) 分")
///     }
/// }
/// ```
public struct PinduoduoGoodsDetailFullResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 商品列表
    public let goodsList: [PinduoduoGoodsItem]?
    
    /// 总记录数
    public let totalCount: Int?
    
    /// 搜索 ID（用于翻页）
    public let searchID: String?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case goodsList = "goods_list"
        case totalCount = "total_count"
        case searchID = "search_id"
    }
}

/// 拼多多商品项
public struct PinduoduoGoodsItem: Codable {
    /// 商品 ID
    public let goodsID: String?
    
    /// 商品名称
    public let goodsName: String?
    
    /// 商品图片 URL
    public let goodsImageURL: String?
    
    /// 商品轮播图列表
    public let goodsGalleryURLs: [String]?
    
    /// 商品价格（单位：分）
    public let minGroupPrice: Int?
    
    /// 商品原价（单位：分）
    public let minNormalPrice: Int?
    
    /// 优惠券面额（单位：分）
    public let couponDiscount: Int?
    
    /// 优惠券开始时间（秒级时间戳）
    public let couponStartTime: Int64?
    
    /// 优惠券结束时间（秒级时间戳）
    public let couponEndTime: Int64?
    
    /// 优惠券总量
    public let couponTotalQuantity: Int?
    
    /// 优惠券剩余量
    public let couponRemainQuantity: Int?
    
    /// 佣金比例（千分比）
    public let promotionRate: Int?
    
    /// 商品描述
    public let goodsDesc: String?
    
    /// 商品类目 ID
    public let catID: String?
    
    /// 商品类目名称
    public let catName: String?
    
    /// 店铺名称
    public let mallName: String?
    
    /// 商家类型：1-个人，2-企业，3-旗舰店，4-专卖店，5-专营店，6-普通店
    public let merchantType: Int?
    
    /// 已售卖件数
    public let salesTip: String?
    
    /// 服务标签列表
    public let serviceTags: [Int]?
    
    /// 商品评价数
    public let goodsEvalCount: Int?
    
    /// 商品好评率（千分比）
    public let goodsEvalScore: Int?
    
    /// 是否有优惠券
    public let hasCoupon: Bool?
    
    /// 是否有店铺券
    public let hasMallCoupon: Bool?
    
    /// 优惠标签列表
    public let promotionTags: [String]?
    
    /// 活动类型列表
    public let activityType: [Int]?
    
    /// 商品标签列表
    public let goodsTags: [Int]?
    
    /// 预估佣金（单位：分）
    public let promotionAmount: Int?
    
    /// 店铺类型：1-个人，2-企业
    public let mallCPS: Int?
    
    /// 优惠券 ID
    public let couponID: String?
    
    /// 优惠券最小订单金额（单位：分）
    public let couponMinOrderAmount: Int?
    
    /// 优惠券开始时间（格式：yyyy-MM-dd HH:mm:ss）
    public let couponStartTimeStr: String?
    
    /// 优惠券结束时间（格式：yyyy-MM-dd HH:mm:ss）
    public let couponEndTimeStr: String?
    
    private enum CodingKeys: String, CodingKey {
        case goodsID = "goods_id"
        case goodsName = "goods_name"
        case goodsImageURL = "goods_image_url"
        case goodsGalleryURLs = "goods_gallery_urls"
        case minGroupPrice = "min_group_price"
        case minNormalPrice = "min_normal_price"
        case couponDiscount = "coupon_discount"
        case couponStartTime = "coupon_start_time"
        case couponEndTime = "coupon_end_time"
        case couponTotalQuantity = "coupon_total_quantity"
        case couponRemainQuantity = "coupon_remain_quantity"
        case promotionRate = "promotion_rate"
        case goodsDesc = "goods_desc"
        case catID = "cat_id"
        case catName = "cat_name"
        case mallName = "mall_name"
        case merchantType = "merchant_type"
        case salesTip = "sales_tip"
        case serviceTags = "service_tags"
        case goodsEvalCount = "goods_eval_count"
        case goodsEvalScore = "goods_eval_score"
        case hasCoupon = "has_coupon"
        case hasMallCoupon = "has_mall_coupon"
        case promotionTags = "promotion_tags"
        case activityType = "activity_type"
        case goodsTags = "goods_tags"
        case promotionAmount = "promotion_amount"
        case mallCPS = "mall_cps"
        case couponID = "coupon_id"
        case couponMinOrderAmount = "coupon_min_order_amount"
        case couponStartTimeStr = "coupon_start_time_str"
        case couponEndTimeStr = "coupon_end_time_str"
    }
}

// MARK: - PinduoduoOrderResponse

/// 拼多多订单查询响应
///
/// query_orders 接口的响应
///
/// ## 使用示例
/// ```swift
/// let response = try await client.pinduoduo.queryOrders(request)
/// if response.isSuccess, let orders = response.orderList {
///     for order in orders {
///         print("订单号: \(order.orderSN ?? "")")
///         print("订单金额: \(order.orderAmount ?? 0) 分")
///     }
/// }
/// ```
public struct PinduoduoOrderResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 订单列表
    public let orderList: [PinduoduoOrder]?
    
    /// 总记录数
    public let totalCount: Int?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case orderList = "order_list"
        case totalCount = "total_count"
    }
}

/// 拼多多订单信息
public struct PinduoduoOrder: Codable {
    /// 订单号
    public let orderSN: String?
    
    /// 商品 ID
    public let goodsID: String?
    
    /// 商品名称
    public let goodsName: String?
    
    /// 商品图片 URL
    public let goodsImageURL: String?
    
    /// 商品数量
    public let goodsQuantity: Int?
    
    /// 商品单价（单位：分）
    public let goodsPrice: Int?
    
    /// 订单金额（单位：分）
    public let orderAmount: Int?
    
    /// 实际支付金额（单位：分）
    public let orderPayAmount: Int?
    
    /// 佣金比例（千分比）
    public let promotionRate: Int?
    
    /// 佣金金额（单位：分）
    public let promotionAmount: Int?
    
    /// 订单状态：0-已支付，1-已成团，2-确认收货，3-审核成功，4-审核失败，5-已结算
    public let orderStatus: Int?
    
    /// 订单状态描述
    public let orderStatusDesc: String?
    
    /// 订单创建时间（秒级时间戳）
    public let orderCreateTime: Int64?
    
    /// 订单支付时间（秒级时间戳）
    public let orderPayTime: Int64?
    
    /// 订单成团时间（秒级时间戳）
    public let orderGroupSuccessTime: Int64?
    
    /// 订单确认收货时间（秒级时间戳）
    public let orderReceiveTime: Int64?
    
    /// 订单结算时间（秒级时间戳）
    public let orderSettleTime: Int64?
    
    /// 订单更新时间（秒级时间戳）
    public let orderModifyTime: Int64?
    
    /// 推广位 ID
    public let pid: String?
    
    /// 自定义参数
    public let customParameters: String?
    
    /// 订单类型：1-推广订单，2-直播间订单
    public let orderType: Int?
    
    /// 是否直推：0-非直推，1-直推
    public let isDirect: Int?
    
    /// 商品类目 ID
    public let catID: String?
    
    /// 商品类目名称
    public let catName: String?
    
    /// 店铺名称
    public let mallName: String?
    
    /// 店铺 ID
    public let mallID: String?
    
    /// 优惠券面额（单位：分）
    public let couponDiscount: Int?
    
    /// 是否使用红包：0-未使用，1-已使用
    public let redPacketType: Int?
    
    /// 订单审核失败原因
    public let failReason: String?
    
    /// 批次号
    public let batchNo: String?
    
    /// 招商多多客 ID
    public let zsDuoID: String?
    
    private enum CodingKeys: String, CodingKey {
        case orderSN = "order_sn"
        case goodsID = "goods_id"
        case goodsName = "goods_name"
        case goodsImageURL = "goods_image_url"
        case goodsQuantity = "goods_quantity"
        case goodsPrice = "goods_price"
        case orderAmount = "order_amount"
        case orderPayAmount = "order_pay_amount"
        case promotionRate = "promotion_rate"
        case promotionAmount = "promotion_amount"
        case orderStatus = "order_status"
        case orderStatusDesc = "order_status_desc"
        case orderCreateTime = "order_create_time"
        case orderPayTime = "order_pay_time"
        case orderGroupSuccessTime = "order_group_success_time"
        case orderReceiveTime = "order_receive_time"
        case orderSettleTime = "order_settle_time"
        case orderModifyTime = "order_modify_time"
        case pid
        case customParameters = "custom_parameters"
        case orderType = "order_type"
        case isDirect = "is_direct"
        case catID = "cat_id"
        case catName = "cat_name"
        case mallName = "mall_name"
        case mallID = "mall_id"
        case couponDiscount = "coupon_discount"
        case redPacketType = "red_packet_type"
        case failReason = "fail_reason"
        case batchNo = "batch_no"
        case zsDuoID = "zs_duo_id"
    }
}

// MARK: - PinduoduoAuthorizeResponse

/// 拼多多授权备案响应
///
/// authorize 接口的响应
///
/// ## 使用示例
/// ```swift
/// let response = try await client.pinduoduo.authorize(request)
/// if response.isSuccess {
///     print("授权 URL: \(response.authorizeURL ?? "")")
///     if let weAppInfo = response.weAppInfo {
///         print("微信小程序路径: \(weAppInfo.pagePath ?? "")")
///     }
/// }
/// ```
public struct PinduoduoAuthorizeResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 授权 URL（用于在浏览器中打开进行授权）
    public let authorizeURL: String?
    
    /// 微信小程序信息
    public let weAppInfo: PinduoduoWeAppInfo?
    
    /// QQ 小程序信息
    public let qqAppInfo: PinduoduoQQAppInfo?
    
    /// 授权二维码 URL
    public let qrcodeURL: String?
    
    /// 移动端授权 URL
    public let mobileURL: String?
    
    /// 移动端授权短链接
    public let mobileShortURL: String?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case authorizeURL = "authorize_url"
        case weAppInfo = "we_app_info"
        case qqAppInfo = "qq_app_info"
        case qrcodeURL = "qrcode_url"
        case mobileURL = "mobile_url"
        case mobileShortURL = "mobile_short_url"
    }
}
