# DTK Swift SDK

<p align="center">
  <img src="https://img.shields.io/badge/Swift-5.5+-orange.svg" />
  <img src="https://img.shields.io/badge/Platform-iOS%20%7C%20macOS%20%7C%20watchOS%20%7C%20tvOS-lightgrey.svg" />
  <img src="https://img.shields.io/badge/License-MIT-blue.svg" />
</p>

DTK Swift SDK 是一个为 Apple 平台开发者提供的现代化、类型安全的多平台电商 API 客户端库。该 SDK 封装了折淘客（DTK）API，支持淘宝、京东、拼多多、抖音、唯品会、美团、考拉、饿了么等主流电商平台的商品转链、订单查询等功能。

## ✨ 特性

- 🎯 **类型安全**: 利用 Swift 强大的类型系统，在编译时捕获错误
- ⚡️ **现代异步**: 基于 Swift async/await 的优雅异步编程体验
- 🔄 **自动重试**: 内置智能重试机制，提高网络请求可靠性
- 🛠 **Builder 模式**: 链式调用构建请求，代码简洁易读
- 📦 **多平台支持**: 一个 SDK 支持 8 个主流电商平台
- 🌐 **自动编码**: 自动处理中文和特殊字符的 URL 编码
- 📱 **全平台兼容**: 支持 iOS 13+、macOS 10.15+、watchOS 6+、tvOS 13+
- 🔒 **安全可靠**: HTTPS 加密传输，完善的错误处理机制
- 📖 **文档完善**: 详细的 API 文档和使用示例

## 📋 支持的平台

| 平台 | 功能 |
|------|------|
| 淘宝 | 商品转链、淘口令转换、批量转链、订单查询、淘口令生成、商品搜索 |
| 京东 | 商品转链、精选商品、商品详情、热销商品、订单查询 |
| 拼多多 | 商品转链、商品详情、订单查询、授权备案 |
| 抖音 | 商品转链、直播间转链、活动转链、商品搜索、订单查询 |
| 唯品会 | 商品转链、授权、订单查询、商品搜索 |
| 美团 | 商品转链、订单查询 |
| 考拉 | 商品转链、精选商品、商品搜索、订单查询 |
| 饿了么 | 商品转链、订单查询 |

## 📦 安装

### Swift Package Manager

在 Xcode 中添加依赖：

1. 打开 Xcode 项目
2. 选择 `File` > `Add Packages...`
3. 输入仓库 URL: `https://github.com/yourusername/dtk-swift-sdk.git`
4. 选择版本规则（推荐使用最新版本）
5. 点击 `Add Package`

或者在 `Package.swift` 中添加依赖：

```swift
dependencies: [
    .package(url: "https://github.com/yourusername/dtk-swift-sdk.git", from: "1.0.0")
]
```

然后在目标中添加：

```swift
.target(
    name: "YourTarget",
    dependencies: [
        .product(name: "DTKSwiftSDK", package: "dtk-swift-sdk")
    ]
)
```

## 🚀 快速开始

### 1. 创建客户端

```swift
import DTKSwiftSDK

// 使用 Builder 模式创建客户端
let client = try DTKClientBuilder(appKey: "your-app-key")
    .timeout(30)  // 设置超时时间（可选，默认 30 秒）
    .retryPolicy(.default)  // 设置重试策略（可选）
    .build()
```

### 2. 调用 API

```swift
// 创建请求对象
let request = ConvertByItemIDRequest(
    sid: "your-sid",
    pid: "your-pid",
    numIID: "123456789"
)

// 使用 async/await 调用 API
do {
    let response = try await client.taobao.convertByItemID(request)
    if response.isSuccess {
        print("转链成功!")
        print("商品链接: \(response.itemURL ?? "")")
        print("优惠券链接: \(response.couponClickURL ?? "")")
        print("短链接: \(response.shortURL ?? "")")
    }
} catch {
    print("请求失败: \(error.localizedDescription)")
}
```

## 📚 使用示例

### 淘宝平台

#### 商品 ID 转链

```swift
let request = ConvertByItemIDRequest(
    sid: "your-sid",
    pid: "your-pid",
    numIID: "123456789"
)
.relationID("relation-id")  // 可选参数
.specialID("special-id")    // 可选参数

let response = try await client.taobao.convertByItemID(request)
print("转链结果: \(response.itemURL ?? "")")
```

#### 淘口令转换

```swift
let request = ConvertByTKLRequest(
    sid: "your-sid",
    pid: "your-pid",
    content: "【淘宝】https://m.tb.cn/h.xxxxx"
)

let response = try await client.taobao.convertByTKL(request)
print("转换后的淘口令: \(response.tkl ?? "")")
```

#### 商品搜索

```swift
let request = SearchGoodsRequest(
    pageID: "1",
    pageSize: 20,
    keyWords: "iPhone"
)
.sort("total_sales")  // 按销量排序
.cids("1")            // 分类 ID

let response = try await client.taobao.searchGoods(request)
print("找到 \(response.totalResults ?? 0) 个商品")
```

#### 订单查询

```swift
let request = QueryOrdersRequest(
    queryType: .orderTime,
    startTime: "2024-01-01 00:00:00",
    endTime: "2024-01-31 23:59:59",
    positionIndex: "1",
    pageSize: 20
)

let response = try await client.taobao.queryOrders(request)
print("订单数量: \(response.orders?.count ?? 0)")
```

### 京东平台

#### 商品转链

```swift
let request = JDConvertRequest(
    materialID: "https://item.jd.com/123456.html",
    positionID: 123456789
)
.subUnionID("sub-union-id")  // 可选参数

let response = try await client.jd.convert(request)
print("京东转链: \(response.clickURL ?? "")")
```

#### 精选商品查询

```swift
let request = JingfenGoodsRequest(
    eliteID: .goodCoupon,  // 好券商品
    pageIndex: 1,
    pageSize: 20
)
.sortName(.price)  // 按价格排序

let response = try await client.jd.jingfenGoods(request)
print("精选商品数量: \(response.data?.count ?? 0)")
```

#### 商品详情

```swift
let request = JDGoodsDetailRequest(skuIDs: ["123456", "789012"])

let response = try await client.jd.goodsDetail(request)
print("商品详情: \(response.data?.first?.skuName ?? "")")
```

### 拼多多平台

#### 商品转链

```swift
let request = PinduoduoConvertRequest(
    goodsSign: "goods-sign-string",
    pid: "your-pid"
)
.customParameters("custom-params")  // 可选参数

let response = try await client.pinduoduo.convert(request)
print("拼多多转链: \(response.mobileURL ?? "")")
```

#### 商品详情（简版）

```swift
let request = PinduoduoGoodsDetailSimpleRequest(
    goodsSign: "goods-sign-string"
)

let response = try await client.pinduoduo.goodsDetailSimple(request)
print("商品名称: \(response.goodsName ?? "")")
print("优惠券金额: \(response.couponDiscount ?? 0)")
```

### 抖音平台

#### 商品转链

```swift
let request = DouyinGoodsConvertRequest(
    goodsID: "123456789",
    pid: "your-pid"
)
.externalInfo("external-info")  // 可选参数

let response = try await client.douyin.convertGoods(request)
print("抖音商品链接: \(response.deeplink ?? "")")
```

#### 直播间转链

```swift
let request = DouyinLiveConvertRequest(
    roomID: "live-room-id",
    pid: "your-pid"
)

let response = try await client.douyin.convertLive(request)
print("直播间链接: \(response.deeplink ?? "")")
```

#### 商品搜索

```swift
let request = DouyinSearchGoodsRequest(
    keyword: "美妆",
    pageID: 1,
    pageSize: 20
)

let response = try await client.douyin.searchGoods(request)
print("搜索结果: \(response.list?.count ?? 0) 个商品")
```

### 其他平台

#### 唯品会

```swift
let request = VipConvertRequest(
    goodsID: "123456",
    pid: "your-pid"
)

let response = try await client.vip.convert(request)
print("唯品会转链: \(response.clickURL ?? "")")
```

#### 美团

```swift
let request = MeituanConvertRequest(
    goodsID: "123456",
    sid: "your-sid"
)

let response = try await client.meituan.convert(request)
print("美团转链: \(response.deeplink ?? "")")
```

#### 考拉

```swift
let request = KaolaConvertRequest(
    goodsID: "123456",
    pid: "your-pid"
)

let response = try await client.kaola.convert(request)
print("考拉转链: \(response.clickURL ?? "")")
```

#### 饿了么

```swift
let request = ElemeConvertRequest(
    goodsID: "123456",
    pid: "your-pid"
)

let response = try await client.eleme.convert(request)
print("饿了么转链: \(response.clickURL ?? "")")
```

## ⚠️ 错误处理

SDK 提供了完善的错误处理机制，所有错误都遵循 Swift 的 `Error` 协议。

### 错误类型

```swift
public enum DTKError: Error {
    case invalidAppKey              // AppKey 无效
    case invalidURL                 // URL 无效
    case networkError(Error)        // 网络错误
    case apiError(code: Int, message: String, subCode: String?, subMessage: String?)  // API 业务错误
    case decodingError(Error)       // JSON 解析错误
    case validationError(String)    // 参数验证错误
    case timeout                    // 请求超时
    case cancelled                  // 请求取消
}
```

### 错误处理示例

```swift
do {
    let response = try await client.taobao.convertByItemID(request)
    // 处理成功响应
    print("转链成功: \(response.itemURL ?? "")")
    
} catch DTKError.invalidAppKey {
    print("AppKey 无效，请检查配置")
    
} catch DTKError.networkError(let error) {
    print("网络错误: \(error.localizedDescription)")
    
} catch DTKError.apiError(let code, let message, _, _) {
    print("API 错误 [\(code)]: \(message)")
    
} catch DTKError.timeout {
    print("请求超时，请稍后重试")
    
} catch DTKError.decodingError(let error) {
    print("数据解析失败: \(error.localizedDescription)")
    
} catch {
    print("未知错误: \(error.localizedDescription)")
}
```

### 使用 Result 类型

```swift
func fetchProductLink() async -> Result<String, Error> {
    do {
        let response = try await client.taobao.convertByItemID(request)
        if let url = response.itemURL {
            return .success(url)
        } else {
            return .failure(DTKError.validationError("未获取到商品链接"))
        }
    } catch {
        return .failure(error)
    }
}

// 使用
let result = await fetchProductLink()
switch result {
case .success(let url):
    print("成功: \(url)")
case .failure(let error):
    print("失败: \(error.localizedDescription)")
}
```

## 🔧 高级配置

### 自定义超时时间

```swift
let client = try DTKClientBuilder(appKey: "your-app-key")
    .timeout(60)  // 60 秒超时
    .build()
```

### 自定义重试策略

```swift
// 使用默认重试策略（最多重试 3 次）
let client = try DTKClientBuilder(appKey: "your-app-key")
    .retryPolicy(.default)
    .build()

// 禁用重试
let client = try DTKClientBuilder(appKey: "your-app-key")
    .retryPolicy(.none)
    .build()

// 自定义重试策略
let customPolicy = RetryPolicy(
    maxRetries: 5,
    baseDelay: 2.0,
    maxDelay: 30.0,
    shouldRetry: { error in
        // 自定义重试逻辑
        if case DTKError.networkError = error { return true }
        if case DTKError.timeout = error { return true }
        return false
    }
)

let client = try DTKClientBuilder(appKey: "your-app-key")
    .retryPolicy(customPolicy)
    .build()
```

### 自定义 API 基础 URL

```swift
let customURL = URL(string: "https://custom-api.example.com")!
let client = try DTKClientBuilder(appKey: "your-app-key")
    .baseURL(customURL)
    .build()
```

## 🧪 测试

SDK 包含完善的单元测试和属性测试，确保代码质量和可靠性。

运行测试：

```bash
swift test
```

## 📖 API 参考

完整的 API 文档请访问：

- [在线文档](https://yourusername.github.io/dtk-swift-sdk/documentation/dtkswiftsdk/)
- [折淘客官方 API 文档](https://www.dataoke.com/kfpt/api-d.html)

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 📄 许可证

本项目采用 MIT 许可证。详见 [LICENSE](LICENSE) 文件。

## 🔗 相关链接

- [折淘客官网](https://www.dataoke.com/)
- [折淘客开放平台](https://www.dataoke.com/kfpt/)
- [Swift Package Manager](https://swift.org/package-manager/)

## ⚡️ 性能优化建议

1. **复用客户端实例**: 创建一个全局的客户端实例，避免重复创建
2. **批量请求**: 使用批量 API（如淘宝的批量转链）减少网络请求次数
3. **并发请求**: 利用 Swift 的 TaskGroup 并发执行多个独立请求
4. **缓存结果**: 对不常变化的数据（如商品详情）进行本地缓存

```swift
// 并发请求示例
await withTaskGroup(of: ConvertResponse?.self) { group in
    for itemID in itemIDs {
        group.addTask {
            let request = ConvertByItemIDRequest(sid: sid, pid: pid, numIID: itemID)
            return try? await client.taobao.convertByItemID(request)
        }
    }
    
    for await response in group {
        if let response = response {
            print("转链成功: \(response.itemURL ?? "")")
        }
    }
}
```

## 📞 支持

如有问题或建议，请通过以下方式联系：

- 提交 [GitHub Issue](https://github.com/yourusername/dtk-swift-sdk/issues)
- 发送邮件至: support@example.com

---

Made with ❤️ by [Your Name](https://github.com/yourusername)
