import Foundation

/// DTK 客户端
///
/// DTK SDK 的核心客户端类，提供对所有平台 API 的访问。
/// 使用 `DTKClientBuilder` 创建客户端实例。
///
/// ## 使用示例
/// ```swift
/// let client = try DTKClientBuilder(appKey: "your-app-key")
///     .timeout(30)
///     .retryPolicy(.default)
///     .build()
///
/// // 访问淘宝 API
/// let response = try await client.taobao.convertByItemID(request)
/// ```
public final class DTKClient {
    // MARK: - Properties
    
    /// 应用密钥
    public let appKey: String
    
    /// API 基础 URL
    public let baseURL: URL
    
    /// 请求超时时间（秒）
    public let timeout: TimeInterval
    
    /// 重试策略
    public let retryPolicy: RetryPolicy
    
    /// HTTP 客户端
    internal let httpClient: HTTPClient
    
    // MARK: - Platform API Accessors
    
    /// 淘宝平台 API 访问器（懒加载）
    ///
    /// 提供淘宝平台的所有 API 方法，包括商品转链、订单查询等
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = ConvertByItemIDRequest(sid: "sid", pid: "pid", numIID: "123456")
    /// let response = try await client.taobao.convertByItemID(request)
    /// ```
    public lazy var taobao: TaobaoAPI = {
        return TaobaoAPI(client: self)
    }()
    
    /// 京东平台 API 访问器（懒加载）
    ///
    /// 提供京东平台的所有 API 方法，包括商品转链、精选商品查询等
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = JDConvertRequest(materialId: "https://item.jd.com/123456.html")
    /// let response = try await client.jd.convert(request)
    /// ```
    public lazy var jd: JDAPI = {
        return JDAPI(client: self)
    }()
    
    /// 拼多多平台 API 访问器（懒加载）
    ///
    /// 提供拼多多平台的所有 API 方法，包括商品转链、详情查询等
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = PinduoduoConvertRequest(goodsSign: "abc123")
    /// let response = try await client.pinduoduo.convert(request)
    /// ```
    public lazy var pinduoduo: PinduoduoAPI = {
        return PinduoduoAPI(client: self)
    }()
    
    /// 抖音平台 API 访问器（懒加载）
    ///
    /// 提供抖音平台的所有 API 方法，包括商品、直播间、活动转链等
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = DouyinGoodsConvertRequest(goodsId: "123456")
    /// let response = try await client.douyin.convertGoods(request)
    /// ```
    public lazy var douyin: DouyinAPI = {
        return DouyinAPI(client: self)
    }()
    
    /// 唯品会平台 API 访问器（懒加载）
    ///
    /// 提供唯品会平台的所有 API 方法，包括商品转链、授权、订单查询等
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = VipConvertRequest(goodsId: "123456")
    /// let response = try await client.vip.convert(request)
    /// ```
    public lazy var vip: VipAPI = {
        return VipAPI(client: self)
    }()
    
    /// 美团平台 API 访问器（懒加载）
    ///
    /// 提供美团平台的所有 API 方法，包括商品转链、订单查询等
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = MeituanConvertRequest(goodsId: "123456")
    /// let response = try await client.meituan.convert(request)
    /// ```
    public lazy var meituan: MeituanAPI = {
        return MeituanAPI(client: self)
    }()
    
    /// 考拉平台 API 访问器（懒加载）
    ///
    /// 提供考拉平台的所有 API 方法，包括商品转链、精选商品、商品搜索等
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = KaolaConvertRequest(goodsId: "123456")
    /// let response = try await client.kaola.convert(request)
    /// ```
    public lazy var kaola: KaolaAPI = {
        return KaolaAPI(client: self)
    }()
    
    /// 饿了么平台 API 访问器（懒加载）
    ///
    /// 提供饿了么平台的所有 API 方法，包括商品转链、订单查询等
    ///
    /// ## 使用示例
    /// ```swift
    /// let request = ElemeConvertRequest(goodsId: "123456")
    /// let response = try await client.eleme.convert(request)
    /// ```
    public lazy var eleme: ElemeAPI = {
        return ElemeAPI(client: self)
    }()
    
    // MARK: - Initialization
    
    /// 内部初始化器
    ///
    /// 客户端应该通过 `DTKClientBuilder` 创建，而不是直接调用此初始化器
    ///
    /// - Parameter builder: 客户端构建器
    internal init(builder: DTKClientBuilder) {
        self.appKey = builder.appKey
        self.baseURL = builder.baseURL ?? DTKClientBuilder.defaultBaseURL
        self.timeout = builder.timeout ?? DTKClientBuilder.defaultTimeout
        self.retryPolicy = builder.retryPolicy ?? DTKClientBuilder.defaultRetryPolicy
        
        // 创建 HTTP 客户端
        self.httpClient = HTTPClient(
            baseURL: self.baseURL,
            timeout: self.timeout,
            retryPolicy: self.retryPolicy,
            logger: builder.requestLogger
        )
    }
}

// MARK: - CustomStringConvertible

extension DTKClient: CustomStringConvertible {
    /// 客户端的字符串描述
    public var description: String {
        return """
        DTKClient(
            appKey: \(appKey.prefix(8))***,
            baseURL: \(baseURL.absoluteString),
            timeout: \(timeout)s,
            retryPolicy: \(retryPolicy)
        )
        """
    }
}
