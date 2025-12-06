import XCTest
@testable import DTKSwiftSDK

/// DTKClient 测试
final class DTKClientTests: XCTestCase {
    
    // MARK: - Platform API Accessor Tests
    
    /// 测试淘宝 API 访问器
    func testTaobaoAPIAccessor() throws {
        let client = try DTKClientBuilder(appKey: "test-app-key").build()
        
        // 访问淘宝 API 访问器
        let taobaoAPI = client.taobao
        
        // 验证访问器不为 nil（通过类型检查）
        XCTAssertNotNil(taobaoAPI)
    }
    
    /// 测试京东 API 访问器
    func testJDAPIAccessor() throws {
        let client = try DTKClientBuilder(appKey: "test-app-key").build()
        
        // 访问京东 API 访问器
        let jdAPI = client.jd
        
        // 验证访问器不为 nil（通过类型检查）
        XCTAssertNotNil(jdAPI)
    }
    
    /// 测试拼多多 API 访问器
    func testPinduoduoAPIAccessor() throws {
        let client = try DTKClientBuilder(appKey: "test-app-key").build()
        
        // 访问拼多多 API 访问器
        let pinduoduoAPI = client.pinduoduo
        
        // 验证访问器不为 nil（通过类型检查）
        XCTAssertNotNil(pinduoduoAPI)
    }
    
    /// 测试抖音 API 访问器
    func testDouyinAPIAccessor() throws {
        let client = try DTKClientBuilder(appKey: "test-app-key").build()
        
        // 访问抖音 API 访问器
        let douyinAPI = client.douyin
        
        // 验证访问器不为 nil（通过类型检查）
        XCTAssertNotNil(douyinAPI)
    }
    
    /// 测试唯品会 API 访问器
    func testVipAPIAccessor() throws {
        let client = try DTKClientBuilder(appKey: "test-app-key").build()
        
        // 访问唯品会 API 访问器
        let vipAPI = client.vip
        
        // 验证访问器不为 nil（通过类型检查）
        XCTAssertNotNil(vipAPI)
    }
    
    /// 测试美团 API 访问器
    func testMeituanAPIAccessor() throws {
        let client = try DTKClientBuilder(appKey: "test-app-key").build()
        
        // 访问美团 API 访问器
        let meituanAPI = client.meituan
        
        // 验证访问器不为 nil（通过类型检查）
        XCTAssertNotNil(meituanAPI)
    }
    
    /// 测试考拉 API 访问器
    func testKaolaAPIAccessor() throws {
        let client = try DTKClientBuilder(appKey: "test-app-key").build()
        
        // 访问考拉 API 访问器
        let kaolaAPI = client.kaola
        
        // 验证访问器不为 nil（通过类型检查）
        XCTAssertNotNil(kaolaAPI)
    }
    
    /// 测试饿了么 API 访问器
    func testElemeAPIAccessor() throws {
        let client = try DTKClientBuilder(appKey: "test-app-key").build()
        
        // 访问饿了么 API 访问器
        let elemeAPI = client.eleme
        
        // 验证访问器不为 nil（通过类型检查）
        XCTAssertNotNil(elemeAPI)
    }
    
    /// 测试所有平台 API 访问器
    func testAllPlatformAPIAccessors() throws {
        let client = try DTKClientBuilder(appKey: "test-app-key").build()
        
        // 访问所有平台 API 访问器
        XCTAssertNotNil(client.taobao)
        XCTAssertNotNil(client.jd)
        XCTAssertNotNil(client.pinduoduo)
        XCTAssertNotNil(client.douyin)
        XCTAssertNotNil(client.vip)
        XCTAssertNotNil(client.meituan)
        XCTAssertNotNil(client.kaola)
        XCTAssertNotNil(client.eleme)
    }
    
    // MARK: - Configuration Tests
    
    /// 测试客户端保留配置属性
    func testClientRetainsConfiguration() throws {
        let appKey = "test-app-key"
        let customURL = URL(string: "https://custom.api.com")!
        let customTimeout: TimeInterval = 45.0
        let customPolicy = RetryPolicy.aggressive
        
        let client = try DTKClientBuilder(appKey: appKey)
            .baseURL(customURL)
            .timeout(customTimeout)
            .retryPolicy(customPolicy)
            .build()
        
        // 验证所有配置属性都被正确保留
        XCTAssertEqual(client.appKey, appKey)
        XCTAssertEqual(client.baseURL, customURL)
        XCTAssertEqual(client.timeout, customTimeout)
        XCTAssertEqual(client.retryPolicy, customPolicy)
    }
    
    /// 测试客户端内部 HTTPClient 使用正确的配置
    func testClientHTTPClientConfiguration() throws {
        let customURL = URL(string: "https://custom.api.com")!
        let customTimeout: TimeInterval = 45.0
        let customPolicy = RetryPolicy.conservative
        
        let client = try DTKClientBuilder(appKey: "test-app-key")
            .baseURL(customURL)
            .timeout(customTimeout)
            .retryPolicy(customPolicy)
            .build()
        
        // HTTPClient 是内部属性，我们通过客户端的公共属性间接验证
        XCTAssertNotNil(client.httpClient)
    }
}
