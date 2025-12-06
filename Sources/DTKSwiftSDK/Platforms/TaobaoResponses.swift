import Foundation

// MARK: - ConvertResponse

/// 高佣转链响应 (商品ID)
///
/// convert_by_item_id 接口的响应
///
/// ## 使用示例
/// ```swift
/// let response = try await client.taobao.convertByItemID(request)
/// if response.isSuccess {
///     print("推广链接: \(response.itemURL ?? "")")
///     print("淘口令: \(response.tkl ?? "")")
/// }
/// ```
public struct ConvertResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 推广长链接
    public let itemURL: String?
    
    /// 二合一推广链接 (带优惠券)
    public let couponClickURL: String?
    
    /// 淘宝短链接
    public let shortURL: String?
    
    /// 淘宝短链接2 (可拉起手淘)
    public let shortURL2: String?
    
    /// 淘口令
    public let tkl: String?
    
    /// 商品 ID
    public let taoID: String?
    
    /// 商品详情 (signurl=5 时返回)
    public let goodsDetail: GoodsDetail?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case itemURL = "item_url"
        case couponClickURL = "coupon_click_url"
        case shortURL = "shorturl"
        case shortURL2 = "shorturl2"
        case tkl
        case taoID = "tao_id"
        case goodsDetail = "goods_detail"
    }
}

// MARK: - ConvertByTKLResponse

/// 高佣转链响应 (淘口令)
///
/// convert_by_tkl 接口的响应
///
/// ## 使用示例
/// ```swift
/// let response = try await client.taobao.convertByTKL(request)
/// if response.isSuccess {
///     print("转换后的淘口令: \(response.resultTKL ?? "")")
///     print("推广链接: \(response.resultURL ?? "")")
/// }
/// ```
public struct ConvertByTKLResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 转换后的文案
    public let content: String?
    
    /// 商品 ID
    public let taoID: String?
    
    /// 平台类型: 1-淘宝, 2-京东, 3-拼多多, 4-苏宁, 5-唯品会, 6-美团
    public let plat: String?
    
    /// 淘宝子平台: 1-淘宝, 2-天猫, 3-天猫超市
    public let plat2: String?
    
    /// 是否有优惠券
    public let isYouquan: String?
    
    /// 商品主图
    public let pic: String?
    
    /// 一级分类 ID
    public let cid1: String?
    
    /// 一级分类名称
    public let cid1Name: String?
    
    /// 二级分类 ID
    public let cid2: String?
    
    /// 二级分类名称
    public let cid2Name: String?
    
    /// 总销量
    public let volume: String?
    
    /// 评论数量
    public let commentCount: String?
    
    /// 商品短标题
    public let title: String?
    
    /// 商品长标题
    public let taoTitle: String?
    
    /// 原始价格
    public let size: String?
    
    /// 券后价格
    public let quanhouJiage: String?
    
    /// 佣金比例
    public let tkrate3: String?
    
    /// 佣金金额
    public let tkfee3: String?
    
    /// 优惠券金额
    public let couponInfoMoney: String?
    
    /// 店铺昵称
    public let nick: String?
    
    /// 生成的推广淘口令
    public let resultTKL: String?
    
    /// 生成的推广链接
    public let resultURL: String?
    
    /// 文案是否纯文字: 0-否, 1-是
    public let chunwenzi: String?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case content
        case taoID = "tao_id"
        case plat
        case plat2
        case isYouquan = "is_youquan"
        case pic
        case cid1
        case cid1Name = "cid1_name"
        case cid2
        case cid2Name = "cid2_name"
        case volume
        case commentCount
        case title
        case taoTitle = "tao_title"
        case size
        case quanhouJiage = "quanhou_jiage"
        case tkrate3
        case tkfee3
        case couponInfoMoney = "coupon_info_money"
        case nick
        case resultTKL = "result_tkl"
        case resultURL = "result_url"
        case chunwenzi
    }
}

// MARK: - BatchConvertResponse

/// 批量高佣转链响应
///
/// batch_convert 接口的响应
///
/// ## 使用示例
/// ```swift
/// let response = try await client.taobao.batchConvert(request)
/// if response.isSuccess, let items = response.data {
///     for item in items {
///         print("渠道 \(item.relationID ?? ""): \(item.itemURL ?? "")")
///     }
/// }
/// ```
public struct BatchConvertResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 转链结果列表
    public let data: [BatchConvertItem]?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case data
    }
}

/// 批量转链结果项
public struct BatchConvertItem: Codable {
    /// 渠道关系 ID
    public let relationID: String?
    
    /// 推广长链接
    public let itemURL: String?
    
    /// 二合一推广链接
    public let couponClickURL: String?
    
    /// 淘口令
    public let tkl: String?
    
    private enum CodingKeys: String, CodingKey {
        case relationID = "relation_id"
        case itemURL = "item_url"
        case couponClickURL = "coupon_click_url"
        case tkl
    }
}

// MARK: - QueryOrdersResponse

/// 订单查询响应
///
/// query_orders 接口的响应
///
/// ## 使用示例
/// ```swift
/// let response = try await client.taobao.queryOrders(request)
/// if response.isSuccess, let data = response.data {
///     print("是否有下一页: \(data.hasNext ?? false)")
///     if let orders = data.results {
///         for order in orders {
///             print("订单号: \(order.tradeID ?? "")")
///         }
///     }
/// }
/// ```
public struct QueryOrdersResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 订单列表数据
    public let data: QueryOrdersData?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case data
    }
}

/// 订单查询数据
public struct QueryOrdersData: Codable {
    /// 是否有下一页
    public let hasNext: Bool?
    
    /// 订单列表
    public let results: [OrderInfo]?
    
    private enum CodingKeys: String, CodingKey {
        case hasNext = "has_next"
        case results
    }
}

/// 订单信息
public struct OrderInfo: Codable {
    /// 订单编号
    public let tradeID: String?
    
    /// 父订单编号
    public let tradeParentID: String?
    
    /// 商品 ID
    public let numIID: String?
    
    /// 商品标题
    public let itemTitle: String?
    
    /// 商品图片
    public let itemImg: String?
    
    /// 商品数量
    public let itemNum: Int?
    
    /// 商品单价
    public let itemPrice: String?
    
    /// 付款金额
    public let alipayTotalPrice: String?
    
    /// 预估收入
    public let pubSharePreFee: String?
    
    /// 结算金额
    public let pubShareFee: String?
    
    /// 佣金比例
    public let totalCommissionRate: String?
    
    /// 订单状态
    public let tkStatus: Int?
    
    /// 创建时间
    public let tkCreateTime: String?
    
    /// 付款时间
    public let tkPaidTime: String?
    
    /// 结算时间
    public let tkEarningTime: String?
    
    /// 渠道关系 ID
    public let relationID: String?
    
    /// 会员运营 ID
    public let specialID: String?
    
    /// 店铺名称
    public let sellerShopTitle: String?
    
    /// 卖家昵称
    public let sellerNick: String?
    
    private enum CodingKeys: String, CodingKey {
        case tradeID = "trade_id"
        case tradeParentID = "trade_parent_id"
        case numIID = "num_iid"
        case itemTitle = "item_title"
        case itemImg = "item_img"
        case itemNum = "item_num"
        case itemPrice = "item_price"
        case alipayTotalPrice = "alipay_total_price"
        case pubSharePreFee = "pub_share_pre_fee"
        case pubShareFee = "pub_share_fee"
        case totalCommissionRate = "total_commission_rate"
        case tkStatus = "tk_status"
        case tkCreateTime = "tk_create_time"
        case tkPaidTime = "tk_paid_time"
        case tkEarningTime = "tk_earning_time"
        case relationID = "relation_id"
        case specialID = "special_id"
        case sellerShopTitle = "seller_shop_title"
        case sellerNick = "seller_nick"
    }
}

// MARK: - CreateTKLResponse

/// 创建淘口令响应
///
/// create_tkl 接口的响应
///
/// ## 使用示例
/// ```swift
/// let response = try await client.taobao.createTKL(request)
/// if response.isSuccess {
///     print("生成的淘口令: \(response.tkl ?? "")")
/// }
/// ```
public struct CreateTKLResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 生成的淘口令
    public let tkl: String?
    
    /// 淘口令模型
    public let model: String?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case tkl
        case model
    }
}

// MARK: - ParseItemIDResponse

/// 解析商品编号响应
///
/// parse_item_id 接口的响应
///
/// ## 使用示例
/// ```swift
/// let response = try await client.taobao.parseItemID(request)
/// if response.isSuccess {
///     print("商品 ID: \(response.numIID ?? "")")
///     print("商品标题: \(response.title ?? "")")
/// }
/// ```
public struct ParseItemIDResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 商品 ID
    public let numIID: String?
    
    /// 商品 ID (别名)
    public let taoID: String?
    
    /// 商品标题
    public let title: String?
    
    /// 商品图片
    public let pic: String?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case numIID = "num_iid"
        case taoID = "tao_id"
        case title
        case pic
    }
}

// MARK: - SearchGoodsResponse

/// 全网搜索商品响应
///
/// search_goods 接口的响应
///
/// ## 使用示例
/// ```swift
/// let response = try await client.taobao.searchGoods(request)
/// if response.isSuccess, let items = response.content {
///     for item in items {
///         print("\(item.title ?? ""): ¥\(item.quanhouJiage ?? "")")
///     }
/// }
/// ```
public struct SearchGoodsResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 商品列表
    public let content: [SearchGoodsItem]?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case content
    }
}

/// 全网搜索商品项
public struct SearchGoodsItem: Codable {
    /// 折淘客编号
    public let code: String?
    
    /// 分类 ID
    public let typeOneID: String?
    
    /// 商品 ID
    public let taoID: String?
    
    /// 商品短标题
    public let title: String?
    
    /// 商品简介
    public let jianjie: String?
    
    /// 商品主图
    public let pictURL: String?
    
    /// 是否天猫: 0-淘宝, 1-天猫
    public let userType: String?
    
    /// 卖家 ID
    public let sellerID: String?
    
    /// 商品描述分
    public let shopDSR: String?
    
    /// 年销量
    public let volume: String?
    
    /// 折扣价
    public let size: String?
    
    /// 券后价
    public let quanhouJiage: String?
    
    /// 数据更新时间
    public let dateTimeYongjin: String?
    
    /// 佣金比率
    public let tkrate3: String?
    
    /// 佣金类型
    public let yongjinType: String?
    
    /// 优惠券 ID
    public let couponID: String?
    
    /// 优惠券开始时间
    public let couponStartTime: String?
    
    /// 优惠券结束时间
    public let couponEndTime: String?
    
    /// 优惠券金额
    public let couponInfoMoney: String?
    
    /// 优惠券总数量
    public let couponTotalCount: String?
    
    /// 优惠券剩余数量
    public let couponRemainCount: String?
    
    /// 优惠券信息
    public let couponInfo: String?
    
    /// 是否聚划算
    public let juhuasuan: String?
    
    /// 是否淘抢购
    public let taoqianggou: String?
    
    /// 是否海淘
    public let haitao: String?
    
    /// 是否极有家
    public let jiyoujia: String?
    
    /// 是否金牌卖家
    public let jinpaimaijia: String?
    
    /// 是否精选品牌
    public let pinpai: String?
    
    /// 品牌名称
    public let pinpaiName: String?
    
    /// 是否有运费险
    public let yunfeixian: String?
    
    /// 卖家昵称
    public let nick: String?
    
    /// 商品小图列表 (用 | 分隔)
    public let smallImages: String?
    
    /// 商品白底图
    public let whiteImage: String?
    
    /// 商品长标题
    public let taoTitle: String?
    
    /// 宝贝所在地
    public let provcity: String?
    
    /// 店铺名称
    public let shopTitle: String?
    
    /// 视频地址
    public let zhiboURL: String?
    
    /// 实时总销量
    public let sellCount: String?
    
    /// 评论数量
    public let commentCount: String?
    
    /// 收藏数量
    public let favcount: String?
    
    /// 宝贝描述分
    public let score1: String?
    
    /// 卖家服务分
    public let score2: String?
    
    /// 物流服务分
    public let score3: String?
    
    /// 店铺等级 (1-20)
    public let creditLevel: String?
    
    /// 店铺 logo
    public let shopIcon: String?
    
    /// 商品 URL
    public let itemURL: String?
    
    /// 叶子类目 ID
    public let categoryID: String?
    
    /// 叶子类目名称
    public let categoryName: String?
    
    /// 一级类目 ID
    public let levelOneCategoryID: String?
    
    /// 一级类目名称
    public let levelOneCategoryName: String?
    
    /// 返佣金额
    public let tkfee3: String?
    
    /// 店铺活动
    public let biaoqian: String?
    
    /// 朋友圈文案
    public let tag: String?
    
    /// 数据添加时间
    public let dateTime: String?
    
    private enum CodingKeys: String, CodingKey {
        case code
        case typeOneID = "type_one_id"
        case taoID = "tao_id"
        case title
        case jianjie
        case pictURL = "pict_url"
        case userType = "user_type"
        case sellerID = "seller_id"
        case shopDSR = "shop_dsr"
        case volume
        case size
        case quanhouJiage = "quanhou_jiage"
        case dateTimeYongjin = "date_time_yongjin"
        case tkrate3
        case yongjinType = "yongjin_type"
        case couponID = "coupon_id"
        case couponStartTime = "coupon_start_time"
        case couponEndTime = "coupon_end_time"
        case couponInfoMoney = "coupon_info_money"
        case couponTotalCount = "coupon_total_count"
        case couponRemainCount = "coupon_remain_count"
        case couponInfo = "coupon_info"
        case juhuasuan
        case taoqianggou
        case haitao
        case jiyoujia
        case jinpaimaijia
        case pinpai
        case pinpaiName = "pinpai_name"
        case yunfeixian
        case nick
        case smallImages = "small_images"
        case whiteImage = "white_image"
        case taoTitle = "tao_title"
        case provcity
        case shopTitle = "shop_title"
        case zhiboURL = "zhibo_url"
        case sellCount
        case commentCount
        case favcount
        case score1
        case score2
        case score3
        case creditLevel
        case shopIcon
        case itemURL = "item_url"
        case categoryID = "category_id"
        case categoryName = "category_name"
        case levelOneCategoryID = "level_one_category_id"
        case levelOneCategoryName = "level_one_category_name"
        case tkfee3
        case biaoqian
        case tag
        case dateTime = "date_time"
    }
}

// MARK: - GoodsDetail

/// 商品详情 (signurl=5 返回)
///
/// 包含商品的完整详细信息
public struct GoodsDetail: Codable {
    /// 折淘客编号
    public let code: String?
    
    /// 分类 ID
    public let typeOneID: String?
    
    /// 商品 ID
    public let taoID: String?
    
    /// 商品短标题
    public let title: String?
    
    /// 商品简介
    public let jianjie: String?
    
    /// 商品主图
    public let pictURL: String?
    
    /// 是否天猫: 0-淘宝, 1-天猫
    public let userType: String?
    
    /// 卖家 ID
    public let sellerID: String?
    
    /// 商品描述分
    public let shopDSR: String?
    
    /// 年销量
    public let volume: String?
    
    /// 折扣价
    public let size: String?
    
    /// 券后价
    public let quanhouJiage: String?
    
    /// 佣金比率
    public let tkrate3: String?
    
    /// 佣金类型
    public let yongjinType: String?
    
    /// 优惠券 ID
    public let couponID: String?
    
    /// 优惠券开始时间
    public let couponStartTime: String?
    
    /// 优惠券结束时间
    public let couponEndTime: String?
    
    /// 优惠券金额
    public let couponInfoMoney: String?
    
    /// 优惠券总数量
    public let couponTotalCount: String?
    
    /// 优惠券剩余数量
    public let couponRemainCount: String?
    
    /// 优惠券信息
    public let couponInfo: String?
    
    /// 是否聚划算
    public let juhuasuan: String?
    
    /// 是否淘抢购
    public let taoqianggou: String?
    
    /// 是否海淘
    public let haitao: String?
    
    /// 是否极有家
    public let jiyoujia: String?
    
    /// 是否金牌卖家
    public let jinpaimaijia: String?
    
    /// 是否精选品牌
    public let pinpai: String?
    
    /// 品牌名称
    public let pinpaiName: String?
    
    /// 是否有运费险
    public let yunfeixian: String?
    
    /// 卖家昵称
    public let nick: String?
    
    /// 商品小图列表 (用 | 分隔)
    public let smallImages: String?
    
    /// 商品白底图
    public let whiteImage: String?
    
    /// 商品长标题
    public let taoTitle: String?
    
    /// 宝贝所在地
    public let provcity: String?
    
    /// 店铺名称
    public let shopTitle: String?
    
    /// 视频地址
    public let zhiboURL: String?
    
    /// 实时总销量
    public let sellCount: String?
    
    /// 评论数量
    public let commentCount: String?
    
    /// 收藏数量
    public let favcount: String?
    
    /// 宝贝描述分
    public let score1: String?
    
    /// 卖家服务分
    public let score2: String?
    
    /// 物流服务分
    public let score3: String?
    
    /// 店铺等级 (1-20)
    public let creditLevel: String?
    
    /// 店铺 logo
    public let shopIcon: String?
    
    /// 商品 URL
    public let taobaoURL: String?
    
    /// 叶子类目 ID
    public let categoryID: String?
    
    /// 叶子类目名称
    public let categoryName: String?
    
    /// 一级类目 ID
    public let levelOneCategoryID: String?
    
    /// 一级类目名称
    public let levelOneCategoryName: String?
    
    /// 返佣金额
    public let tkfee3: String?
    
    /// 二合一推广链接
    public let couponClickURL: String?
    
    /// 推广长链接
    public let itemURL: String?
    
    /// 淘宝短链接
    public let shortURL: String?
    
    /// 淘宝短链接2 (可拉起手淘)
    public let shortURL2: String?
    
    /// 淘口令
    public let tkl: String?
    
    private enum CodingKeys: String, CodingKey {
        case code
        case typeOneID = "type_one_id"
        case taoID = "tao_id"
        case title
        case jianjie
        case pictURL = "pict_url"
        case userType = "user_type"
        case sellerID = "seller_id"
        case shopDSR = "shop_dsr"
        case volume
        case size
        case quanhouJiage = "quanhou_jiage"
        case tkrate3
        case yongjinType = "yongjin_type"
        case couponID = "coupon_id"
        case couponStartTime = "coupon_start_time"
        case couponEndTime = "coupon_end_time"
        case couponInfoMoney = "coupon_info_money"
        case couponTotalCount = "coupon_total_count"
        case couponRemainCount = "coupon_remain_count"
        case couponInfo = "coupon_info"
        case juhuasuan
        case taoqianggou
        case haitao
        case jiyoujia
        case jinpaimaijia
        case pinpai
        case pinpaiName = "pinpai_name"
        case yunfeixian
        case nick
        case smallImages = "small_images"
        case whiteImage = "white_image"
        case taoTitle = "tao_title"
        case provcity
        case shopTitle = "shop_title"
        case zhiboURL = "zhibo_url"
        case sellCount
        case commentCount
        case favcount
        case score1
        case score2
        case score3
        case creditLevel
        case shopIcon
        case taobaoURL = "taobao_url"
        case categoryID = "category_id"
        case categoryName = "category_name"
        case levelOneCategoryID = "level_one_category_id"
        case levelOneCategoryName = "level_one_category_name"
        case tkfee3
        case couponClickURL = "coupon_click_url"
        case itemURL = "item_url"
        case shortURL = "shorturl"
        case shortURL2 = "shorturl2"
        case tkl
    }
}
