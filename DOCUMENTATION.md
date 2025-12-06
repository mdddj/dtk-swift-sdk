# DTK Swift SDK Documentation

This document provides an overview of the comprehensive DocC documentation added to the DTK Swift SDK.

## Documentation Coverage

### Core Module

#### DTKClient
- Complete class documentation with usage examples
- Documented all platform API accessors (taobao, jd, pinduoduo, douyin, vip, meituan, kaola, eleme)
- Each accessor includes description and usage example
- CustomStringConvertible implementation documented

#### DTKClientBuilder
- Builder pattern documentation with examples
- All builder methods documented with parameters and return values
- Validation logic explained
- Convenience initializers documented
- Default values clearly specified

#### DTKError
- All error cases documented with descriptions
- LocalizedError implementation with Chinese error messages
- Convenience methods for error creation
- Error properties (isRetryable, code, underlyingError) documented
- Equatable implementation explained

#### RetryPolicy
- Comprehensive documentation of retry mechanism
- Predefined policies (.default, .none, .aggressive, .conservative) documented
- Exponential backoff algorithm explained with examples
- Delay calculation method documented
- Custom policy creation documented

#### HTTPClient
- Internal HTTP client documentation
- GET and POST methods documented
- Retry mechanism implementation explained
- URL building and request execution documented

### Common Module

#### Protocols (DTKRequest, DTKResponse)
- Protocol documentation with usage examples
- Associated types explained
- Default implementations documented

#### CommonTypes
- HTTPMethod enum with usage examples
- TaobaoSignURLType with detailed descriptions of each case
- SortDirection for list queries
- JDEliteID with channel descriptions
- JDSortField with sorting options
- JDChainType for link format control
- OrderQueryType for order queries

#### URLEncoding
- String extension for URL encoding/decoding
- Dictionary extension for query string building
- URL extension for appending query parameters
- All methods include usage examples
- RFC 3986 compliance documented

### Platform APIs

#### Taobao Platform
- **TaobaoAPI**: All 7 API methods fully documented
  - convertByItemID: High commission conversion by item ID
  - convertByTKL: Conversion by Taobao command
  - batchConvert: Batch conversion
  - queryOrders: Order query
  - createTKL: Create Taobao command
  - parseItemID: Parse item ID from command/link
  - searchGoods: Search goods across network

- **TaobaoRequests**: All request types documented
  - ConvertByItemIDRequest
  - ConvertByTKLRequest
  - BatchConvertRequest
  - QueryOrdersRequest
  - CreateTKLRequest
  - ParseItemIDRequest
  - SearchGoodsRequest
  - Each includes builder methods with documentation

- **TaobaoResponses**: All response types documented
  - ConvertResponse
  - ConvertByTKLResponse
  - BatchConvertResponse
  - QueryOrdersResponse
  - CreateTKLResponse
  - ParseItemIDResponse
  - SearchGoodsResponse
  - GoodsDetail (comprehensive product information)

#### JD (JingDong) Platform
- **JDAPI**: All 5 API methods fully documented
  - convert: JD link conversion
  - jingfenGoods: Jingfen selected goods
  - goodsDetail: Product details
  - hotGoods: Hot selling products
  - queryOrders: Order query

- **JDRequests**: All request types documented
  - JDConvertRequest
  - JingfenGoodsRequest
  - JDGoodsDetailRequest
  - JDHotGoodsRequest
  - JDOrderQueryRequest
  - Each includes builder methods with documentation

- **JDResponses**: All response types documented (similar structure to Taobao)

#### Other Platforms
Similar comprehensive documentation exists for:
- **Pinduoduo (拼多多)**: Convert, goods detail, order query, authorization
- **Douyin (抖音)**: Goods, live, activity conversion, search, order query
- **Vip (唯品会)**: Convert, authorization, order query, search
- **Meituan (美团)**: Convert, order query
- **Kaola (考拉)**: Convert, goods list, search, order query
- **Eleme (饿了么)**: Convert, order query

## Documentation Features

### 1. DocC Compliance
All documentation follows Apple's DocC format:
- Triple-slash (`///`) comments for public APIs
- Markdown formatting for rich documentation
- Code examples in fenced code blocks
- Parameter and return value documentation
- Throws documentation for error cases

### 2. Chinese Language Support
- All documentation is in Chinese (中文)
- Error messages localized to Chinese
- User-friendly descriptions for Chinese developers

### 3. Usage Examples
Every public API includes practical usage examples:
```swift
let client = try DTKClientBuilder(appKey: "your-app-key").build()
let request = ConvertByItemIDRequest(sid: "sid", pid: "pid", numIID: "123456")
let response = try await client.taobao.convertByItemID(request)
```

### 4. Builder Pattern Documentation
All builder methods documented with:
- Parameter descriptions
- Return value (Self for chaining)
- Usage examples showing method chaining

### 5. Error Handling Documentation
- All error types explained
- Recovery suggestions provided
- Failure reasons documented
- Retry behavior documented

## Generating Documentation

### Using Xcode
1. Open the project in Xcode
2. Select Product > Build Documentation (⌃⌘D)
3. Documentation will appear in Xcode's Documentation Browser

### Using Swift-DocC
```bash
swift package generate-documentation
```

### Hosting Documentation
```bash
swift package --allow-writing-to-directory ./docs \
    generate-documentation --target DTKSwiftSDK \
    --output-path ./docs \
    --transform-for-static-hosting \
    --hosting-base-path DTKSwiftSDK
```

## Documentation Structure

```
DTKSwiftSDK/
├── Core/
│   ├── DTKClient - Main client class
│   ├── DTKClientBuilder - Builder pattern
│   ├── DTKError - Error types
│   ├── RetryPolicy - Retry mechanism
│   └── HTTPClient - HTTP layer
├── Common/
│   ├── Protocols - Request/Response protocols
│   ├── CommonTypes - Shared enums
│   └── URLEncoding - URL utilities
└── Platforms/
    ├── TaobaoAPI - Taobao platform
    ├── JDAPI - JD platform
    ├── PinduoduoAPI - Pinduoduo platform
    ├── DouyinAPI - Douyin platform
    ├── VipAPI - Vip platform
    ├── MeituanAPI - Meituan platform
    ├── KaolaAPI - Kaola platform
    └── ElemeAPI - Eleme platform
```

## Best Practices

### For SDK Users
1. Start with DTKClient and DTKClientBuilder documentation
2. Review platform-specific API documentation for your use case
3. Check error handling documentation for proper error management
4. Use code examples as templates for your implementation

### For SDK Contributors
1. Follow existing documentation patterns
2. Include usage examples for all public APIs
3. Document all parameters and return values
4. Explain error conditions and throws
5. Use Chinese for all user-facing documentation

## Quick Start Guide

### 1. Create a Client
```swift
let client = try DTKClientBuilder(appKey: "your-app-key")
    .timeout(30)
    .retryPolicy(.default)
    .build()
```

### 2. Make API Calls
```swift
// Taobao example
let request = ConvertByItemIDRequest(sid: "sid", pid: "pid", numIID: "123456")
let response = try await client.taobao.convertByItemID(request)

// JD example
let jdRequest = JDConvertRequest(materialID: "https://item.jd.com/123456.html", unionID: "1000000001")
let jdResponse = try await client.jd.convert(jdRequest)
```

### 3. Handle Errors
```swift
do {
    let response = try await client.taobao.convertByItemID(request)
    if response.isSuccess {
        print("Success: \(response.itemURL ?? "")")
    }
} catch let error as DTKError {
    print("Error: \(error.localizedDescription)")
    if let suggestion = error.recoverySuggestion {
        print("Suggestion: \(suggestion)")
    }
}
```

## Additional Resources

- **README.md**: Quick start and installation guide
- **Package.swift**: Package configuration and dependencies
- **Tests/**: Unit tests demonstrating API usage
- **Examples/**: (To be added) Sample applications

## Maintenance

This documentation should be updated whenever:
- New APIs are added
- Existing APIs are modified
- New platforms are supported
- Error handling changes
- Breaking changes are introduced

## Version

Documentation Version: 1.0.0
SDK Version: 1.0.0
Last Updated: 2024-12-06
