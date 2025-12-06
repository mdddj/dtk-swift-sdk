# DTK Swift SDK 设计文档

## 概述

DTK Swift SDK 是一个现代化的、类型安全的电商 API 客户端库，专为 Apple 平台（iOS、macOS、watchOS、tvOS）设计。SDK 采用 Swift 5.5+ 的 async/await 特性，提供优雅的异步 API 调用体验。

### 设计目标

1. **类型安全**: 利用 Swift 强大的类型系统，在编译时捕获错误
2. **易用性**: 提供直观的 API 设计和 Builder 模式，降低学习成本
3. **现代化**: 使用 async/await、Result 类型等现代 Swift 特性
4. **可靠性**: 内置重试机制、错误处理和超时控制
5. **性能**: 高效的网络请求和 JSON 解析
6. **可维护性**: 清晰的模块划分和代码组织

## 架构

### 整体架构

```
┌─────────────────────────────────────────────────────────┐
│                    DTK Swift SDK                         │
├─────────────────────────────────────────────────────────┤
│                                                           │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐  │
│  │   DTKClient  │  │ Platform APIs│  │  Error Types │  │
│  │   (Core)     │  │  (8 Modules) │  │              │  │
│  └──────────────┘  └──────────────┘  └──────────────┘  │
│         │                  │                  │          │
│         └──────────────────┴──────────────────┘          │
│                        │                                  │
│         ┌──────────────┴──────────────┐                  │
│         │                              │                  │
│  ┌──────▼──────┐              ┌───────▼────────┐        │
│  │ HTTP Client │              │  JSON Codable  │        │
│  │  (URLSession)│              │   (Codable)    │        │
│  └─────────────┘              └────────────────┘        │
│                                                           │
└─────────────────────────────────────────────────────────┘
```

### 模块划分

1. **Core 模块**
   - `DTKClient`: 核心客户端类
   - `DTKClientBuilder`: 客户端构建器
   - `HTTPClient`: HTTP 请求封装
   - `DTKError`: 错误类型定义

2. **Platform 模块** (8 个平台)
   - `TaobaoAPI`: 淘宝平台 API
   - `JDAPI`: 京东平台 API
   - `PinduoduoAPI`: 拼多多平台 API
   - `DouyinAPI`: 抖音平台 API
   - `VipAPI`: 唯品会平台 API
   - `MeituanAPI`: 美团平台 API
   - `KaolaAPI`: 考拉平台 API
   - `ElemeAPI`: 饿了么平台 API

3. **Common 模块**
   - `Request`: 请求基类和协议
   - `Response`: 响应基类和协议
   - `Enums`: 公共枚举类型
   - `Extensions`: 工具扩展

## 组件和接口

### 1. DTKClient (核心客户端)

```swift
public final class DTKClient {
    // 配置属性
    public let appKey: String
    public let baseURL: URL
    public let timeout: TimeInterval
    public let retryPolicy: RetryPolicy
    
    // 平台 API 访问器
    public var taobao: TaobaoAPI { get }
    public var jd: JDAPI { get }
    public var pinduoduo: PinduoduoAPI { get }
    public var douyin: DouyinAPI { get }
    public var vip: VipAPI { get }
    public var meituan: MeituanAPI { get }
    public var kaola: KaolaAPI { get }
    public var eleme: ElemeAPI { get }
    
    // 私有初始化器（通过 Builder 创建）
    internal init(builder: DTKClientBuilder)
}
```

### 2. DTKClientBuilder (构建器)

```swift
public final class DTKClientBuilder {
    private var appKey: String
    private var baseURL: URL?
    private var timeout: TimeInterval?
    private var retryPolicy: RetryPolicy?
    
    public init(appKey: String)
    
    // Builder 方法（链式调用）
    @discardableResult
    public func baseURL(_ url: URL) -> Self
    
    @discardableResult
    public func timeout(_ timeout: TimeInterval) -> Self
    
    @discardableResult
    public func retryPolicy(_ policy: RetryPolicy) -> Self
    
    // 构建客户端
    public func build() throws -> DTKClient
}
```

### 3. HTTPClient (HTTP 请求封装)

```swift
internal final class HTTPClient {
    private let session: URLSession
    private let baseURL: URL
    private let timeout: TimeInterval
    private let retryPolicy: RetryPolicy
    
    init(baseURL: URL, timeout: TimeInterval, retryPolicy: RetryPolicy)
    
    // 发起 GET 请求
    func get<T: Decodable>(
        path: String,
        parameters: [String: String]
    ) async throws -> T
    
    // 发起 POST 请求
    func post<T: Decodable>(
        path: String,
        parameters: [String: String]
    ) async throws -> T
    
    // 内部方法
    private func buildURL(path: String, parameters: [String: String]) throws -> URL
    private func executeRequest<T: Decodable>(_ request: URLRequest) async throws -> T
    private func retryIfNeeded<T>(_ operation: () async throws -> T) async throws -> T
}
```

### 4. Platform API 接口设计

每个平台 API 遵循统一的设计模式：

```swift
public struct TaobaoAPI {
    private let client: DTKClient
    
    internal init(client: DTKClient)
    
    // API 方法
    public func convertByItemID(_ request: ConvertByItemIDRequest) async throws -> ConvertResponse
    public func convertByTKL(_ request: ConvertByTKLRequest) async throws -> ConvertByTKLResponse
    public func batchConvert(_ request: BatchConvertRequest) async throws -> BatchConvertResponse
    public func queryOrders(_ request: QueryOrdersRequest) async throws -> QueryOrdersResponse
    public func createTKL(_ request: CreateTKLRequest) async throws -> CreateTKLResponse
    public func parseItemID(_ request: ParseItemIDRequest) async throws -> ParseItemIDResponse
    public func searchGoods(_ request: SearchGoodsRequest) async throws -> SearchGoodsResponse
}
```

### 5. Request 协议和基类

```swift
// 请求协议
public protocol DTKRequest: Encodable {
    associatedtype Response: DTKResponse
    
    var path: String { get }
    var method: HTTPMethod { get }
}

// 请求基类示例
public struct ConvertByItemIDRequest: DTKRequest {
    public typealias Response = ConvertResponse
    
    public let path = "/api/open_gaoyongzhuanlian.ashx"
    public let method = HTTPMethod.get
    
    // 必需参数
    public let sid: String
    public let pid: String
    public let numIID: String
    
    // 可选参数
    public var relationID: String?
    public var specialID: String?
    public var signURL: TaobaoSignURLType?
    
    // 初始化器
    public init(sid: String, pid: String, numIID: String)
    
    // Builder 方法
    public func relationID(_ id: String) -> Self
    public func specialID(_ id: String) -> Self
    public func signURL(_ type: TaobaoSignURLType) -> Self
}
```

### 6. Response 协议和基类

```swift
// 响应协议
public protocol DTKResponse: Decodable {
    var status: Int { get }
    var isSuccess: Bool { get }
}

// 响应基类示例
public struct ConvertResponse: DTKResponse {
    public let status: Int
    public let itemURL: String?
    public let couponClickURL: String?
    public let shortURL: String?
    public let shortURL2: String?
    public let tkl: String?
    public let taoID: String?
    public let goodsDetail: GoodsDetail?
    
    public var isSuccess: Bool {
        status == 200
    }
    
    // CodingKeys for JSON mapping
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
```

## 数据模型

### 1. 错误类型

```swift
public enum DTKError: Error, LocalizedError {
    case invalidAppKey
    case invalidURL
    case networkError(Error)
    case apiError(code: Int, message: String, subCode: String?, subMessage: String?)
    case decodingError(Error)
    case validationError(String)
    case timeout
    case cancelled
    
    public var errorDescription: String? {
        switch self {
        case .invalidAppKey:
            return "AppKey 不能为空"
        case .invalidURL:
            return "无效的 URL"
        case .networkError(let error):
            return "网络错误: \(error.localizedDescription)"
        case .apiError(let code, let message, _, _):
            return "API 错误 [\(code)]: \(message)"
        case .decodingError(let error):
            return "JSON 解析失败: \(error.localizedDescription)"
        case .validationError(let message):
            return "参数验证失败: \(message)"
        case .timeout:
            return "请求超时"
        case .cancelled:
            return "请求已取消"
        }
    }
}
```

### 2. 重试策略

```swift
public struct RetryPolicy {
    public let maxRetries: Int
    public let baseDelay: TimeInterval
    public let maxDelay: TimeInterval
    public let shouldRetry: (Error) -> Bool
    
    public static let `default` = RetryPolicy(
        maxRetries: 3,
        baseDelay: 1.0,
        maxDelay: 10.0,
        shouldRetry: { error in
            // 只重试网络错误和超时
            if case DTKError.networkError = error { return true }
            if case DTKError.timeout = error { return true }
            return false
        }
    )
    
    public static let none = RetryPolicy(
        maxRetries: 0,
        baseDelay: 0,
        maxDelay: 0,
        shouldRetry: { _ in false }
    )
    
    public init(
        maxRetries: Int,
        baseDelay: TimeInterval,
        maxDelay: TimeInterval,
        shouldRetry: @escaping (Error) -> Bool
    )
}
```

### 3. 公共枚举类型

```swift
// HTTP 方法
public enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
}

// 淘宝返回结果类型
public enum TaobaoSignURLType: Int, Codable {
    case official = 0
    case official1 = 1
    case official2 = 2
    case withParse = 3
    case withSimpleDetail = 4
    case withFullDetail = 5
}

// 排序方向
public enum SortDirection: String, Codable {
    case asc
    case desc
}

// 京东频道 ID
public enum JDEliteID: Int, Codable {
    case goodCoupon = 1
    case selected = 2
    case nineNine = 10
    case jdDelivery = 15
    case hotSale = 22
    // ... 更多频道
}

// 京东排序字段
public enum JDSortField: String, Codable {
    case price
    case commissionShare
    case commission
    case inOrderCount30DaysSku
    case comments
    case goodComments
}

// 订单查询类型
public enum OrderQueryType: Int, Codable {
    case orderTime = 1
    case finishTime = 2
    case updateTime = 3
}
```

### 4. 商品详情模型示例

```swift
public struct GoodsDetail: Codable {
    public let code: String?
    public let typeOneID: String?
    public let taoID: String?
    public let title: String?
    public let jianjie: String?
    public let pictURL: String?
    public let userType: String?
    public let sellerID: String?
    public let shopDSR: String?
    public let volume: String?
    public let size: String?
    public let quanhouJiage: String?
    public let tkrate3: String?
    public let yongjinType: String?
    public let couponID: String?
    public let couponStartTime: String?
    public let couponEndTime: String?
    public let couponInfoMoney: String?
    public let couponTotalCount: String?
    public let couponRemainCount: String?
    public let couponInfo: String?
    // ... 更多字段
    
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
        // ... 更多映射
    }
}
```

## 正确性属性


*属性是一个特征或行为，应该在系统的所有有效执行中保持为真——本质上是关于系统应该做什么的正式陈述。属性作为人类可读规范和机器可验证正确性保证之间的桥梁。*

基于需求文档中的验收标准，我们定义以下正确性属性：

### 客户端配置属性

**属性 1: 客户端创建保留配置**
*对于任何* 有效的 AppKey、超时时间和基础 URL，使用这些参数创建的客户端应该保留这些配置值
**验证需求: 1.1, 1.2, 1.3**

**属性 2: Builder 链式调用保留所有配置**
*对于任何* 配置参数序列，通过 Builder 链式调用设置的所有参数应该在最终构建的客户端中保留
**验证需求: 1.4**

### 错误处理属性

**属性 3: 异步操作正确完成**
*对于任何* 模拟的 API 调用，使用 await 应该能够获得正确的结果或抛出适当的错误
**验证需求: 3.2**

**属性 4: 错误类型匹配失败原因**
*对于任何* 失败的 API 调用，抛出的错误类型应该准确反映失败的原因（网络错误、API 错误、解析错误等）
**验证需求: 3.3, 4.1, 4.2, 4.3, 4.4**

**属性 5: 任务取消正确处理**
*对于任何* 启动后被取消的请求，系统应该抛出取消错误并停止执行
**验证需求: 3.4**

**属性 6: 主线程不阻塞**
*对于任何* 在主线程发起的 API 调用，网络请求应该在后台线程执行，不阻塞主线程
**验证需求: 3.5**

### API 调用属性

**属性 7: 淘宝 API 返回有效响应**
*对于任何* 有效的淘宝 API 请求参数，调用相应的 API 方法应该返回包含预期字段的响应对象
**验证需求: 5.1, 5.2, 5.3, 5.4, 5.5, 5.6, 5.7**

**属性 8: 京东 API 返回有效响应**
*对于任何* 有效的京东 API 请求参数，调用相应的 API 方法应该返回包含预期字段的响应对象
**验证需求: 6.1, 6.2, 6.3, 6.4, 6.5**

**属性 9: 拼多多 API 返回有效响应**
*对于任何* 有效的拼多多 API 请求参数，调用相应的 API 方法应该返回包含预期字段的响应对象
**验证需求: 7.1, 7.2, 7.3, 7.4, 7.5**

**属性 10: 抖音 API 返回有效响应**
*对于任何* 有效的抖音 API 请求参数，调用相应的 API 方法应该返回包含预期字段的响应对象
**验证需求: 8.1, 8.2, 8.3, 8.4, 8.5, 8.6, 8.7**

**属性 11: 其他平台 API 返回有效响应**
*对于任何* 有效的唯品会、美团、考拉或饿了么 API 请求参数，调用相应的 API 方法应该返回包含预期字段的响应对象
**验证需求: 9.1, 9.2, 9.3, 9.4**

### Builder 模式属性

**属性 12: 请求 Builder 链式调用保留参数**
*对于任何* 请求对象和参数序列，通过链式调用设置的所有参数应该在最终请求对象中保留
**验证需求: 12.1**

**属性 13: 可选参数正确序列化**
*对于任何* 请求对象，只有被设置的可选参数应该出现在序列化后的参数中
**验证需求: 12.2**

### URL 编码属性

**属性 14: 中文和特殊字符正确编码**
*对于任何* 包含中文或特殊字符的参数字符串，系统应该正确进行 URL 编码
**验证需求: 13.1, 13.2, 13.3, 13.4**

**属性 15: URL 编码内容正确解码**
*对于任何* 包含 URL 编码内容的响应，系统应该自动解码为原始字符串
**验证需求: 13.5**

### 重试机制属性

**属性 16: 临时错误自动重试**
*对于任何* 因临时错误（网络错误、超时）失败的请求，系统应该根据重试策略自动重试
**验证需求: 15.1**

**属性 17: 重试次数符合配置**
*对于任何* 配置的重试次数，实际重试次数应该不超过配置值
**验证需求: 15.2**

**属性 18: 重试延迟使用指数退避**
*对于任何* 配置的重试延迟，连续重试之间的延迟应该符合指数退避规律
**验证需求: 15.3**

**属性 19: 达到重试上限返回错误**
*对于任何* 持续失败的请求，当达到最大重试次数时应该返回最后一次的错误
**验证需求: 15.4**

**属性 20: 成功后不再重试**
*对于任何* 在重试过程中成功的请求，系统应该立即返回结果而不继续重试
**验证需求: 15.5**

## 错误处理

### 错误类型层次

```swift
DTKError
├── invalidAppKey          // AppKey 无效
├── invalidURL             // URL 无效
├── networkError(Error)    // 网络错误
├── apiError(...)          // API 业务错误
├── decodingError(Error)   // JSON 解析错误
├── validationError(String)// 参数验证错误
├── timeout                // 请求超时
└── cancelled              // 请求取消
```

### 错误处理策略

1. **网络错误**: 自动重试（根据重试策略）
2. **API 错误**: 不重试，直接返回给调用者
3. **解析错误**: 不重试，记录详细错误信息
4. **验证错误**: 在请求发送前捕获，不发起网络请求
5. **超时错误**: 自动重试（根据重试策略）
6. **取消错误**: 不重试，立即返回

### 错误信息本地化

所有错误类型都实现 `LocalizedError` 协议，提供中文错误描述：

```swift
extension DTKError: LocalizedError {
    public var errorDescription: String? {
        switch self {
        case .invalidAppKey:
            return "AppKey 不能为空"
        case .invalidURL:
            return "无效的 URL"
        case .networkError(let error):
            return "网络错误: \(error.localizedDescription)"
        case .apiError(let code, let message, _, _):
            return "API 错误 [\(code)]: \(message)"
        case .decodingError(let error):
            return "JSON 解析失败: \(error.localizedDescription)"
        case .validationError(let message):
            return "参数验证失败: \(message)"
        case .timeout:
            return "请求超时"
        case .cancelled:
            return "请求已取消"
        }
    }
}
```

## 测试策略

### 单元测试

单元测试覆盖以下方面：

1. **客户端创建和配置**
   - 测试 Builder 模式的各种配置组合
   - 测试默认值的正确应用
   - 测试无效配置的错误处理

2. **请求对象构建**
   - 测试 Builder 模式的链式调用
   - 测试必需参数验证
   - 测试可选参数的序列化

3. **响应对象解析**
   - 测试 JSON 到 Swift 对象的映射
   - 测试缺失字段的处理
   - 测试无效 JSON 的错误处理

4. **URL 编码和解码**
   - 测试中文字符的编码
   - 测试特殊字符的转义
   - 测试编码后的正确解码

5. **错误处理**
   - 测试各种错误类型的创建
   - 测试错误信息的本地化
   - 测试错误的传播机制

### 属性测试

使用 Swift 的属性测试库（如 SwiftCheck）进行属性测试：

1. **配置保留属性**
   - 生成随机配置参数
   - 验证客户端保留所有配置

2. **Builder 模式属性**
   - 生成随机参数序列
   - 验证链式调用保留所有参数

3. **URL 编码属性**
   - 生成包含各种字符的随机字符串
   - 验证编码和解码的正确性

4. **重试机制属性**
   - 模拟各种失败场景
   - 验证重试行为符合策略

5. **API 调用属性**
   - 生成随机请求参数
   - 验证响应结构的完整性

### 集成测试

集成测试使用模拟服务器（如 WireMock）：

1. **完整 API 流程测试**
   - 测试从请求构建到响应解析的完整流程
   - 测试各平台 API 的实际调用

2. **错误场景测试**
   - 模拟网络错误
   - 模拟 API 错误响应
   - 模拟超时场景

3. **重试机制测试**
   - 模拟临时失败后成功的场景
   - 验证重试次数和延迟

4. **并发测试**
   - 测试多个并发请求
   - 验证线程安全性

### 测试工具和框架

1. **XCTest**: Apple 官方测试框架，用于单元测试和集成测试
2. **SwiftCheck**: 属性测试库，用于生成随机测试数据
3. **OHHTTPStubs** 或 **Mocker**: 用于模拟网络请求
4. **XCTestExpectation**: 用于测试异步操作

### 测试覆盖率目标

- 代码覆盖率: ≥ 80%
- 分支覆盖率: ≥ 75%
- 核心功能覆盖率: 100%

### 持续集成

使用 GitHub Actions 或 Xcode Cloud 进行持续集成：

1. 每次提交自动运行所有测试
2. 生成测试覆盖率报告
3. 在多个 Apple 平台上测试（iOS、macOS、watchOS、tvOS）
4. 在多个 Swift 版本上测试

## 性能考虑

### 网络性能

1. **连接复用**: 使用 URLSession 的连接池机制
2. **请求合并**: 支持批量 API 调用
3. **超时控制**: 合理的超时设置，避免长时间等待
4. **取消机制**: 支持请求取消，释放资源

### 内存性能

1. **懒加载**: 平台 API 对象按需创建
2. **弱引用**: 避免循环引用
3. **自动释放**: 使用 Swift 的 ARC 自动管理内存
4. **大对象处理**: 对大型响应数据使用流式处理

### JSON 解析性能

1. **Codable**: 使用 Swift 原生的 Codable 协议，性能优异
2. **按需解析**: 只解析需要的字段
3. **缓存策略**: 对频繁访问的数据进行缓存

### 并发性能

1. **async/await**: 使用 Swift 的结构化并发
2. **Actor**: 使用 Actor 保证线程安全
3. **任务组**: 支持并发执行多个请求
4. **优先级**: 支持设置任务优先级

## 安全考虑

### 数据安全

1. **HTTPS**: 强制使用 HTTPS 协议
2. **证书验证**: 验证服务器证书
3. **敏感数据**: AppKey 等敏感信息不记录日志
4. **数据加密**: 传输过程中的数据加密

### API 安全

1. **参数验证**: 在客户端验证参数有效性
2. **防注入**: 正确转义特殊字符
3. **限流**: 支持配置请求频率限制
4. **错误信息**: 不暴露敏感的内部信息

### 代码安全

1. **访问控制**: 合理使用 public、internal、private
2. **不可变性**: 尽可能使用不可变对象
3. **类型安全**: 利用 Swift 类型系统防止错误
4. **依赖安全**: 只依赖必要的系统框架

## 可扩展性

### 新平台支持

添加新平台只需：

1. 创建新的平台 API 结构体
2. 定义请求和响应类型
3. 在 DTKClient 中添加访问器
4. 编写测试

### 新 API 支持

添加新 API 只需：

1. 定义请求结构体（实现 DTKRequest）
2. 定义响应结构体（实现 DTKResponse）
3. 在平台 API 中添加方法
4. 编写测试

### 自定义配置

支持自定义：

1. 超时时间
2. 重试策略
3. 基础 URL
4. URLSession 配置
5. JSON 解码器配置

## 文档策略

### 代码文档

1. **DocC**: 使用 Apple 的 DocC 生成文档
2. **注释**: 所有公共 API 都有详细注释
3. **示例**: 在注释中包含使用示例
4. **参数说明**: 详细说明每个参数的含义

### 用户文档

1. **README**: 快速开始指南
2. **API 文档**: 完整的 API 参考
3. **示例项目**: 提供完整的示例项目
4. **迁移指南**: 版本升级指南

### 内部文档

1. **架构文档**: 说明整体架构设计
2. **设计决策**: 记录重要的设计决策
3. **开发指南**: 贡献者指南
4. **测试文档**: 测试策略和方法

## 版本管理

### 语义化版本

遵循语义化版本规范（Semantic Versioning）：

- **主版本号**: 不兼容的 API 变更
- **次版本号**: 向后兼容的功能新增
- **修订号**: 向后兼容的问题修正

### 兼容性

1. **向后兼容**: 次版本更新保持向后兼容
2. **弃用警告**: 使用 @available 标记弃用的 API
3. **迁移路径**: 提供清晰的迁移路径
4. **变更日志**: 维护详细的变更日志

## 部署和发布

### 发布渠道

1. **Swift Package Manager**: 主要发布渠道
2. **GitHub Releases**: 发布版本和变更日志
3. **文档网站**: 托管在 GitHub Pages

### 发布流程

1. 更新版本号
2. 更新变更日志
3. 运行所有测试
4. 生成文档
5. 创建 Git 标签
6. 发布到 GitHub
7. 更新文档网站

### 质量保证

1. 所有测试通过
2. 代码覆盖率达标
3. 文档完整
4. 示例代码可运行
5. 在多个平台测试
