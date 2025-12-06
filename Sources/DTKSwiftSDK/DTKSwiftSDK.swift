// DTK Swift SDK
// Main module file

/// DTK Swift SDK 版本号
public let DTKSwiftSDKVersion = "1.0.0"

/// DTK Swift SDK
///
/// 一个为 Apple 平台提供的多平台电商 API 客户端库。
///
/// ## 特性
/// - 类型安全的 API 调用
/// - 基于 Swift async/await 的异步编程
/// - 内置重试机制
/// - Builder 模式构建请求
/// - 支持多个电商平台
///
/// ## 使用示例
/// ```swift
/// let client = try DTKClientBuilder(appKey: "your-app-key")
///     .timeout(30)
///     .build()
///
/// let request = ConvertByItemIDRequest(
///     sid: "your-sid",
///     pid: "your-pid",
///     numIID: "item-id"
/// )
///
/// let response = try await client.taobao.convertByItemID(request)
/// ```
public struct DTKSwiftSDK {
    /// SDK 版本号
    public static let version = DTKSwiftSDKVersion
}
