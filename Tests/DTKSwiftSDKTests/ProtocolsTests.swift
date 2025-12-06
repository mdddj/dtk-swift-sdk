import XCTest
@testable import DTKSwiftSDK

/// 测试请求和响应协议
final class ProtocolsTests: XCTestCase {
    
    // MARK: - Test Types
    
    /// 测试用的请求类型
    struct TestRequest: DTKRequest {
        typealias Response = TestResponse
        
        let path = "/api/test.ashx"
        let method = HTTPMethod.get
        
        let requiredParam: String
        var optionalParam: String?
    }
    
    /// 测试用的响应类型
    struct TestResponse: DTKResponse {
        let status: Int
        let data: String?
        let message: String?
    }
    
    /// 测试用的自定义成功判断响应类型
    struct CustomSuccessResponse: DTKResponse {
        let status: Int
        let code: Int
        
        var isSuccess: Bool {
            status == 200 && code == 0
        }
    }
    
    // MARK: - DTKRequest Tests
    
    /// 测试请求协议的基本属性
    func testRequestProtocolBasicProperties() {
        let request = TestRequest(requiredParam: "test")
        
        XCTAssertEqual(request.path, "/api/test.ashx")
        XCTAssertEqual(request.method, .get)
        XCTAssertEqual(request.requiredParam, "test")
        XCTAssertNil(request.optionalParam)
    }
    
    /// 测试请求协议的关联类型
    func testRequestProtocolAssociatedType() {
        let request = TestRequest(requiredParam: "test")
        
        // 验证关联类型是正确的
        XCTAssertTrue(type(of: request).Response.self == TestResponse.self)
    }
    
    /// 测试请求协议的 Encodable 支持
    func testRequestProtocolEncodable() throws {
        let request = TestRequest(requiredParam: "test", optionalParam: "optional")
        
        let encoder = JSONEncoder()
        let data = try encoder.encode(request)
        
        XCTAssertFalse(data.isEmpty)
        
        // 验证编码后的 JSON 包含必需参数
        let json = try JSONSerialization.jsonObject(with: data) as? [String: Any]
        XCTAssertNotNil(json)
        XCTAssertEqual(json?["requiredParam"] as? String, "test")
        XCTAssertEqual(json?["optionalParam"] as? String, "optional")
    }
    
    /// 测试请求协议只编码非 nil 的可选参数
    func testRequestProtocolOptionalParameterEncoding() throws {
        let request = TestRequest(requiredParam: "test")
        
        let encoder = JSONEncoder()
        let data = try encoder.encode(request)
        
        let json = try JSONSerialization.jsonObject(with: data) as? [String: Any]
        XCTAssertNotNil(json)
        XCTAssertEqual(json?["requiredParam"] as? String, "test")
        // optionalParam 应该不存在或为 null
        XCTAssertTrue(json?["optionalParam"] == nil || json?["optionalParam"] is NSNull)
    }
    
    // MARK: - DTKResponse Tests
    
    /// 测试响应协议的基本属性
    func testResponseProtocolBasicProperties() {
        let response = TestResponse(status: 200, data: "test data", message: "success")
        
        XCTAssertEqual(response.status, 200)
        XCTAssertEqual(response.data, "test data")
        XCTAssertEqual(response.message, "success")
    }
    
    /// 测试响应协议的默认成功判断
    func testResponseProtocolDefaultIsSuccess() {
        let successResponse = TestResponse(status: 200, data: nil, message: nil)
        XCTAssertTrue(successResponse.isSuccess)
        
        let failureResponse = TestResponse(status: 400, data: nil, message: nil)
        XCTAssertFalse(failureResponse.isSuccess)
        
        let errorResponse = TestResponse(status: 500, data: nil, message: nil)
        XCTAssertFalse(errorResponse.isSuccess)
    }
    
    /// 测试响应协议的自定义成功判断
    func testResponseProtocolCustomIsSuccess() {
        let successResponse = CustomSuccessResponse(status: 200, code: 0)
        XCTAssertTrue(successResponse.isSuccess)
        
        let failureResponse1 = CustomSuccessResponse(status: 200, code: 1)
        XCTAssertFalse(failureResponse1.isSuccess)
        
        let failureResponse2 = CustomSuccessResponse(status: 400, code: 0)
        XCTAssertFalse(failureResponse2.isSuccess)
    }
    
    /// 测试响应协议的 Decodable 支持
    func testResponseProtocolDecodable() throws {
        let json = """
        {
            "status": 200,
            "data": "test data",
            "message": "success"
        }
        """
        
        let data = json.data(using: .utf8)!
        let decoder = JSONDecoder()
        let response = try decoder.decode(TestResponse.self, from: data)
        
        XCTAssertEqual(response.status, 200)
        XCTAssertEqual(response.data, "test data")
        XCTAssertEqual(response.message, "success")
        XCTAssertTrue(response.isSuccess)
    }
    
    /// 测试响应协议处理缺失的可选字段
    func testResponseProtocolHandlesMissingOptionalFields() throws {
        let json = """
        {
            "status": 200
        }
        """
        
        let data = json.data(using: .utf8)!
        let decoder = JSONDecoder()
        let response = try decoder.decode(TestResponse.self, from: data)
        
        XCTAssertEqual(response.status, 200)
        XCTAssertNil(response.data)
        XCTAssertNil(response.message)
        XCTAssertTrue(response.isSuccess)
    }
    
    // MARK: - Integration Tests
    
    /// 测试请求和响应协议的集成
    func testRequestResponseIntegration() {
        _ = TestRequest(requiredParam: "test")
        
        // 验证请求的响应类型是正确的
        XCTAssertTrue(TestRequest.Response.self == TestResponse.self)
        
        // 创建一个响应
        let response = TestResponse(status: 200, data: "result", message: "ok")
        
        // 验证响应的类型安全性
        XCTAssertTrue(type(of: response) == TestRequest.Response.self)
        XCTAssertTrue(response.isSuccess)
    }
}
