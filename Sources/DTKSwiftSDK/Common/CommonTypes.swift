import Foundation

// MARK: - HTTP Method

/// HTTP 请求方法
///
/// 定义 API 请求支持的 HTTP 方法类型
///
/// ## 使用示例
/// ```swift
/// let method: HTTPMethod = .get
/// print(method.rawValue) // "GET"
/// ```
public enum HTTPMethod: String, Codable {
    /// GET 请求方法
    ///
    /// 用于获取资源，参数通过 URL 查询字符串传递
    case get = "GET"
    
    /// POST 请求方法
    ///
    /// 用于提交数据，参数通过请求体传递
    case post = "POST"
}

// MARK: - Taobao Types

/// 淘宝返回结果类型
///
/// 控制淘宝 API 返回的数据格式和详细程度
///
/// ## 使用示例
/// ```swift
/// let request = ConvertByItemIDRequest(sid: "sid", pid: "pid", numIID: "123456")
///     .signURL(.withFullDetail) // 返回完整商品详情
/// ```
public enum TaobaoSignURLType: Int, Codable {
    /// 官方格式（默认）
    ///
    /// 返回基本的转链结果
    case official = 0
    
    /// 官方格式变体 1
    case official1 = 1
    
    /// 官方格式变体 2
    case official2 = 2
    
    /// 包含解析信息
    ///
    /// 整合高佣转链和解析商品编号功能
    case withParse = 3
    
    /// 包含简版详情
    ///
    /// 整合转链和简版商品详情
    case withSimpleDetail = 4
    
    /// 包含完整详情
    ///
    /// 整合转链、完整商品详情和淘口令
    case withFullDetail = 5
}

// MARK: - Sort Direction

/// 排序方向
///
/// 用于列表查询时指定排序顺序
///
/// ## 使用示例
/// ```swift
/// let request = JingfenGoodsRequest(eliteID: .hotSale)
///     .sortName(.price)
///     .sort(.asc) // 价格从低到高
/// ```
public enum SortDirection: String, Codable {
    /// 升序排列
    ///
    /// 从小到大、从低到高
    case asc
    
    /// 降序排列
    ///
    /// 从大到小、从高到低
    case desc
}

// MARK: - JD (JingDong) Types

/// 京东频道 ID
///
/// 京粉精选商品的频道分类
///
/// ## 使用示例
/// ```swift
/// let request = JingfenGoodsRequest(eliteID: .hotSale)
///     .pageIndex(1)
///     .pageSize(20)
/// ```
public enum JDEliteID: Int, Codable {
    /// 好券商品频道
    ///
    /// 优惠券力度大的商品
    case goodCoupon = 1
    
    /// 精选商品频道
    ///
    /// 人工精选的优质商品
    case selected = 2
    
    /// 9.9 元特价频道
    ///
    /// 价格在 9.9 元左右的特价商品
    case nineNine = 10
    
    /// 京东配送频道
    ///
    /// 由京东自营配送的商品
    case jdDelivery = 15
    
    /// 热销商品频道
    ///
    /// 销量高的热门商品
    case hotSale = 22
    
    /// 新品频道
    ///
    /// 最新上架的商品
    case newProducts = 23
    
    /// 品牌闪购频道
    ///
    /// 品牌商品限时特价
    case brandFlashSale = 24
}

/// 京东排序字段
///
/// 用于指定商品列表的排序依据
///
/// ## 使用示例
/// ```swift
/// let request = JingfenGoodsRequest(eliteID: .hotSale)
///     .sortName(.commissionShare) // 按佣金比例排序
///     .sort(.desc) // 从高到低
/// ```
public enum JDSortField: String, Codable {
    /// 按价格排序
    case price
    
    /// 按佣金比例排序
    ///
    /// 佣金占商品价格的百分比
    case commissionShare
    
    /// 按佣金金额排序
    ///
    /// 实际可获得的佣金金额
    case commission
    
    /// 按 30 天销量排序
    ///
    /// 最近 30 天的订单数量
    case inOrderCount30DaysSku
    
    /// 按评论总数排序
    case comments
    
    /// 按好评数排序
    case goodComments
}

/// 京东转链类型
///
/// 控制返回的推广链接格式
///
/// ## 使用示例
/// ```swift
/// let request = JDConvertRequest(materialID: "https://item.jd.com/123456.html", unionID: "1000000001")
///     .chainType(.short) // 返回短链接
/// ```
public enum JDChainType: Int, Codable {
    /// 长链接
    ///
    /// 完整的推广链接 URL
    case long = 1
    
    /// 短链接
    ///
    /// 经过短链服务压缩的链接
    case short = 2
    
    /// 同时返回长链接和短链接
    case both = 3
}

// MARK: - Order Query Types

/// 订单查询类型
///
/// 指定订单查询时使用的时间字段
///
/// ## 使用示例
/// ```swift
/// let request = QueryOrdersRequest(sid: "your_sid", startTime: "2024-01-01 00:00:00")
///     .endTime("2024-01-31 23:59:59")
///     .queryType(.orderTime) // 按下单时间查询
/// ```
public enum OrderQueryType: Int, Codable {
    /// 按订单创建时间查询
    ///
    /// 使用用户下单的时间作为查询条件
    case orderTime = 1
    
    /// 按订单完成时间查询
    ///
    /// 使用订单确认收货的时间作为查询条件
    case finishTime = 2
    
    /// 按订单更新时间查询
    ///
    /// 使用订单最后更新的时间作为查询条件
    case updateTime = 3
}
