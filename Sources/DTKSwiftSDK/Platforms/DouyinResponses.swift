import Foundation

// MARK: - DouyinGoodsConvertResponse

/// 抖音商品转链响应
///
/// 商品转链接口的响应
public struct DouyinGoodsConvertResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 推广链接
    public let promotionURL: String?
    
    /// 商品 ID
    public let productID: String?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case promotionURL = "promotion_url"
        case productID = "product_id"
    }
}

// MARK: - DouyinLiveConvertResponse

/// 抖音直播间转链响应
///
/// 直播间转链接口的响应
public struct DouyinLiveConvertResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 推广链接
    public let promotionURL: String?
    
    /// 直播间 ID
    public let roomID: String?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case promotionURL = "promotion_url"
        case roomID = "room_id"
    }
}

// MARK: - DouyinActivityConvertResponse

/// 抖音活动转链响应
///
/// 活动转链接口的响应
public struct DouyinActivityConvertResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 推广链接
    public let promotionURL: String?
    
    /// 活动 ID
    public let activityID: String?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case promotionURL = "promotion_url"
        case activityID = "activity_id"
    }
}

// MARK: - DouyinSearchGoodsResponse

/// 抖音商品搜索响应
///
/// 商品搜索接口的响应
public struct DouyinSearchGoodsResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 商品列表
    public let list: [DouyinGoodsItem]?
    
    /// 总数量
    public let total: Int?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case list
        case total
    }
}

/// 抖音商品项
public struct DouyinGoodsItem: Codable {
    /// 商品 ID
    public let productID: String?
    
    /// 商品标题
    public let title: String?
    
    /// 商品图片
    public let image: String?
    
    /// 价格 (单位：分)
    public let price: Int?
    
    /// 佣金比例
    public let commissionRate: Int?
    
    private enum CodingKeys: String, CodingKey {
        case productID = "product_id"
        case title
        case image
        case price
        case commissionRate = "commission_rate"
    }
}

// MARK: - DouyinGoodsDetailResponse

/// 抖音商品详情响应
///
/// 商品详情接口的响应
public struct DouyinGoodsDetailResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 商品详情
    public let detail: DouyinGoodsDetail?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case detail
    }
}

/// 抖音商品详情
public struct DouyinGoodsDetail: Codable {
    /// 商品 ID
    public let productID: String?
    
    /// 商品标题
    public let title: String?
    
    /// 商品图片列表
    public let images: [String]?
    
    /// 价格 (单位：分)
    public let price: Int?
    
    /// 佣金比例
    public let commissionRate: Int?
    
    /// 销量
    public let salesVolume: Int?
    
    private enum CodingKeys: String, CodingKey {
        case productID = "product_id"
        case title
        case images
        case price
        case commissionRate = "commission_rate"
        case salesVolume = "sales_volume"
    }
}

// MARK: - DouyinParseCommandResponse

/// 抖音口令解析响应
///
/// 口令解析接口的响应
public struct DouyinParseCommandResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 解析类型: 1-商品, 2-直播间
    public let type: Int?
    
    /// 商品 ID 或直播间 ID
    public let id: String?
    
    /// 标题
    public let title: String?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case type
        case id
        case title
    }
}

// MARK: - DouyinOrderQueryResponse

/// 抖音订单查询响应
///
/// 订单查询接口的响应
public struct DouyinOrderQueryResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 订单列表
    public let list: [DouyinOrder]?
    
    /// 总数量
    public let total: Int?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case list
        case total
    }
}

/// 抖音订单
public struct DouyinOrder: Codable {
    /// 订单 ID
    public let orderID: String?
    
    /// 商品 ID
    public let productID: String?
    
    /// 商品标题
    public let productName: String?
    
    /// 订单金额 (单位：分)
    public let orderAmount: Int?
    
    /// 预估佣金 (单位：分)
    public let estimatedCommission: Int?
    
    /// 订单状态
    public let orderStatus: Int?
    
    /// 创建时间
    public let createTime: String?
    
    /// 更新时间
    public let updateTime: String?
    
    private enum CodingKeys: String, CodingKey {
        case orderID = "order_id"
        case productID = "product_id"
        case productName = "product_name"
        case orderAmount = "order_amount"
        case estimatedCommission = "estimated_commission"
        case orderStatus = "order_status"
        case createTime = "create_time"
        case updateTime = "update_time"
    }
}
