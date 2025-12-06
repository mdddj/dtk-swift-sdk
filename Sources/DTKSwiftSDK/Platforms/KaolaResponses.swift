import Foundation

// MARK: - KaolaConvertResponse

/// 考拉转链响应
///
/// convert 接口的响应
public struct KaolaConvertResponse: DTKResponse {
    /// 返回码，200 表示成功
    public let code: Int?
    
    /// 返回消息
    public let msg: String?
    
    /// 转链结果列表
    public let data: [KaolaConvertResult]?
    
    /// 状态码 (用于 DTKResponse 协议)
    public var status: Int {
        return code == 200 ? 200 : 400
    }
    
    private enum CodingKeys: String, CodingKey {
        case code
        case msg
        case data
    }
}

// MARK: - KaolaConvertResult

/// 考拉转链结果
public struct KaolaConvertResult: Decodable {
    /// 原始链接
    public let originalLink: String?
    
    /// 推广长链接
    public let shareLink: String?
    
    /// 推广短链接
    public let shortLink: String?
    
    private enum CodingKeys: String, CodingKey {
        case originalLink
        case shareLink
        case shortLink
    }
}

// MARK: - KaolaGoodsListResponse

/// 考拉精选商品列表响应
///
/// goods_list 接口的响应
public struct KaolaGoodsListResponse: DTKResponse {
    /// 返回码，200 表示成功
    public let code: Int?
    
    /// 返回消息
    public let msg: String?
    
    /// 商品列表数据
    public let data: KaolaGoodsListData?
    
    /// 状态码 (用于 DTKResponse 协议)
    public var status: Int {
        return code == 200 ? 200 : 400
    }
    
    private enum CodingKeys: String, CodingKey {
        case code
        case msg
        case data
    }
}

// MARK: - KaolaGoodsListData

/// 考拉精选商品列表数据
public struct KaolaGoodsListData: Decodable {
    /// 商品 ID 列表
    public let goodsIdList: [Int64]?
    
    /// 页码
    public let pageNo: Int?
    
    /// 每页数量
    public let pageSize: Int?
    
    /// 总记录数
    public let totalRecord: Int64?
    
    private enum CodingKeys: String, CodingKey {
        case goodsIdList
        case pageNo
        case pageSize
        case totalRecord
    }
}

// MARK: - KaolaSearchGoodsResponse

/// 考拉商品搜索响应
///
/// search_goods 接口的响应
public struct KaolaSearchGoodsResponse: DTKResponse {
    /// 返回码，200 表示成功
    public let code: Int?
    
    /// 返回消息
    public let msg: String?
    
    /// 搜索结果数据
    public let data: KaolaSearchGoodsData?
    
    /// 状态码 (用于 DTKResponse 协议)
    public var status: Int {
        return code == 200 ? 200 : 400
    }
    
    private enum CodingKeys: String, CodingKey {
        case code
        case msg
        case data
    }
}

// MARK: - KaolaSearchGoodsData

/// 考拉商品搜索数据
public struct KaolaSearchGoodsData: Decodable {
    /// 商品列表
    public let dataList: [KaolaGoodsInfo]?
    
    /// 页码
    public let pageNo: Int?
    
    /// 每页数量
    public let pageSize: Int?
    
    /// 总数量
    public let total: Int64?
    
    private enum CodingKeys: String, CodingKey {
        case dataList
        case pageNo
        case pageSize
        case total
    }
}

// MARK: - KaolaGoodsInfo

/// 考拉商品信息
public struct KaolaGoodsInfo: Decodable {
    /// 商品 ID
    public let goodsId: Int64?
    
    /// 活动信息
    public let activityInfo: KaolaActivityInfo?
    
    /// 基础信息
    public let baseInfo: KaolaBaseInfo?
    
    /// 分类信息
    public let categoryInfo: [KaolaCategoryInfo]?
    
    /// 佣金信息
    public let commissionInfo: KaolaCommissionInfo?
    
    /// 链接信息
    public let linkInfo: KaolaLinkInfo?
    
    /// 价格信息
    public let priceInfo: KaolaPriceInfo?
    
    /// 促销信息
    public let promotionInfo: [KaolaPromotionInfo]?
    
    private enum CodingKeys: String, CodingKey {
        case goodsId
        case activityInfo
        case baseInfo
        case categoryInfo
        case commissionInfo
        case linkInfo
        case priceInfo
        case promotionInfo
    }
}

// MARK: - KaolaActivityInfo

/// 考拉活动信息
public struct KaolaActivityInfo: Decodable {
    /// 活动标签
    public let activityLabel: String?
    
    /// 是否包邮: 0-否, 1-是
    public let noPostage: Int?
    
    private enum CodingKeys: String, CodingKey {
        case activityLabel = "activityLable"
        case noPostage
    }
}

// MARK: - KaolaBaseInfo

/// 考拉商品基础信息
public struct KaolaBaseInfo: Decodable {
    /// 品牌国家名称
    public let brandCountryName: String?
    
    /// 品牌名称
    public let brandName: String?
    
    /// 详情图列表
    public let detailImgList: [String]?
    
    /// 商品副标题
    public let goodsSubTitle: String?
    
    /// 商品标题
    public let goodsTitle: String?
    
    /// 是否团购商品: 0-否, 1-是
    public let groupBuyGoods: Int?
    
    /// 商品图片列表
    public let imageList: [String]?
    
    /// 进口类型
    public let importType: Int?
    
    /// 是否跨境购: 0-否, 1-是
    public let interPurch: Int?
    
    /// 上架状态: 0-下架, 1-上架
    public let onlineStatus: Int?
    
    /// 是否自营: 0-否, 1-是
    public let isSelf: Int?
    
    /// 是否有库存: 0-否, 1-是
    public let store: Int?
    
    private enum CodingKeys: String, CodingKey {
        case brandCountryName
        case brandName
        case detailImgList
        case goodsSubTitle
        case goodsTitle
        case groupBuyGoods
        case imageList
        case importType
        case interPurch
        case onlineStatus
        case isSelf = "self"
        case store
    }
}

// MARK: - KaolaCategoryInfo

/// 考拉分类信息
public struct KaolaCategoryInfo: Decodable {
    /// 分类 ID
    public let categoryId: Int64?
    
    /// 分类名称
    public let categoryName: String?
    
    /// 分类层级
    public let level: Int?
    
    private enum CodingKeys: String, CodingKey {
        case categoryId
        case categoryName
        case level
    }
}

// MARK: - KaolaCommissionInfo

/// 考拉佣金信息
public struct KaolaCommissionInfo: Decodable {
    /// 佣金比例 (小数形式，如 0.032 表示 3.2%)
    public let commissionRate: Double?
    
    /// 过期类型: 0-有时间限制, 1-无时间限制
    public let expireType: Int?
    
    /// 开始时间
    public let startTime: String?
    
    /// 结束时间
    public let endTime: String?
    
    private enum CodingKeys: String, CodingKey {
        case commissionRate
        case expireType
        case startTime
        case endTime
    }
}

// MARK: - KaolaLinkInfo

/// 考拉链接信息
public struct KaolaLinkInfo: Decodable {
    /// 商品详情页 URL (移动端)
    public let goodsDetailUrl: String?
    
    /// 商品详情页 URL (PC 端)
    public let goodsPCUrl: String?
    
    /// 小程序分享链接
    public let miniShareUrl: String?
    
    /// 推广分享链接
    public let shareUrl: String?
    
    /// 推广短链接
    public let shortShareUrl: String?
    
    private enum CodingKeys: String, CodingKey {
        case goodsDetailUrl
        case goodsPCUrl
        case miniShareUrl
        case shareUrl
        case shortShareUrl
    }
}

// MARK: - KaolaPriceInfo

/// 考拉价格信息
public struct KaolaPriceInfo: Decodable {
    /// 当前价格 (元)
    public let currentPrice: Double?
    
    /// 市场价格 (元)
    public let marketPrice: Double?
    
    /// 会员当前价格 (元)
    public let memberCurrentPrice: Double?
    
    /// 会员价差 (元)
    public let memberPriceSpread: Double?
    
    private enum CodingKeys: String, CodingKey {
        case currentPrice
        case marketPrice
        case memberCurrentPrice
        case memberPriceSpread
    }
}

// MARK: - KaolaPromotionInfo

/// 考拉促销信息
public struct KaolaPromotionInfo: Decodable {
    /// 活动商品销量
    public let activityGoodsSellCount: Int64?
    
    /// 活动商品库存
    public let activityGoodsStore: Int64?
    
    /// 适用用户类型
    public let applyUserType: Int?
    
    /// 结束时间
    public let endTime: String?
    
    /// 商品 ID
    public let goodsId: Int64?
    
    /// 促销价格 (元)
    public let promotionSalePrice: Double?
    
    /// SKU ID
    public let skuId: String?
    
    /// 开始时间
    public let startTime: String?
    
    /// 是否限购
    public let storeLimit: Bool?
    
    private enum CodingKeys: String, CodingKey {
        case activityGoodsSellCount
        case activityGoodsStore
        case applyUserType
        case endTime
        case goodsId
        case promotionSalePrice
        case skuId
        case startTime
        case storeLimit
    }
}

// MARK: - KaolaOrderResponse

/// 考拉订单查询响应
///
/// query_orders 接口的响应
public struct KaolaOrderResponse: DTKResponse {
    /// 返回码，200 表示成功
    public let code: Int?
    
    /// 返回消息
    public let msg: String?
    
    /// 订单数据
    public let data: KaolaOrderData?
    
    /// 状态码 (用于 DTKResponse 协议)
    public var status: Int {
        return code == 200 ? 200 : 400
    }
    
    private enum CodingKeys: String, CodingKey {
        case code
        case msg
        case data
    }
}

// MARK: - KaolaOrderData

/// 考拉订单数据
public struct KaolaOrderData: Decodable {
    /// 订单列表
    public let orderList: [KaolaOrderInfo]?
    
    /// 页码
    public let page: Int?
    
    /// 每页数量
    public let pageSize: Int?
    
    /// 总数量
    public let total: Int64?
    
    private enum CodingKeys: String, CodingKey {
        case orderList
        case page
        case pageSize = "page_size"
        case total
    }
}

// MARK: - KaolaOrderInfo

/// 考拉订单信息
public struct KaolaOrderInfo: Decodable {
    /// 订单号
    public let orderSn: String?
    
    /// 商品 ID
    public let goodsId: String?
    
    /// 商品名称
    public let goodsName: String?
    
    /// 商品图片
    public let goodsThumb: String?
    
    /// 商品数量
    public let goodsCount: Int?
    
    /// 商品单价 (元)
    public let goodsPrice: String?
    
    /// 订单金额 (元)
    public let orderAmount: String?
    
    /// 佣金金额 (元)
    public let commission: String?
    
    /// 佣金比例 (%)
    public let commissionRate: String?
    
    /// 订单状态
    public let status: Int?
    
    /// 订单状态描述
    public let statusName: String?
    
    /// 订单时间
    public let orderTime: String?
    
    /// 更新时间
    public let updateTime: String?
    
    /// 自定义参数
    public let trackingCode2: String?
    
    private enum CodingKeys: String, CodingKey {
        case orderSn
        case goodsId
        case goodsName
        case goodsThumb
        case goodsCount
        case goodsPrice
        case orderAmount
        case commission
        case commissionRate
        case status
        case statusName
        case orderTime
        case updateTime
        case trackingCode2
    }
}
