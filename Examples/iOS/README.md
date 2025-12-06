# DTK Swift SDK iOS 示例应用

这是一个完整的 iOS 示例应用，演示了如何使用 DTK Swift SDK 的各种功能。

## 功能演示

### 1. 淘宝商品转链 (TaobaoExampleView)
- 演示如何使用淘宝 API 进行商品转链
- 展示如何构建请求对象
- 展示如何处理响应数据
- 包含完整的输入验证和错误处理

### 2. 京东商品搜索 (JDExampleView)
- 演示如何使用京东 API 搜索商品
- 展示如何使用分页参数
- 展示如何展示商品列表
- 包含商品卡片 UI 组件

### 3. 订单查询 (OrderQueryExampleView)
- 演示如何查询多个平台的订单
- 支持淘宝、京东、拼多多、抖音四个平台
- 展示如何使用日期范围查询
- 展示如何处理订单列表数据

### 4. 错误处理演示 (ErrorHandlingExampleView)
- 演示所有可能的错误类型
- 展示如何使用 do-catch 捕获错误
- 展示如何根据错误类型提供不同的处理
- 包含错误处理最佳实践

## 项目结构

```
DTKExample/
├── DTKExampleApp.swift              # 应用入口
├── ContentView.swift                # 主导航视图
├── TaobaoExampleView.swift          # 淘宝转链示例
├── JDExampleView.swift              # 京东搜索示例
├── OrderQueryExampleView.swift      # 订单查询示例
├── ErrorHandlingExampleView.swift   # 错误处理示例
└── Assets.xcassets/                 # 资源文件
```

## 如何运行

### 前提条件
- Xcode 14.0 或更高版本
- iOS 13.0 或更高版本
- macOS 12.0 或更高版本（用于开发）

### 步骤

1. 打开 Xcode 项目：
```bash
cd Examples/iOS/DTKExample
open DTKExample.xcodeproj
```

2. 在 Xcode 中选择目标设备（模拟器或真机）

3. 点击运行按钮或按 `Cmd + R`

## 集成 DTK SDK

### 使用本地 SDK

如果你想在示例应用中使用本地的 DTK SDK（而不是模拟数据），需要进行以下配置：

1. 在 Xcode 中打开项目设置
2. 选择 "DTKExample" target
3. 切换到 "General" 标签
4. 在 "Frameworks, Libraries, and Embedded Content" 部分点击 "+"
5. 选择 "Add Other..." -> "Add Package Dependency..."
6. 选择本地的 DTK Swift SDK 路径

### 使用真实 API

示例应用默认使用模拟数据。要使用真实的 API：

1. 获取你的 DTK AppKey
2. 在各个示例视图中找到注释掉的实际使用代码
3. 取消注释并替换为你的真实凭证
4. 注释掉模拟数据代码

例如，在 `TaobaoExampleView.swift` 中：

```swift
// 注释掉模拟代码
/*
DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
    // ... 模拟代码
}
*/

// 取消注释真实代码
Task {
    do {
        let client = try DTKClientBuilder(appKey: "your_real_app_key")
            .timeout(30)
            .build()
        
        let request = ConvertByItemIDRequest(
            sid: sid,
            pid: pid,
            numIID: itemID
        )
        
        let response = try await client.taobao.convertByItemID(request)
        
        if response.isSuccess {
            result = """
            转链成功！
            
            商品链接: \(response.itemURL ?? "")
            优惠券链接: \(response.couponClickURL ?? "")
            短链接: \(response.shortURL ?? "")
            淘口令: \(response.tkl ?? "")
            """
        }
    } catch {
        alertMessage = "错误: \(error.localizedDescription)"
        showAlert = true
    }
    isLoading = false
}
```

## 学习要点

### 1. 客户端创建
```swift
let client = try DTKClientBuilder(appKey: "your_app_key")
    .timeout(30)
    .retryPolicy(.default)
    .build()
```

### 2. 构建请求
```swift
let request = ConvertByItemIDRequest(
    sid: "your_sid",
    pid: "your_pid",
    numIID: "123456789"
)
```

### 3. 发起异步请求
```swift
let response = try await client.taobao.convertByItemID(request)
```

### 4. 处理响应
```swift
if response.isSuccess {
    // 处理成功响应
    print(response.shortURL ?? "")
} else {
    // 处理失败响应
    print("错误码: \(response.status)")
}
```

### 5. 错误处理
```swift
do {
    let response = try await client.taobao.convertByItemID(request)
} catch DTKError.networkError(let error) {
    print("网络错误: \(error.localizedDescription)")
} catch DTKError.apiError(let code, let message, _, _) {
    print("API 错误 [\(code)]: \(message)")
} catch {
    print("其他错误: \(error.localizedDescription)")
}
```

## UI 组件

示例应用使用 SwiftUI 构建，包含以下可复用组件：

- **ProductCard**: 商品卡片组件，展示商品信息
- **OrderCard**: 订单卡片组件，展示订单信息
- **BestPracticeItem**: 最佳实践列表项组件

## 注意事项

1. **模拟数据**: 默认情况下，所有示例都使用模拟数据，不会发起真实的网络请求
2. **真实凭证**: 使用真实 API 时，请妥善保管你的 AppKey、SID、PID 等凭证
3. **错误处理**: 示例展示了完整的错误处理流程，建议在生产环境中采用类似的方式
4. **UI 适配**: 示例 UI 支持 iPhone 和 iPad，支持横屏和竖屏

## 扩展示例

你可以基于这些示例扩展更多功能：

- 添加商品收藏功能
- 添加订单统计图表
- 添加多账号管理
- 添加数据缓存
- 添加离线模式

## 技术支持

如有问题，请参考：
- [DTK Swift SDK 文档](../../DOCUMENTATION.md)
- [DTK Swift SDK README](../../README.md)
- [DTK API 官方文档](https://www.dataoke.com/kfpt/api-d.html)

## 许可证

本示例应用与 DTK Swift SDK 使用相同的许可证。
