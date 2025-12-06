import Foundation

// MARK: - JDConvertResponse

/// 京东转链响应
///
/// convert 接口的响应
///
/// ## 使用示例
/// ```swift
/// let response = try await client.jd.convert(request)
/// if response.isSuccess {
///     print("推广链接: \(response.clickURL ?? "")")
///     print("短链接: \(response.shortURL ?? "")")
/// }
/// ```
public struct JDConvertResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 推广链接
    public let clickURL: String?
    
    /// 短链接
    public let shortURL: String?
    
    /// 京东 SKU ID
    public let skuID: String?
    
    /// 商品名称
    public let skuName: String?
    
    /// 商品图片
    public let imageURL: String?
    
    /// 商品价格
    public let price: String?
    
    /// 佣金比例
    public let commissionRate: String?
    
    /// 佣金金额
    public let commission: String?
    
    /// 优惠券信息
    public let couponInfo: String?
    
    /// 优惠券链接
    public let couponURL: String?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case clickURL = "click_url"
        case shortURL = "short_url"
        case skuID = "sku_id"
        case skuName = "sku_name"
        case imageURL = "image_url"
        case price
        case commissionRate = "commission_rate"
        case commission
        case couponInfo = "coupon_info"
        case couponURL = "coupon_url"
    }
}

// MARK: - JingfenGoodsResponse

/// 京粉精选商品响应
///
/// jingfen_goods 接口的响应
///
/// ## 使用示例
/// ```swift
/// let response = try await client.jd.jingfenGoods(request)
/// if response.isSuccess, let items = response.data {
///     for item in items {
///         print("\(item.skuName ?? ""): ¥\(item.price ?? "")")
///     }
/// }
/// ```
public struct JingfenGoodsResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 商品列表
    public let data: [JingfenGoodsItem]?
    
    /// 总记录数
    public let totalCount: Int?
    
    /// 当前页码
    public let pageIndex: Int?
    
    /// 每页数量
    public let pageSize: Int?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case data
        case totalCount = "total_count"
        case pageIndex = "page_index"
        case pageSize = "page_size"
    }
}

/// 京粉精选商品项
public struct JingfenGoodsItem: Codable {
    /// 京东 SKU ID
    public let skuID: String?
    
    /// 商品名称
    public let skuName: String?
    
    /// 商品图片
    public let imageURL: String?
    
    /// 商品价格
    public let price: String?
    
    /// 佣金比例
    public let commissionRate: String?
    
    /// 佣金金额
    public let commission: String?
    
    /// 优惠券信息
    public let couponInfo: String?
    
    /// 优惠券金额
    public let couponDiscount: String?
    
    /// 券后价
    public let priceAfterCoupon: String?
    
    /// 30 天销量
    public let inOrderCount30Days: Int?
    
    /// 评论数
    public let comments: Int?
    
    /// 好评率
    public let goodCommentsShare: String?
    
    /// 是否自营: 1-是, 0-否
    public let isSelfOperated: Int?
    
    /// 是否包邮: 1-是, 0-否
    public let isFreeShipping: Int?
    
    /// 商品详情页 URL
    public let materialURL: String?
    
    /// 一级类目 ID
    public let categoryID1: String?
    
    /// 一级类目名称
    public let categoryName1: String?
    
    /// 二级类目 ID
    public let categoryID2: String?
    
    /// 二级类目名称
    public let categoryName2: String?
    
    /// 三级类目 ID
    public let categoryID3: String?
    
    /// 三级类目名称
    public let categoryName3: String?
    
    /// 店铺名称
    public let shopName: String?
    
    /// 店铺 ID
    public let shopID: String?
    
    /// 品牌代码
    public let brandCode: String?
    
    /// 品牌名称
    public let brandName: String?
    
    private enum CodingKeys: String, CodingKey {
        case skuID = "sku_id"
        case skuName = "sku_name"
        case imageURL = "image_url"
        case price
        case commissionRate = "commission_rate"
        case commission
        case couponInfo = "coupon_info"
        case couponDiscount = "coupon_discount"
        case priceAfterCoupon = "price_after_coupon"
        case inOrderCount30Days = "in_order_count_30_days"
        case comments
        case goodCommentsShare = "good_comments_share"
        case isSelfOperated = "is_self_operated"
        case isFreeShipping = "is_free_shipping"
        case materialURL = "material_url"
        case categoryID1 = "category_id_1"
        case categoryName1 = "category_name_1"
        case categoryID2 = "category_id_2"
        case categoryName2 = "category_name_2"
        case categoryID3 = "category_id_3"
        case categoryName3 = "category_name_3"
        case shopName = "shop_name"
        case shopID = "shop_id"
        case brandCode = "brand_code"
        case brandName = "brand_name"
    }
}

// MARK: - JDGoodsDetailResponse

/// 京东商品详情响应
///
/// goods_detail 接口的响应
///
/// ## 使用示例
/// ```swift
/// let response = try await client.jd.goodsDetail(request)
/// if response.isSuccess, let items = response.data {
///     for item in items {
///         print("商品: \(item.skuName ?? "")")
///         print("价格: ¥\(item.price ?? "")")
///     }
/// }
/// ```
public struct JDGoodsDetailResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 商品详情列表
    public let data: [JDGoodsDetail]?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case data
    }
}

/// 京东商品详情
public struct JDGoodsDetail: Codable {
    /// 京东 SKU ID
    public let skuID: String?
    
    /// 商品名称
    public let skuName: String?
    
    /// 商品图片 URL
    public let imageURL: String?
    
    /// 商品图片列表 (多个图片用逗号分隔)
    public let imageList: String?
    
    /// 商品价格
    public let price: String?
    
    /// 佣金比例
    public let commissionRate: String?
    
    /// 佣金金额
    public let commission: String?
    
    /// 优惠券信息
    public let couponInfo: String?
    
    /// 优惠券金额
    public let couponDiscount: String?
    
    /// 券后价
    public let priceAfterCoupon: String?
    
    /// 30 天销量
    public let inOrderCount30Days: Int?
    
    /// 评论数
    public let comments: Int?
    
    /// 好评数
    public let goodComments: Int?
    
    /// 好评率
    public let goodCommentsShare: String?
    
    /// 是否自营: 1-是, 0-否
    public let isSelfOperated: Int?
    
    /// 是否包邮: 1-是, 0-否
    public let isFreeShipping: Int?
    
    /// 商品详情页 URL
    public let materialURL: String?
    
    /// 一级类目 ID
    public let categoryID1: String?
    
    /// 一级类目名称
    public let categoryName1: String?
    
    /// 二级类目 ID
    public let categoryID2: String?
    
    /// 二级类目名称
    public let categoryName2: String?
    
    /// 三级类目 ID
    public let categoryID3: String?
    
    /// 三级类目名称
    public let categoryName3: String?
    
    /// 店铺名称
    public let shopName: String?
    
    /// 店铺 ID
    public let shopID: String?
    
    /// 品牌代码
    public let brandCode: String?
    
    /// 品牌名称
    public let brandName: String?
    
    /// 商品介绍 (HTML)
    public let introduction: String?
    
    /// 商品卖点
    public let sellingPoints: String?
    
    /// 商品详情图片列表
    public let detailImages: String?
    
    /// 视频信息
    public let videoInfo: String?
    
    /// 商品标签
    public let skuLabels: String?
    
    /// 促销标签
    public let promotionLabels: String?
    
    private enum CodingKeys: String, CodingKey {
        case skuID = "sku_id"
        case skuName = "sku_name"
        case imageURL = "image_url"
        case imageList = "image_list"
        case price
        case commissionRate = "commission_rate"
        case commission
        case couponInfo = "coupon_info"
        case couponDiscount = "coupon_discount"
        case priceAfterCoupon = "price_after_coupon"
        case inOrderCount30Days = "in_order_count_30_days"
        case comments
        case goodComments = "good_comments"
        case goodCommentsShare = "good_comments_share"
        case isSelfOperated = "is_self_operated"
        case isFreeShipping = "is_free_shipping"
        case materialURL = "material_url"
        case categoryID1 = "category_id_1"
        case categoryName1 = "category_name_1"
        case categoryID2 = "category_id_2"
        case categoryName2 = "category_name_2"
        case categoryID3 = "category_id_3"
        case categoryName3 = "category_name_3"
        case shopName = "shop_name"
        case shopID = "shop_id"
        case brandCode = "brand_code"
        case brandName = "brand_name"
        case introduction
        case sellingPoints = "selling_points"
        case detailImages = "detail_images"
        case videoInfo = "video_info"
        case skuLabels = "sku_labels"
        case promotionLabels = "promotion_labels"
    }
}

// MARK: - JDHotGoodsResponse

/// 京东朋友圈火爆商品响应
///
/// hot_goods 接口的响应
///
/// ## 使用示例
/// ```swift
/// let response = try await client.jd.hotGoods(request)
/// if response.isSuccess, let items = response.data {
///     for item in items {
///         print("热销商品: \(item.skuName ?? "")")
///     }
/// }
/// ```
public struct JDHotGoodsResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 商品列表
    public let data: [JDHotGoodsItem]?
    
    /// 总记录数
    public let totalCount: Int?
    
    /// 当前页码
    public let pageIndex: Int?
    
    /// 每页数量
    public let pageSize: Int?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case data
        case totalCount = "total_count"
        case pageIndex = "page_index"
        case pageSize = "page_size"
    }
}

/// 京东朋友圈火爆商品项
public struct JDHotGoodsItem: Codable {
    /// 京东 SKU ID
    public let skuID: String?
    
    /// 商品名称
    public let skuName: String?
    
    /// 商品图片
    public let imageURL: String?
    
    /// 商品价格
    public let price: String?
    
    /// 佣金比例
    public let commissionRate: String?
    
    /// 佣金金额
    public let commission: String?
    
    /// 优惠券信息
    public let couponInfo: String?
    
    /// 优惠券金额
    public let couponDiscount: String?
    
    /// 券后价
    public let priceAfterCoupon: String?
    
    /// 30 天销量
    public let inOrderCount30Days: Int?
    
    /// 评论数
    public let comments: Int?
    
    /// 好评率
    public let goodCommentsShare: String?
    
    /// 是否自营: 1-是, 0-否
    public let isSelfOperated: Int?
    
    /// 是否包邮: 1-是, 0-否
    public let isFreeShipping: Int?
    
    /// 商品详情页 URL
    public let materialURL: String?
    
    /// 一级类目名称
    public let categoryName1: String?
    
    /// 二级类目名称
    public let categoryName2: String?
    
    /// 店铺名称
    public let shopName: String?
    
    /// 品牌名称
    public let brandName: String?
    
    private enum CodingKeys: String, CodingKey {
        case skuID = "sku_id"
        case skuName = "sku_name"
        case imageURL = "image_url"
        case price
        case commissionRate = "commission_rate"
        case commission
        case couponInfo = "coupon_info"
        case couponDiscount = "coupon_discount"
        case priceAfterCoupon = "price_after_coupon"
        case inOrderCount30Days = "in_order_count_30_days"
        case comments
        case goodCommentsShare = "good_comments_share"
        case isSelfOperated = "is_self_operated"
        case isFreeShipping = "is_free_shipping"
        case materialURL = "material_url"
        case categoryName1 = "category_name_1"
        case categoryName2 = "category_name_2"
        case shopName = "shop_name"
        case brandName = "brand_name"
    }
}

// MARK: - JDOrderResponse

/// 京东订单查询响应
///
/// query_orders 接口的响应
///
/// ## 使用示例
/// ```swift
/// let response = try await client.jd.queryOrders(request)
/// if response.isSuccess, let data = response.data {
///     print("是否有更多: \(data.hasMore ?? false)")
///     if let orders = data.orders {
///         for order in orders {
///             print("订单号: \(order.orderID ?? "")")
///         }
///     }
/// }
/// ```
public struct JDOrderResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 订单数据
    public let data: JDOrderData?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case data
    }
}

/// 京东订单数据
public struct JDOrderData: Codable {
    /// 是否有更多数据
    public let hasMore: Bool?
    
    /// 订单列表
    public let orders: [JDOrder]?
    
    private enum CodingKeys: String, CodingKey {
        case hasMore = "has_more"
        case orders
    }
}

/// 京东订单信息
public struct JDOrder: Codable {
    /// 订单 ID
    public let orderID: String?
    
    /// 父订单 ID
    public let parentID: String?
    
    /// 京东 SKU ID
    public let skuID: String?
    
    /// 商品名称
    public let skuName: String?
    
    /// 商品图片
    public let imageURL: String?
    
    /// 商品数量
    public let skuNum: Int?
    
    /// 商品单价
    public let price: String?
    
    /// 实际支付金额
    public let actualCosPrice: String?
    
    /// 实际佣金金额
    public let actualFee: String?
    
    /// 预估佣金金额
    public let estimateFee: String?
    
    /// 佣金比例
    public let commissionRate: String?
    
    /// 订单状态
    /// -1-无效, 2-已完成, 3-已付款, 15-待付款, 16-已关闭
    public let validCode: Int?
    
    /// 下单时间
    public let orderTime: String?
    
    /// 完成时间
    public let finishTime: String?
    
    /// 更新时间
    public let modifyTime: String?
    
    /// 推广位 ID
    public let positionID: String?
    
    /// 联盟子推客身份标识
    public let pid: String?
    
    /// 子渠道标识
    public let subUnionID: String?
    
    /// 一级类目 ID
    public let categoryID1: String?
    
    /// 一级类目名称
    public let categoryName1: String?
    
    /// 二级类目 ID
    public let categoryID2: String?
    
    /// 二级类目名称
    public let categoryName2: String?
    
    /// 三级类目 ID
    public let categoryID3: String?
    
    /// 三级类目名称
    public let categoryName3: String?
    
    /// 店铺名称
    public let shopName: String?
    
    /// 店铺 ID
    public let shopID: String?
    
    /// 联盟标签数据
    public let unionTag: String?
    
    /// 推客的联盟 ID
    public let unionID: String?
    
    /// 订单维度预估结算时间
    public let payMonth: String?
    
    /// 商品维度预估结算时间
    public let estimateCosPrice: String?
    
    /// 最终购买的商品金额
    public let finalRate: String?
    
    /// 订单类型: 1-自营, 2-POP
    public let orderType: Int?
    
    private enum CodingKeys: String, CodingKey {
        case orderID = "order_id"
        case parentID = "parent_id"
        case skuID = "sku_id"
        case skuName = "sku_name"
        case imageURL = "image_url"
        case skuNum = "sku_num"
        case price
        case actualCosPrice = "actual_cos_price"
        case actualFee = "actual_fee"
        case estimateFee = "estimate_fee"
        case commissionRate = "commission_rate"
        case validCode = "valid_code"
        case orderTime = "order_time"
        case finishTime = "finish_time"
        case modifyTime = "modify_time"
        case positionID = "position_id"
        case pid
        case subUnionID = "sub_union_id"
        case categoryID1 = "category_id_1"
        case categoryName1 = "category_name_1"
        case categoryID2 = "category_id_2"
        case categoryName2 = "category_name_2"
        case categoryID3 = "category_id_3"
        case categoryName3 = "category_name_3"
        case shopName = "shop_name"
        case shopID = "shop_id"
        case unionTag = "union_tag"
        case unionID = "union_id"
        case payMonth = "pay_month"
        case estimateCosPrice = "estimate_cos_price"
        case finalRate = "final_rate"
        case orderType = "order_type"
    }
}
