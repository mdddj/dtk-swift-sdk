# DTK Swift SDK 示例指南

本指南详细介绍了 DTK Swift SDK 的示例项目，帮助开发者快速上手。

## 目录

- [概述](#概述)
- [iOS 示例应用](#ios-示例应用)
- [代码示例](#代码示例)
- [常见场景](#常见场景)
- [最佳实践](#最佳实践)

## 概述

DTK Swift SDK 提供了完整的 iOS 示例应用，涵盖了以下功能：

1. **淘宝商品转链** - 演示如何将普通商品链接转换为高佣推广链接
2. **京东商品搜索** - 演示如何搜索京东精选商品
3. **订单查询** - 演示如何查询多个平台的订单数据
4. **错误处理** - 演示如何正确处理各种错误场景

## iOS 示例应用

### 项目位置

```
Examples/iOS/DTKExample/
```

### 运行示例

1. 使用 Xcode 打开项目：
```bash
cd Examples/iOS/DTKExample
open DTKExample.xcodeproj
```

2. 选择目标设备并运行

### 示例功能

#### 1. 淘宝商品转链示例

**文件**: `TaobaoExampleView.swift`

**功能**:
- 输入商品 ID、SID、PID
- 调用淘宝转链 API
- 展示转链结果（商品链接、优惠券链接、短链接、淘口令）

**关键代码**:
```swift
let client = try DTKClientBuilder(appKey: "your_app_key")
    .timeout(30)
    .build()

let request = ConvertByItemIDRequest(
    sid: "your_sid",
    pid: "your_pid",
    numIID: "123456789"
)

let response = try await client.taobao.convertByItemID(request)

if response.isSuccess {
    print("短链接: \(response.shortURL ?? "")")
    print("淘口令: \(response.tkl ?? "")")
}
```

#### 2. 京东商品搜索示例

**文件**: `JDExampleView.swift`

**功能**:
- 输入搜索关键词和分页参数
- 调用京东商品搜索 API
- 展示商品列表（名称、价格、佣金）

**关键代码**:
```swift
let client = try DTKClientBuilder(appKey: "your_app_key")
    .build()

let request = JingfenGoodsRequest(
    eliteID: .selected,
    pageIndex: 1,
    pageSize: 20
)

let response = try await client.jd.jingfenGoods(request)

if response.isSuccess {
    for goods in response.data ?? [] {
        print("商品: \(goods.skuName ?? "")")
        print("价格: \(goods.priceInfo?.price ?? 0)")
    }
}
```

#### 3. 订单查询示例

**文件**: `OrderQueryExampleView.swift`

**功能**:
- 选择平台（淘宝、京东、拼多多、抖音）
- 输入日期范围和查询类型
- 查询订单列表
- 展示订单详情

**关键代码**:
```swift
// 淘宝订单查询
let request = QueryOrdersRequest(
    queryType: .orderTime,
    startTime: "2024-01-01",
    endTime: "2024-12-31",
    pageNo: 1,
    pageSize: 20
)

let response = try await client.taobao.queryOrders(request)

// 京东订单查询
let jdRequest = JDOrderQueryRequest(
    pageIndex: 1,
    pageSize: 20,
    type: 1,
    startTime: "2024-01-01",
    endTime: "2024-12-31"
)

let jdResponse = try await client.jd.queryOrders(jdRequest)
```

#### 4. 错误处理示例

**文件**: `ErrorHandlingExampleView.swift`

**功能**:
- 演示 7 种错误场景
- 展示每种错误的处理方式
- 提供错误处理最佳实践

**错误类型**:
1. `invalidAppKey` - 无效的 AppKey
2. `networkError` - 网络错误
3. `apiError` - API 业务错误
4. `decodingError` - JSON 解析错误
5. `validationError` - 参数验证错误
6. `timeout` - 请求超时
7. `cancelled` - 请求取消

**关键代码**:
```swift
do {
    let response = try await client.taobao.convertByItemID(request)
    // 处理成功响应
} catch DTKError.invalidAppKey {
    print("AppKey 无效")
} catch DTKError.networkError(let error) {
    print("网络错误: \(error.localizedDescription)")
} catch DTKError.apiError(let code, let message, _, _) {
    print("API 错误 [\(code)]: \(message)")
} catch DTKError.decodingError(let error) {
    print("解析错误: \(error.localizedDescription)")
} catch DTKError.validationError(let message) {
    print("验证错误: \(message)")
} catch DTKError.timeout {
    print("请求超时")
} catch DTKError.cancelled {
    print("请求已取消")
} catch {
    print("未知错误: \(error.localizedDescription)")
}
```

## 代码示例

### 基础用法

#### 创建客户端

```swift
// 最简单的方式
let client = try DTKClientBuilder(appKey: "your_app_key")
    .build()

// 自定义配置
let client = try DTKClientBuilder(appKey: "your_app_key")
    .baseURL(URL(string: "https://api.dataoke.com")!)
    .timeout(30)
    .retryPolicy(.default)
    .build()
```

#### 淘宝 API 调用

```swift
// 1. 商品转链
let convertRequest = ConvertByItemIDRequest(
    sid: "your_sid",
    pid: "your_pid",
    numIID: "123456789"
)
let convertResponse = try await client.taobao.convertByItemID(convertRequest)

// 2. 淘口令转链
let tklRequest = ConvertByTKLRequest(
    sid: "your_sid",
    pid: "your_pid",
    content: "￥abc123￥"
)
let tklResponse = try await client.taobao.convertByTKL(tklRequest)

// 3. 创建淘口令
let createTKLRequest = CreateTKLRequest(
    text: "这是一个好商品",
    url: "https://item.taobao.com/item.htm?id=123456789"
)
let tklCreateResponse = try await client.taobao.createTKL(createTKLRequest)

// 4. 商品搜索
let searchRequest = SearchGoodsRequest(
    keyword: "手机",
    pageID: "1",
    pageSize: 20
)
let searchResponse = try await client.taobao.searchGoods(searchRequest)
```

#### 京东 API 调用

```swift
// 1. 商品转链
let jdConvertRequest = JDConvertRequest(
    materialID: "https://item.jd.com/123456.html"
)
let jdConvertResponse = try await client.jd.convert(jdConvertRequest)

// 2. 京粉精选商品
let jingfenRequest = JingfenGoodsRequest(
    eliteID: .selected,
    pageIndex: 1,
    pageSize: 20
)
let jingfenResponse = try await client.jd.jingfenGoods(jingfenRequest)

// 3. 商品详情
let detailRequest = JDGoodsDetailRequest(
    skuIDs: ["123456", "789012"]
)
let detailResponse = try await client.jd.goodsDetail(detailRequest)
```

#### 拼多多 API 调用

```swift
// 1. 商品转链
let pddConvertRequest = PinduoduoConvertRequest(
    goodsSign: "goods_sign_123"
)
let pddConvertResponse = try await client.pinduoduo.convert(pddConvertRequest)

// 2. 商品详情
let pddDetailRequest = PinduoduoGoodsDetailFullRequest(
    goodsSign: "goods_sign_123"
)
let pddDetailResponse = try await client.pinduoduo.goodsDetailFull(pddDetailRequest)
```

#### 抖音 API 调用

```swift
// 1. 商品转链
let douyinConvertRequest = DouyinGoodsConvertRequest(
    goodsID: "123456789"
)
let douyinConvertResponse = try await client.douyin.convertGoods(douyinConvertRequest)

// 2. 商品搜索
let douyinSearchRequest = DouyinSearchGoodsRequest(
    keyword: "手机",
    page: 1,
    pageSize: 20
)
let douyinSearchResponse = try await client.douyin.searchGoods(douyinSearchRequest)
```

### 高级用法

#### 使用 Builder 模式构建请求

```swift
// 淘宝转链请求 - 使用 Builder 模式
let request = ConvertByItemIDRequest(
    sid: "your_sid",
    pid: "your_pid",
    numIID: "123456789"
)
.relationID("relation_123")
.specialID("special_456")
.signURL(.withFullDetail)

let response = try await client.taobao.convertByItemID(request)
```

#### 并发请求

```swift
// 同时查询多个平台的订单
async let taobaoOrders = client.taobao.queryOrders(taobaoRequest)
async let jdOrders = client.jd.queryOrders(jdRequest)
async let pddOrders = client.pinduoduo.queryOrders(pddRequest)

let (tbResult, jdResult, pddResult) = try await (taobaoOrders, jdOrders, pddOrders)
```

#### 请求取消

```swift
let task = Task {
    do {
        let response = try await client.taobao.convertByItemID(request)
        return response
    } catch {
        print("错误: \(error)")
        return nil
    }
}

// 取消请求
task.cancel()
```

#### 自定义重试策略

```swift
let customRetryPolicy = RetryPolicy(
    maxRetries: 5,
    baseDelay: 2.0,
    maxDelay: 30.0,
    shouldRetry: { error in
        // 只重试网络错误和超时
        if case DTKError.networkError = error { return true }
        if case DTKError.timeout = error { return true }
        return false
    }
)

let client = try DTKClientBuilder(appKey: "your_app_key")
    .retryPolicy(customRetryPolicy)
    .build()
```

## 常见场景

### 场景 1: 商品推广流程

```swift
// 1. 搜索商品
let searchRequest = SearchGoodsRequest(
    keyword: "手机",
    pageID: "1",
    pageSize: 20
)
let searchResponse = try await client.taobao.searchGoods(searchRequest)

// 2. 选择商品并转链
if let firstGoods = searchResponse.data?.first,
   let itemID = firstGoods.taoID {
    let convertRequest = ConvertByItemIDRequest(
        sid: "your_sid",
        pid: "your_pid",
        numIID: itemID
    )
    let convertResponse = try await client.taobao.convertByItemID(convertRequest)
    
    // 3. 获取推广链接
    if let shortURL = convertResponse.shortURL {
        print("推广链接: \(shortURL)")
    }
}
```

### 场景 2: 订单数据统计

```swift
// 查询本月订单
let calendar = Calendar.current
let now = Date()
let startOfMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: now))!
let endOfMonth = calendar.date(byAdding: DateComponents(month: 1, day: -1), to: startOfMonth)!

let dateFormatter = DateFormatter()
dateFormatter.dateFormat = "yyyy-MM-dd"

let request = QueryOrdersRequest(
    queryType: .orderTime,
    startTime: dateFormatter.string(from: startOfMonth),
    endTime: dateFormatter.string(from: endOfMonth),
    pageNo: 1,
    pageSize: 100
)

let response = try await client.taobao.queryOrders(request)

// 统计总佣金
var totalCommission: Double = 0
for order in response.data ?? [] {
    if let commission = order.pubShareFee {
        totalCommission += Double(commission) ?? 0
    }
}

print("本月总佣金: ¥\(totalCommission)")
```

### 场景 3: 多平台商品对比

```swift
// 同时搜索多个平台的商品
let keyword = "手机"

async let taobaoGoods = client.taobao.searchGoods(
    SearchGoodsRequest(keyword: keyword, pageID: "1", pageSize: 10)
)

async let jdGoods = client.jd.jingfenGoods(
    JingfenGoodsRequest(eliteID: .selected, pageIndex: 1, pageSize: 10)
)

let (tbResult, jdResult) = try await (taobaoGoods, jdGoods)

// 对比价格和佣金
print("淘宝商品数: \(tbResult.data?.count ?? 0)")
print("京东商品数: \(jdResult.data?.count ?? 0)")
```

## 最佳实践

### 1. 错误处理

始终使用 do-catch 捕获错误，并根据错误类型提供不同的处理：

```swift
do {
    let response = try await client.taobao.convertByItemID(request)
    // 处理成功响应
} catch DTKError.networkError {
    // 网络错误 - 可以重试
    showRetryAlert()
} catch DTKError.apiError(let code, let message, _, _) {
    // API 错误 - 显示错误信息
    showErrorAlert(message: "[\(code)] \(message)")
} catch {
    // 其他错误
    showErrorAlert(message: error.localizedDescription)
}
```

### 2. 配置管理

将 AppKey、SID、PID 等配置信息集中管理：

```swift
struct DTKConfig {
    static let appKey = "your_app_key"
    static let taobaoSID = "your_sid"
    static let taobaoPID = "your_pid"
    static let timeout: TimeInterval = 30
}

let client = try DTKClientBuilder(appKey: DTKConfig.appKey)
    .timeout(DTKConfig.timeout)
    .build()
```

### 3. 响应验证

始终检查响应的 isSuccess 属性：

```swift
let response = try await client.taobao.convertByItemID(request)

if response.isSuccess {
    // 处理成功响应
    if let shortURL = response.shortURL {
        print("成功: \(shortURL)")
    }
} else {
    // 处理失败响应
    print("失败: 状态码 \(response.status)")
}
```

### 4. 异步操作

使用 Task 管理异步操作：

```swift
@State private var isLoading = false

func loadData() {
    isLoading = true
    
    Task {
        defer { isLoading = false }
        
        do {
            let response = try await client.taobao.searchGoods(request)
            // 更新 UI
        } catch {
            // 处理错误
        }
    }
}
```

### 5. 内存管理

避免在闭包中强引用 self：

```swift
Task { [weak self] in
    guard let self = self else { return }
    
    do {
        let response = try await self.client.taobao.convertByItemID(request)
        self.updateUI(with: response)
    } catch {
        self.handleError(error)
    }
}
```

### 6. 日志记录

在开发环境中记录请求和响应：

```swift
#if DEBUG
print("请求: \(request)")
#endif

let response = try await client.taobao.convertByItemID(request)

#if DEBUG
print("响应: \(response)")
#endif
```

### 7. 超时处理

根据网络环境调整超时时间：

```swift
// WiFi 环境
let wifiClient = try DTKClientBuilder(appKey: appKey)
    .timeout(30)
    .build()

// 移动网络环境
let cellularClient = try DTKClientBuilder(appKey: appKey)
    .timeout(60)
    .build()
```

## 总结

DTK Swift SDK 的示例项目提供了完整的功能演示和代码示例，帮助开发者快速上手。建议按照以下步骤学习：

1. 运行 iOS 示例应用，了解各个功能
2. 阅读示例代码，理解 API 调用方式
3. 参考常见场景，实现自己的业务逻辑
4. 遵循最佳实践，编写健壮的代码

如有问题，请参考 [API 文档](../DOCUMENTATION.md) 或联系技术支持。
