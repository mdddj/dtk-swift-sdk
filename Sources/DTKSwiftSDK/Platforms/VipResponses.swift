import Foundation

// MARK: - VipConvertResponse

/// 唯品会转链响应
///
/// convert 接口的响应
public struct VipConvertResponse: DTKResponse {
    /// 返回码，"0" 表示成功
    public let returnCode: String?
    
    /// 转链结果
    public let result: VipConvertResult?
    
    /// 状态码 (用于 DTKResponse 协议)
    public var status: Int {
        return returnCode == "0" ? 200 : 400
    }
    
    private enum CodingKeys: String, CodingKey {
        case returnCode
        case result
    }
}

/// 唯品会转链结果
public struct VipConvertResult: Decodable {
    /// URL 信息列表
    public let urlInfoList: [VipUrlInfo]?
    
    private enum CodingKeys: String, CodingKey {
        case urlInfoList
    }
}

/// 唯品会 URL 信息
public struct VipUrlInfo: Decodable {
    /// CPS 短链接
    public let url: String?
    
    /// CPS 长链接
    public let longUrl: String?
    
    /// CPS 短链接 (不唤起快应用)
    public let noEvokeUrl: String?
    
    /// CPS 长链接 (不唤起快应用)
    public let noEvokeLongUrl: String?
    
    /// 唯品会快应用链接
    public let vipQuickAppUrl: String?
    
    /// 唯品会小程序链接 (仅在根据商品 ID 获取时返回)
    public let vipWxUrl: String?
    
    /// CPS Deeplink 链接
    public let deeplinkUrl: String?
    
    /// CPS 通用链接
    public let ulUrl: String?
    
    /// 原始链接或商品 ID
    public let source: String?
    
    /// 小程序 CPS 参数 (通用小程序跟单参数)
    public let traFrom: String?
    
    private enum CodingKeys: String, CodingKey {
        case url
        case longUrl
        case noEvokeUrl
        case noEvokeLongUrl
        case vipQuickAppUrl
        case vipWxUrl
        case deeplinkUrl
        case ulUrl
        case source
        case traFrom
    }
}

// MARK: - VipAuthorizeResponse

/// 唯品会账号授权响应
///
/// authorize 接口的响应 (返回授权 URL)
public struct VipAuthorizeResponse: DTKResponse {
    /// 状态码
    public let status: Int
    
    /// 授权 URL
    public let url: String?
    
    /// 错误信息
    public let msg: String?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case url
        case msg
    }
}

// MARK: - VipAuthorizeListResponse

/// 唯品会授权列表响应
///
/// authorizeList 接口的响应
public struct VipAuthorizeListResponse: DTKResponse {
    /// 状态码，200 表示成功
    public let status: Int
    
    /// 授权账号列表
    public let data: [VipAuthorizeInfo]?
    
    private enum CodingKeys: String, CodingKey {
        case status
        case data
    }
}

/// 唯品会授权账号信息
public struct VipAuthorizeInfo: Decodable {
    /// 唯品会账号授权后在折淘客生成的 ID
    public let sid: String?
    
    /// 折淘客账号
    public let account: String?
    
    /// 唯品会账号 (编号形式)
    public let userId: String?
    
    /// 用户昵称 (暂时无用)
    public let userNick: String?
    
    /// 授权时间
    public let authTime: String?
    
    /// 授权过期时间
    public let expireTime: String?
    
    /// access_token
    public let accessToken: String?
    
    private enum CodingKeys: String, CodingKey {
        case sid
        case account
        case userId = "user_id"
        case userNick = "user_nick"
        case authTime = "auth_time"
        case expireTime = "expire_time"
        case accessToken = "access_token"
    }
}

// MARK: - VipOrderResponse

/// 唯品会订单查询响应
///
/// queryOrders 接口的响应
public struct VipOrderResponse: DTKResponse {
    /// 返回码，"0" 表示成功
    public let returnCode: String?
    
    /// 订单结果
    public let result: VipOrderResult?
    
    /// 状态码 (用于 DTKResponse 协议)
    public var status: Int {
        return returnCode == "0" ? 200 : 400
    }
    
    private enum CodingKeys: String, CodingKey {
        case returnCode
        case result
    }
}

/// 唯品会订单结果
public struct VipOrderResult: Decodable {
    /// 订单列表
    public let orderInfoList: [VipOrderInfo]?
    
    /// 总数量
    public let total: Int64?
    
    /// 页码
    public let page: Int?
    
    /// 每页数量
    public let pageSize: Int?
    
    private enum CodingKeys: String, CodingKey {
        case orderInfoList
        case total
        case page
        case pageSize
    }
}

/// 唯品会订单信息
public struct VipOrderInfo: Decodable {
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
    
    /// 订单状态: 0-不合格，1-待定，2-已完结
    public let status: Int?
    
    /// 订单状态描述
    public let statusName: String?
    
    /// 订单时间
    public let orderTime: String?
    
    /// 更新时间
    public let updateTime: String?
    
    /// 渠道标识
    public let chanTag: String?
    
    /// 自定义参数
    public let statParam: String?
    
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
        case chanTag
        case statParam
    }
}

// MARK: - VipGoodsDetailResponse

/// 唯品会商品详情响应 (V2 版本)
///
/// goodsDetail 接口的响应
public struct VipGoodsDetailResponse: DTKResponse {
    /// 返回码，"0" 表示成功
    public let returnCode: String?
    
    /// 商品详情列表
    public let result: [VipGoodsDetail]?
    
    /// 状态码 (用于 DTKResponse 协议)
    public var status: Int {
        return returnCode == "0" ? 200 : 400
    }
    
    private enum CodingKeys: String, CodingKey {
        case returnCode
        case result
    }
}

/// 唯品会商品详情
public struct VipGoodsDetail: Decodable {
    /// 商品 ID
    public let goodsId: String?
    
    /// 商品名称
    public let goodsName: String?
    
    /// 市场价 (元)
    public let marketPrice: String?
    
    /// 唯品价 (元)
    public let vipPrice: String?
    
    /// 折扣 (唯品价/市场价)
    public let discount: String?
    
    /// 佣金比例 (%)
    public let commissionRate: String?
    
    /// 佣金金额 (元)
    public let commission: String?
    
    /// 商品主图
    public let goodsMainPicture: String?
    
    /// 商品缩略图
    public let goodsThumbUrl: String?
    
    /// 商品轮播图 (queryDetail=true 时返回)
    public let goodsCarouselPictures: [String]?
    
    /// 商品详情图 (queryDetail=true 时返回)
    public let goodsDetailPictures: [String]?
    
    /// 商品落地页
    public let destUrl: String?
    
    /// 品牌名称
    public let brandName: String?
    
    /// 品牌 ID
    public let brandId: Int64?
    
    /// 品牌 Logo
    public let brandLogoFull: String?
    
    /// 品牌店铺 SN
    public let brandStoreSn: String?
    
    /// 一级分类 ID
    public let cat1stId: Int64?
    
    /// 一级分类名称
    public let cat1stName: String?
    
    /// 二级分类 ID
    public let cat2ndId: Int64?
    
    /// 二级分类名称
    public let cat2ndName: String?
    
    /// 三级分类 ID
    public let categoryId: Int64?
    
    /// 三级分类名称
    public let categoryName: String?
    
    /// 是否海淘商品: 1-是，0-否
    public let haiTao: Int?
    
    /// 商品类型: 0-自营，1-MP
    public let sourceType: Int?
    
    /// 商品状态: 0-下架，1-上架
    public let status: Int?
    
    /// SPU ID
    public let spuId: String?
    
    /// 商品售卖开始时间 (毫秒时间戳)
    public let sellTimeFrom: Int64?
    
    /// 商品售卖结束时间 (毫秒时间戳)
    public let sellTimeTo: Int64?
    
    /// 推广方案开始时间 (毫秒时间戳)
    public let schemeStartTime: Int64?
    
    /// 推广方案结束时间 (毫秒时间戳)
    public let schemeEndTime: Int64?
    
    /// 店铺信息
    public let storeInfo: VipStoreInfo?
    
    private enum CodingKeys: String, CodingKey {
        case goodsId
        case goodsName
        case marketPrice
        case vipPrice
        case discount
        case commissionRate
        case commission
        case goodsMainPicture
        case goodsThumbUrl
        case goodsCarouselPictures
        case goodsDetailPictures
        case destUrl
        case brandName
        case brandId
        case brandLogoFull
        case brandStoreSn
        case cat1stId
        case cat1stName
        case cat2ndId
        case cat2ndName
        case categoryId
        case categoryName
        case haiTao
        case sourceType
        case status
        case spuId
        case sellTimeFrom
        case sellTimeTo
        case schemeStartTime
        case schemeEndTime
        case storeInfo
    }
}

/// 唯品会店铺信息
public struct VipStoreInfo: Decodable {
    /// 店铺 ID
    public let storeId: String?
    
    /// 店铺名称
    public let storeName: String?
    
    private enum CodingKeys: String, CodingKey {
        case storeId
        case storeName
    }
}

// MARK: - VipSearchGoodsResponse

/// 唯品会商品搜索响应
///
/// searchGoods 接口的响应
public struct VipSearchGoodsResponse: DTKResponse {
    /// 返回码，"0" 表示成功
    public let returnCode: String?
    
    /// 搜索结果
    public let result: VipSearchResult?
    
    /// 状态码 (用于 DTKResponse 协议)
    public var status: Int {
        return returnCode == "0" ? 200 : 400
    }
    
    private enum CodingKeys: String, CodingKey {
        case returnCode
        case result
    }
}

/// 唯品会商品搜索结果
public struct VipSearchResult: Decodable {
    /// 商品总数
    public let total: Int64?
    
    /// 商品列表
    public let goodsInfoList: [VipGoodsInfo]?
    
    /// 页码
    public let page: Int?
    
    /// 每页数量
    public let pageSize: Int?
    
    /// 可用排序字段
    public let sortFields: [VipSortField]?
    
    private enum CodingKeys: String, CodingKey {
        case total
        case goodsInfoList
        case page
        case pageSize
        case sortFields
    }
}

/// 唯品会商品信息 (搜索结果)
public struct VipGoodsInfo: Decodable {
    /// 商品 ID
    public let goodsId: String?
    
    /// 商品名称
    public let goodsName: String?
    
    /// 市场价 (元)
    public let marketPrice: String?
    
    /// 唯品价 (元)
    public let vipPrice: String?
    
    /// 折扣 (唯品价/市场价)
    public let discount: String?
    
    /// 佣金比例 (%)
    public let commissionRate: String?
    
    /// 佣金金额 (元)
    public let commission: String?
    
    /// 商品主图
    public let goodsMainPicture: String?
    
    /// 商品缩略图
    public let goodsThumbUrl: String?
    
    /// 商品落地页
    public let destUrl: String?
    
    /// 品牌名称
    public let brandName: String?
    
    /// 品牌 ID
    public let brandId: Int64?
    
    /// 品牌 Logo
    public let brandLogoFull: String?
    
    /// 品牌店铺 SN
    public let brandStoreSn: String?
    
    /// 一级分类 ID
    public let cat1stId: Int64?
    
    /// 一级分类名称
    public let cat1stName: String?
    
    /// 二级分类 ID
    public let cat2ndId: Int64?
    
    /// 二级分类名称
    public let cat2ndName: String?
    
    /// 三级分类 ID
    public let categoryId: Int64?
    
    /// 三级分类名称
    public let categoryName: String?
    
    /// 是否海淘商品: 1-是，0-否
    public let haiTao: Int?
    
    /// 商品类型: 0-自营，1-MP
    public let sourceType: Int?
    
    /// 商品状态: 0-下架，1-上架
    public let status: Int?
    
    /// SPU ID
    public let spuId: String?
    
    /// 商品售卖开始时间 (毫秒时间戳)
    public let sellTimeFrom: Int64?
    
    /// 商品售卖结束时间 (毫秒时间戳)
    public let sellTimeTo: Int64?
    
    /// 推广方案开始时间 (毫秒时间戳)
    public let schemeStartTime: Int64?
    
    /// 推广方案结束时间 (毫秒时间戳)
    public let schemeEndTime: Int64?
    
    /// 店铺信息
    public let storeInfo: VipStoreInfo?
    
    private enum CodingKeys: String, CodingKey {
        case goodsId
        case goodsName
        case marketPrice
        case vipPrice
        case discount
        case commissionRate
        case commission
        case goodsMainPicture
        case goodsThumbUrl
        case destUrl
        case brandName
        case brandId
        case brandLogoFull
        case brandStoreSn
        case cat1stId
        case cat1stName
        case cat2ndId
        case cat2ndName
        case categoryId
        case categoryName
        case haiTao
        case sourceType
        case status
        case spuId
        case sellTimeFrom
        case sellTimeTo
        case schemeStartTime
        case schemeEndTime
        case storeInfo
    }
}

/// 唯品会排序字段
public struct VipSortField: Decodable {
    /// 字段名称
    public let fieldName: String?
    
    /// 字段描述
    public let fieldDesc: String?
    
    private enum CodingKeys: String, CodingKey {
        case fieldName
        case fieldDesc
    }
}
