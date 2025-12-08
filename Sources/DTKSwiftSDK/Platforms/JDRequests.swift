import Foundation

// MARK: - JDConvertRequest

/// 京东转链请求
///
/// 将商品链接或 SKU ID 转换为推广链接
///
/// ## 使用示例
/// ```swift
/// let request = JDConvertRequest(materialID: "https://item.jd.com/123456.html", unionID: "1000000001")
///     .positionID("12345")
///     .chainType(.short)
/// ```
public struct JDConvertRequest: DTKRequest {
    public typealias Response = JDConvertResponse
    
    public let path = "/api/open_jing_union_open_promotion_byunionid_get.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 推广物料 URL 或 SKU ID
    public let materialID: String
    
    /// 京东联盟 ID，为一串数字
    public let unionID: String
    
    // MARK: - Optional Parameters
    
    /// 自定义推广位 ID (可选，用于返利场景)
    /// 可以自定义数字，自己在本地跟用户做好关联
    public var positionID: String?
    
    /// 联盟子推客身份标识 (可选)
    /// 格式: 联盟id_应用id_推广位id，三段式
    public var pid: String?
    
    /// 优惠券领取链接 (可选)
    public var couponURL: String?
    
    /// 子渠道标识 (可选)
    public var subUnionID: String?
    
    /// 转链类型
    public var chainType: JDChainType?
    
    /// 礼金批次号 (可选)
    public var giftCouponKey: String?
    
    // MARK: - Initialization
    
    /// 创建新的京东转链请求
    ///
    /// - Parameters:
    ///   - materialID: 推广物料 URL 或 SKU ID
    ///   - unionID: 京东联盟 ID
    public init(materialID: String, unionID: String) {
        self.materialID = materialID
        self.unionID = unionID
    }
    
    // MARK: - Builder Methods
    
    /// 设置自定义推广位 ID
    ///
    /// - Parameter positionID: 自定义推广位 ID
    /// - Returns: 更新后的请求对象
    public func positionID(_ positionID: String) -> Self {
        var copy = self
        copy.positionID = positionID
        return copy
    }
    
    /// 设置联盟子推客身份标识
    ///
    /// - Parameter pid: 联盟子推客身份标识
    /// - Returns: 更新后的请求对象
    public func pid(_ pid: String) -> Self {
        var copy = self
        copy.pid = pid
        return copy
    }
    
    /// 设置优惠券领取链接
    ///
    /// - Parameter couponURL: 优惠券领取链接
    /// - Returns: 更新后的请求对象
    public func couponURL(_ couponURL: String) -> Self {
        var copy = self
        copy.couponURL = couponURL
        return copy
    }
    
    /// 设置子渠道标识
    ///
    /// - Parameter subUnionID: 子渠道标识
    /// - Returns: 更新后的请求对象
    public func subUnionID(_ subUnionID: String) -> Self {
        var copy = self
        copy.subUnionID = subUnionID
        return copy
    }
    
    /// 设置转链类型
    ///
    /// - Parameter chainType: 转链类型
    /// - Returns: 更新后的请求对象
    public func chainType(_ chainType: JDChainType) -> Self {
        var copy = self
        copy.chainType = chainType
        return copy
    }
    
    /// 设置礼金批次号
    ///
    /// - Parameter giftCouponKey: 礼金批次号
    /// - Returns: 更新后的请求对象
    public func giftCouponKey(_ giftCouponKey: String) -> Self {
        var copy = self
        copy.giftCouponKey = giftCouponKey
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case materialID = "materialId"
        case unionID = "unionId"
        case positionID = "positionId"
        case pid
        case couponURL = "couponUrl"
        case subUnionID = "subUnionId"
        case chainType
        case giftCouponKey
    }
}

// MARK: - JingfenGoodsRequest

/// 京粉精选商品请求
///
/// 获取京粉精选商品列表
///
/// ## 使用示例
/// ```swift
/// let request = JingfenGoodsRequest(eliteID: .hotSale)
///     .pageIndex(1)
///     .pageSize(20)
///     .sortName(.commissionShare)
///     .sort(.desc)
/// ```
public struct JingfenGoodsRequest: DTKRequest {
    public typealias Response = JingfenGoodsResponse
    
    public let path = "/api/open_jing_union_open_goods_jingfen_query.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 频道 ID
    public let eliteID: JDEliteID
    
    // MARK: - Optional Parameters
    
    /// 页码 (从 1 开始)
    public var pageIndex: Int?
    
    /// 每页数量 (最大 20)
    public var pageSize: Int?
    
    /// 排序字段
    public var sortName: JDSortField?
    
    /// 排序方向
    public var sort: SortDirection?
    
    /// 联盟子推客身份标识 (可选)
    public var pid: String?
    
    /// 支持出参数据筛选 (可选)
    /// 逗号分隔，可用: videoInfo, hotWords, similar, documentInfo, skuLabelInfo, promotionLabelInfo
    public var fields: String?
    
    /// 禁售类型 (可选)
    /// 10-微信京东购物小程序禁售, 11-微信京喜小程序禁售
    public var forbidTypes: String?
    
    // MARK: - Initialization
    
    /// 创建新的京粉精选商品请求
    ///
    /// - Parameter eliteID: 频道 ID
    public init(eliteID: JDEliteID) {
        self.eliteID = eliteID
    }
    
    // MARK: - Builder Methods
    
    /// 设置页码
    ///
    /// - Parameter pageIndex: 页码 (从 1 开始)
    /// - Returns: 更新后的请求对象
    public func pageIndex(_ pageIndex: Int) -> Self {
        var copy = self
        copy.pageIndex = pageIndex
        return copy
    }
    
    /// 设置每页数量
    ///
    /// - Parameter pageSize: 每页数量 (最大 20)
    /// - Returns: 更新后的请求对象
    public func pageSize(_ pageSize: Int) -> Self {
        var copy = self
        copy.pageSize = pageSize
        return copy
    }
    
    /// 设置排序字段
    ///
    /// - Parameter sortName: 排序字段
    /// - Returns: 更新后的请求对象
    public func sortName(_ sortName: JDSortField) -> Self {
        var copy = self
        copy.sortName = sortName
        return copy
    }
    
    /// 设置排序方向
    ///
    /// - Parameter sort: 排序方向
    /// - Returns: 更新后的请求对象
    public func sort(_ sort: SortDirection) -> Self {
        var copy = self
        copy.sort = sort
        return copy
    }
    
    /// 设置联盟子推客身份标识
    ///
    /// - Parameter pid: 联盟子推客身份标识
    /// - Returns: 更新后的请求对象
    public func pid(_ pid: String) -> Self {
        var copy = self
        copy.pid = pid
        return copy
    }
    
    /// 设置出参数据筛选
    ///
    /// - Parameter fields: 出参数据筛选字段 (逗号分隔)
    /// - Returns: 更新后的请求对象
    public func fields(_ fields: String) -> Self {
        var copy = self
        copy.fields = fields
        return copy
    }
    
    /// 设置禁售类型
    ///
    /// - Parameter forbidTypes: 禁售类型 (逗号分隔)
    /// - Returns: 更新后的请求对象
    public func forbidTypes(_ forbidTypes: String) -> Self {
        var copy = self
        copy.forbidTypes = forbidTypes
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case eliteID = "eliteId"
        case pageIndex
        case pageSize
        case sortName
        case sort
        case pid
        case fields
        case forbidTypes
    }
}

// MARK: - JDGoodsDetailRequest

/// 京东商品详情请求
///
/// 获取京东商品详情信息
///
/// ## 使用示例
/// ```swift
/// let request = JDGoodsDetailRequest(skuIDs: "10025768652616,10025768652617")
///     .pid("联盟子推客身份标识")
/// ```
public struct JDGoodsDetailRequest: DTKRequest {
    public typealias Response = JDGoodsDetailResponse
    
    public let path = "/api/open_jd_union_open_goods_bigfield_query.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 商品 SKU ID 列表 (多个用逗号分隔，最多 100 个)
    public let skuIDs: String
    
    // MARK: - Optional Parameters
    
    /// 联盟子推客身份标识 (可选)
    public var pid: String?
    
    /// 支持出参数据筛选 (可选)
    public var fields: String?
    
    // MARK: - Initialization
    
    /// 创建新的京东商品详情请求
    ///
    /// - Parameter skuIDs: 商品 SKU ID (多个用逗号分隔)
    public init(skuIDs: String) {
        self.skuIDs = skuIDs
    }
    
    // MARK: - Builder Methods
    
    /// 设置联盟子推客身份标识
    ///
    /// - Parameter pid: 联盟子推客身份标识
    /// - Returns: 更新后的请求对象
    public func pid(_ pid: String) -> Self {
        var copy = self
        copy.pid = pid
        return copy
    }
    
    /// 设置出参数据筛选
    ///
    /// - Parameter fields: 出参数据筛选字段 (逗号分隔)
    /// - Returns: 更新后的请求对象
    public func fields(_ fields: String) -> Self {
        var copy = self
        copy.fields = fields
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case skuIDs = "skuIds"
        case pid
        case fields
    }
}

// MARK: - JDHotGoodsRequest

/// 京东朋友圈火爆商品请求
///
/// 获取京东朋友圈火爆商品列表
///
/// ## 使用示例
/// ```swift
/// let request = JDHotGoodsRequest()
///     .pageIndex(1)
///     .pageSize(20)
///     .keyword("手机")
///     .goodsType(7)
/// ```
public struct JDHotGoodsRequest: DTKRequest {
    public typealias Response = JDHotGoodsResponse
    
    public let path = "/api/open_jing_goods_list.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Optional Parameters
    
    /// 页码 (从 1 开始)
    public var pageIndex: Int?
    
    /// 每页数量 (最大 20)
    public var pageSize: Int?
    
    /// 商品 ID (可选)
    public var goodsID: String?
    
    /// 关键词 (可选)
    public var keyword: String?
    
    /// 一级类目 (可选)
    /// 0-全部, 1-居家日用, 2-食品, 3-生鲜, 4-图书, 5-美妆个护,
    /// 6-母婴, 7-数码家电, 8-内衣, 9-配饰, 10-女装, 11-男装,
    /// 12-鞋品, 13-家装家纺, 14-文娱车品, 15-箱包, 16-户外运动
    public var goodsType: Int?
    
    /// 佣金比例起始值 (可选)
    /// 空-全部, 20-佣金比例>=20%, 50-佣金比例>=50%
    public var commissionRateStart: Int?
    
    // MARK: - Initialization
    
    /// 创建新的京东朋友圈火爆商品请求
    public init() {}
    
    // MARK: - Builder Methods
    
    /// 设置页码
    ///
    /// - Parameter pageIndex: 页码 (从 1 开始)
    /// - Returns: 更新后的请求对象
    public func pageIndex(_ pageIndex: Int) -> Self {
        var copy = self
        copy.pageIndex = pageIndex
        return copy
    }
    
    /// 设置每页数量
    ///
    /// - Parameter pageSize: 每页数量 (最大 20)
    /// - Returns: 更新后的请求对象
    public func pageSize(_ pageSize: Int) -> Self {
        var copy = self
        copy.pageSize = pageSize
        return copy
    }
    
    /// 设置商品 ID
    ///
    /// - Parameter goodsID: 商品 ID
    /// - Returns: 更新后的请求对象
    public func goodsID(_ goodsID: String) -> Self {
        var copy = self
        copy.goodsID = goodsID
        return copy
    }
    
    /// 设置关键词
    ///
    /// - Parameter keyword: 关键词
    /// - Returns: 更新后的请求对象
    public func keyword(_ keyword: String) -> Self {
        var copy = self
        copy.keyword = keyword
        return copy
    }
    
    /// 设置一级类目
    ///
    /// - Parameter goodsType: 一级类目 (0-16)
    /// - Returns: 更新后的请求对象
    public func goodsType(_ goodsType: Int) -> Self {
        var copy = self
        copy.goodsType = goodsType
        return copy
    }
    
    /// 设置佣金比例起始值
    ///
    /// - Parameter commissionRateStart: 佣金比例起始值
    /// - Returns: 更新后的请求对象
    public func commissionRateStart(_ commissionRateStart: Int) -> Self {
        var copy = self
        copy.commissionRateStart = commissionRateStart
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case pageIndex
        case pageSize
        case goodsID = "goods_id"
        case keyword
        case goodsType = "goods_type"
        case commissionRateStart = "commission_rate_start"
    }
}

// MARK: - JDOrderQueryRequest

/// 京东订单查询请求
///
/// 查询京东联盟订单
///
/// ## 使用示例
/// ```swift
/// let request = JDOrderQueryRequest(startTime: "2024-01-01 00:00:00")
///     .endTime("2024-01-31 23:59:59")
///     .queryType(.orderTime)
///     .pageNo(1)
///     .pageSize(100)
/// ```
public struct JDOrderQueryRequest: DTKRequest {
    public typealias Response = JDOrderResponse
    
    public let path = "/api/open_jing_union_openz_order_row_query.ashx"
    public let method = HTTPMethod.get
    
    // MARK: - Required Parameters
    
    /// 查询开始时间 (格式: yyyy-MM-dd HH:mm:ss)
    public let startTime: String
    
    // MARK: - Optional Parameters
    
    /// 查询结束时间 (格式: yyyy-MM-dd HH:mm:ss)
    public var endTime: String?
    
    /// 查询类型
    public var queryType: OrderQueryType?
    
    /// 页码 (从 1 开始)
    public var pageNo: Int?
    
    /// 每页数量 (最大 500)
    public var pageSize: Int?
    
    /// 子渠道标识 (可选)
    public var childUnionID: String?
    
    // MARK: - Initialization
    
    /// 创建新的京东订单查询请求
    ///
    /// - Parameter startTime: 查询开始时间
    public init(startTime: String) {
        self.startTime = startTime
    }
    
    // MARK: - Builder Methods
    
    /// 设置查询结束时间
    ///
    /// - Parameter endTime: 查询结束时间
    /// - Returns: 更新后的请求对象
    public func endTime(_ endTime: String) -> Self {
        var copy = self
        copy.endTime = endTime
        return copy
    }
    
    /// 设置查询类型
    ///
    /// - Parameter queryType: 查询类型
    /// - Returns: 更新后的请求对象
    public func queryType(_ queryType: OrderQueryType) -> Self {
        var copy = self
        copy.queryType = queryType
        return copy
    }
    
    /// 设置页码
    ///
    /// - Parameter pageNo: 页码 (从 1 开始)
    /// - Returns: 更新后的请求对象
    public func pageNo(_ pageNo: Int) -> Self {
        var copy = self
        copy.pageNo = pageNo
        return copy
    }
    
    /// 设置每页数量
    ///
    /// - Parameter pageSize: 每页数量 (最大 500)
    /// - Returns: 更新后的请求对象
    public func pageSize(_ pageSize: Int) -> Self {
        var copy = self
        copy.pageSize = pageSize
        return copy
    }
    
    /// 设置子渠道标识
    ///
    /// - Parameter childUnionID: 子渠道标识
    /// - Returns: 更新后的请求对象
    public func childUnionID(_ childUnionID: String) -> Self {
        var copy = self
        copy.childUnionID = childUnionID
        return copy
    }
    
    // MARK: - Codable
    
    private enum CodingKeys: String, CodingKey {
        case startTime
        case endTime
        case queryType = "type"
        case pageNo
        case pageSize
        case childUnionID = "childUnionId"
    }
}
