import Foundation

// MARK: - KaolaConvertRequest

/// 考拉商品转链请求
///
/// 根据考拉商品 ID 或链接生成推广链接
///
/// ## 使用示例
/// ```swift
/// let request = KaolaConvertRequest(sid: "your-sid", targetUrl: "6919173790682972930")
///     .trackingCode2("12345")
/// ```
public struct KaolaConvertRequest: DTKRequest {
    public typealias Response = KaolaConvertResponse
    
    public let path = "/api/open_kaola_zhuanke_api_zhuanlian.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 考拉账号授权 SID
    public let sid: String
    
    /// 考拉商品 ID 或链接
    /// 商品 ID 例子: 6919173790682972930
    /// 链接例子: http://lu.kaola.com/5DiMFU
    public let targetUrl: String
    
    // MARK: - Optional Parameters
    
    /// 自定义参数 (可选)
    /// 只允许数字，最大长度 11 位
    /// 此字段可以用来区分用户，进行下级返利
    public var trackingCode2: String?
    
    // MARK: - Initialization
    
    /// 创建新的考拉转链请求
    ///
    /// - Parameters:
    ///   - sid: 考拉账号授权 SID
    ///   - targetUrl: 考拉商品 ID 或链接
    public init(sid: String, targetUrl: String) {
        self.sid = sid
        self.targetUrl = targetUrl
    }
    
    // MARK: - Builder Methods
    
    /// 设置自定义参数 (用于用户区分和返利)
    ///
    /// - Parameter trackingCode2: 自定义参数 (只允许数字，最大长度11位)
    /// - Returns: 更新后的请求对象
    public func trackingCode2(_ trackingCode2: String) -> Self {
        var copy = self
        copy.trackingCode2 = trackingCode2
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case sid
        case targetUrl
        case trackingCode2
    }
}

// MARK: - KaolaGoodsListRequest

/// 考拉精选商品列表请求
///
/// 获取考拉精选商品列表，只返回商品 ID 列表
///
/// ## 使用示例
/// ```swift
/// let request = KaolaGoodsListRequest(poolName: "1")
///     .pageNo(1)
///     .pageSize(20)
/// ```
public struct KaolaGoodsListRequest: DTKRequest {
    public typealias Response = KaolaGoodsListResponse
    
    public let path = "/api/open_kaola_zhuanke_api_querySelectedGoods.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 精选商品池名称
    /// 1-每日平价商品 2-高佣必推商品 3-新人专享商品 4-会员专属商品
    /// 5-低价包邮商品 6-考拉自营爆款 7-考拉商家爆款 8-黑卡用户最爱买商品
    /// 9-美妆个护热销品 10-食品保健热销品 11-母婴热销品 12-时尚热销品
    /// 13-家居宠物热销品 14-每日秒杀商品 15-黑卡好价商品 16-高转化好物商品
    /// 17-开卡一单省回商品 18-会员专属促销选品池 19-好券商品
    public let poolName: String
    
    // MARK: - Optional Parameters
    
    /// 页码 (可选)
    public var pageNo: Int?
    
    /// 每页数量 (可选，默认 20，范围 1-200)
    public var pageSize: Int?
    
    // MARK: - Initialization
    
    /// 创建新的考拉精选商品列表请求
    ///
    /// - Parameter poolName: 精选商品池名称 (1-19)
    public init(poolName: String) {
        self.poolName = poolName
    }
    
    // MARK: - Builder Methods
    
    /// 设置页码
    ///
    /// - Parameter pageNo: 页码
    /// - Returns: 更新后的请求对象
    public func pageNo(_ pageNo: Int) -> Self {
        var copy = self
        copy.pageNo = pageNo
        return copy
    }
    
    /// 设置每页数量
    ///
    /// - Parameter pageSize: 每页数量 (范围 1-200)
    /// - Returns: 更新后的请求对象
    public func pageSize(_ pageSize: Int) -> Self {
        var copy = self
        copy.pageSize = min(pageSize, 200)
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case poolName
        case pageNo
        case pageSize
    }
}

// MARK: - KaolaSearchGoodsRequest

/// 考拉商品搜索请求
///
/// 根据关键词搜索考拉商品列表
///
/// ## 使用示例
/// ```swift
/// let request = KaolaSearchGoodsRequest(keyword: "球鞋")
///     .sortType("2")
///     .desc(true)
///     .pageNo(1)
///     .pageSize(20)
/// ```
public struct KaolaSearchGoodsRequest: DTKRequest {
    public typealias Response = KaolaSearchGoodsResponse
    
    public let path = "/api/open_kaola_zhuanke_api_searchGoods.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 搜索关键词
    public let keyword: String
    
    // MARK: - Optional Parameters
    
    /// 排序方式 (可选)
    /// 0-综合排序 1-价格排序 2-销量排序 10-佣金比例排序
    /// 默认 0 综合排序
    public var sortType: String?
    
    /// 是否降序 (可选，只对价格排序方式有效)
    /// true-降序 false-升序，默认降序
    public var desc: String?
    
    /// 页码 (可选)
    public var pageNo: Int?
    
    /// 每页数量 (可选，默认 20，范围 1-50)
    public var pageSize: Int?
    
    // MARK: - Initialization
    
    /// 创建新的考拉商品搜索请求
    ///
    /// - Parameter keyword: 搜索关键词
    public init(keyword: String) {
        self.keyword = keyword
    }
    
    // MARK: - Builder Methods
    
    /// 设置排序方式
    ///
    /// - Parameter sortType: 排序方式 (0-综合排序, 1-价格排序, 2-销量排序, 10-佣金比例排序)
    /// - Returns: 更新后的请求对象
    public func sortType(_ sortType: String) -> Self {
        var copy = self
        copy.sortType = sortType
        return copy
    }
    
    /// 设置是否降序 (只对价格排序有效)
    ///
    /// - Parameter desc: 是否降序
    /// - Returns: 更新后的请求对象
    public func desc(_ desc: Bool) -> Self {
        var copy = self
        copy.desc = desc ? "true" : "false"
        return copy
    }
    
    /// 设置页码
    ///
    /// - Parameter pageNo: 页码
    /// - Returns: 更新后的请求对象
    public func pageNo(_ pageNo: Int) -> Self {
        var copy = self
        copy.pageNo = pageNo
        return copy
    }
    
    /// 设置每页数量
    ///
    /// - Parameter pageSize: 每页数量 (范围 1-50)
    /// - Returns: 更新后的请求对象
    public func pageSize(_ pageSize: Int) -> Self {
        var copy = self
        copy.pageSize = min(pageSize, 50)
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case keyword = "keyWord"
        case sortType = "type"
        case desc
        case pageNo
        case pageSize
    }
}

// MARK: - KaolaOrderQueryRequest

/// 考拉订单查询请求
///
/// 查询考拉推广订单列表
///
/// ## 使用示例
/// ```swift
/// let request = KaolaOrderQueryRequest(queryType: "1", page: 1, pageSize: 50)
///     .timeRange(start: "2023-01-01 00:00:00", end: "2023-01-31 23:59:59")
/// ```
public struct KaolaOrderQueryRequest: DTKRequest {
    public typealias Response = KaolaOrderResponse
    
    public let path = "/api/open_lianmeng_orderList.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 时间类型
    /// 1-按照订单支付时间获取
    /// 2-按照订单更新时间获取
    /// 3-按照订单编号获取
    public let queryType: String
    
    /// 页码
    public let page: Int
    
    /// 每页数量 (单页数最大 50，默认 50)
    public let pageSize: Int
    
    // MARK: - Optional Parameters
    
    /// 开始时间 (可选，格式: yyyy-MM-dd HH:mm:ss)
    public var startTime: String?
    
    /// 结束时间 (可选，格式: yyyy-MM-dd HH:mm:ss)
    public var endTime: String?
    
    /// 订单编号 (可选，当 type=3 时使用)
    public var orderSn: String?
    
    // MARK: - Initialization
    
    /// 创建新的考拉订单查询请求
    ///
    /// - Parameters:
    ///   - queryType: 时间类型 (1-支付时间, 2-更新时间, 3-订单编号)
    ///   - page: 页码
    ///   - pageSize: 每页数量 (最大 50)
    public init(queryType: String, page: Int, pageSize: Int = 50) {
        self.queryType = queryType
        self.page = page
        self.pageSize = min(pageSize, 50)
    }
    
    // MARK: - Builder Methods
    
    /// 设置开始时间
    ///
    /// - Parameter startTime: 开始时间 (格式: yyyy-MM-dd HH:mm:ss)
    /// - Returns: 更新后的请求对象
    public func startTime(_ startTime: String) -> Self {
        var copy = self
        copy.startTime = startTime
        return copy
    }
    
    /// 设置结束时间
    ///
    /// - Parameter endTime: 结束时间 (格式: yyyy-MM-dd HH:mm:ss)
    /// - Returns: 更新后的请求对象
    public func endTime(_ endTime: String) -> Self {
        var copy = self
        copy.endTime = endTime
        return copy
    }
    
    /// 设置时间范围
    ///
    /// - Parameters:
    ///   - start: 开始时间 (格式: yyyy-MM-dd HH:mm:ss)
    ///   - end: 结束时间 (格式: yyyy-MM-dd HH:mm:ss)
    /// - Returns: 更新后的请求对象
    public func timeRange(start: String, end: String) -> Self {
        var copy = self
        copy.startTime = start
        copy.endTime = end
        return copy
    }
    
    /// 设置订单编号 (当 type=3 时使用)
    ///
    /// - Parameter orderSn: 订单编号
    /// - Returns: 更新后的请求对象
    public func orderSn(_ orderSn: String) -> Self {
        var copy = self
        copy.orderSn = orderSn
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case queryType = "type"
        case page
        case pageSize = "page_size"
        case startTime
        case endTime
        case orderSn
    }
}
