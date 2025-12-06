import XCTest
@testable import DTKSwiftSDK

/// URL 编码功能测试
///
/// 测试 URL 编码和解码功能，确保正确处理中文字符和特殊字符
final class URLEncodingTests: XCTestCase {
    
    // MARK: - String URL Encoding Tests
    
    /// 测试中文字符的 URL 编码
    func testChineseCharacterEncoding() {
        let text = "你好世界"
        let encoded = text.urlEncoded
        
        // 验证编码后的字符串包含百分号编码
        XCTAssertTrue(encoded.contains("%"))
        XCTAssertNotEqual(encoded, text)
        
        // 验证可以正确解码回原文
        let decoded = encoded.urlDecoded
        XCTAssertEqual(decoded, text)
    }
    
    /// 测试空格和特殊字符的编码
    func testSpecialCharacterEncoding() {
        let text = "hello world!"
        let encoded = text.urlEncoded
        
        // 空格应该被编码为 %20
        XCTAssertTrue(encoded.contains("%20"))
        // 感叹号应该被编码
        XCTAssertTrue(encoded.contains("%21"))
        
        // 验证可以正确解码
        let decoded = encoded.urlDecoded
        XCTAssertEqual(decoded, text)
    }
    
    /// 测试混合中英文和特殊字符的编码
    func testMixedContentEncoding() {
        let text = "商品名称: iPhone 15 Pro"
        let encoded = text.urlEncoded
        
        // 验证编码后包含百分号
        XCTAssertTrue(encoded.contains("%"))
        
        // 验证字母和数字未被编码
        XCTAssertTrue(encoded.contains("iPhone"))
        XCTAssertTrue(encoded.contains("15"))
        XCTAssertTrue(encoded.contains("Pro"))
        
        // 验证可以正确解码
        let decoded = encoded.urlDecoded
        XCTAssertEqual(decoded, text)
    }
    
    /// 测试允许的字符不被编码
    func testUnreservedCharactersNotEncoded() {
        let text = "abc-123_test.file~name"
        let encoded = text.urlEncoded
        
        // RFC 3986 unreserved characters 不应该被编码
        XCTAssertEqual(encoded, text)
    }
    
    /// 测试空字符串编码
    func testEmptyStringEncoding() {
        let text = ""
        let encoded = text.urlEncoded
        XCTAssertEqual(encoded, "")
        
        let decoded = encoded.urlDecoded
        XCTAssertEqual(decoded, "")
    }
    
    /// 测试淘口令编码
    func testTKLEncoding() {
        let tkl = "￥abc123￥"
        let encoded = tkl.urlEncodedForTKL
        
        // 货币符号应该被编码
        XCTAssertTrue(encoded.contains("%"))
        // 字母和数字不应该被编码
        XCTAssertTrue(encoded.contains("abc123"))
        
        // 验证可以解码
        let decoded = encoded.urlDecoded
        XCTAssertEqual(decoded, tkl)
    }
    
    // MARK: - URL Decoding Tests
    
    /// 测试已编码字符串的解码
    func testURLDecoding() {
        let encoded = "%E4%BD%A0%E5%A5%BD"
        let decoded = encoded.urlDecoded
        XCTAssertEqual(decoded, "你好")
    }
    
    /// 测试部分编码字符串的解码
    func testPartiallyEncodedDecoding() {
        let encoded = "hello%20world"
        let decoded = encoded.urlDecoded
        XCTAssertEqual(decoded, "hello world")
    }
    
    /// 测试未编码字符串的解码（应该返回原字符串）
    func testNonEncodedDecoding() {
        let text = "hello"
        let decoded = text.urlDecoded
        XCTAssertEqual(decoded, text)
    }
    
    // MARK: - Dictionary Query String Tests
    
    /// 测试字典转查询字符串
    func testDictionaryToQueryString() {
        let params = [
            "keyword": "手机",
            "page": "1",
            "sort": "price"
        ]
        
        let queryString = params.urlQueryString
        
        // 验证包含所有参数
        XCTAssertTrue(queryString.contains("keyword="))
        XCTAssertTrue(queryString.contains("page=1"))
        XCTAssertTrue(queryString.contains("sort=price"))
        
        // 验证中文被编码
        XCTAssertTrue(queryString.contains("%"))
        
        // 验证参数用 & 分隔
        XCTAssertTrue(queryString.contains("&"))
    }
    
    /// 测试空字典转查询字符串
    func testEmptyDictionaryToQueryString() {
        let params: [String: String] = [:]
        let queryString = params.urlQueryString
        XCTAssertEqual(queryString, "")
    }
    
    /// 测试单个参数的字典
    func testSingleParameterQueryString() {
        let params = ["key": "value"]
        let queryString = params.urlQueryString
        XCTAssertEqual(queryString, "key=value")
    }
    
    /// 测试参数值包含特殊字符
    func testQueryStringWithSpecialCharacters() {
        let params = [
            "url": "https://example.com/path?query=1",
            "text": "hello world!"
        ]
        
        let queryString = params.urlQueryString
        
        // 验证特殊字符被编码
        XCTAssertTrue(queryString.contains("%"))
        XCTAssertFalse(queryString.contains("https://"))
        XCTAssertFalse(queryString.contains(" "))
    }
    
    // MARK: - URL Extension Tests
    
    /// 测试向 URL 添加查询参数
    func testAppendingQueryParameters() throws {
        let baseURL = try XCTUnwrap(URL(string: "https://api.example.com/search"))
        let params = ["keyword": "手机", "page": "1"]
        
        let urlWithParams = baseURL.appendingQueryParameters(params)
        
        // 验证 URL 包含查询参数
        let urlString = urlWithParams.absoluteString
        XCTAssertTrue(urlString.contains("?"))
        XCTAssertTrue(urlString.contains("keyword="))
        XCTAssertTrue(urlString.contains("page=1"))
    }
    
    /// 测试向已有查询参数的 URL 添加参数
    func testAppendingToExistingQueryParameters() throws {
        let baseURL = try XCTUnwrap(URL(string: "https://api.example.com/search?existing=value"))
        let params = ["new": "param"]
        
        let urlWithParams = baseURL.appendingQueryParameters(params)
        
        // 验证保留了原有参数
        let urlString = urlWithParams.absoluteString
        XCTAssertTrue(urlString.contains("existing=value"))
        XCTAssertTrue(urlString.contains("new=param"))
    }
    
    /// 测试添加空参数字典
    func testAppendingEmptyParameters() throws {
        let baseURL = try XCTUnwrap(URL(string: "https://api.example.com/search"))
        let params: [String: String] = [:]
        
        let urlWithParams = baseURL.appendingQueryParameters(params)
        
        // URL 应该保持不变
        XCTAssertEqual(urlWithParams, baseURL)
    }
    
    // MARK: - Round Trip Tests
    
    /// 测试编码解码往返
    func testEncodingDecodingRoundTrip() {
        let testStrings = [
            "你好世界",
            "Hello World!",
            "商品: iPhone 15 Pro",
            "价格: ￥9999",
            "test@example.com",
            "path/to/resource",
            "query=value&another=test"
        ]
        
        for original in testStrings {
            let encoded = original.urlEncoded
            let decoded = encoded.urlDecoded
            XCTAssertEqual(decoded, original, "Round trip failed for: \(original)")
        }
    }
}
