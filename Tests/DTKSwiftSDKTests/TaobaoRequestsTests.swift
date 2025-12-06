import XCTest
@testable import DTKSwiftSDK

final class TaobaoRequestsTests: XCTestCase {
    
    // MARK: - ConvertByItemIDRequest Tests
    
    func testConvertByItemIDRequestBasic() {
        let request = ConvertByItemIDRequest(sid: "sid123", pid: "mm_123_456_789", numIID: "987654321")
        
        XCTAssertEqual(request.sid, "sid123")
        XCTAssertEqual(request.pid, "mm_123_456_789")
        XCTAssertEqual(request.numIID, "987654321")
        XCTAssertNil(request.relationID)
        XCTAssertNil(request.specialID)
        XCTAssertNil(request.signURL)
        XCTAssertEqual(request.path, "/api/open_gaoyongzhuanlian.ashx")
        XCTAssertEqual(request.method, .get)
    }
    
    func testConvertByItemIDRequestWithBuilder() {
        let request = ConvertByItemIDRequest(sid: "sid123", pid: "mm_123_456_789", numIID: "987654321")
            .relationID("rel123")
            .specialID("spec456")
            .signURL(.withFullDetail)
        
        XCTAssertEqual(request.relationID, "rel123")
        XCTAssertEqual(request.specialID, "spec456")
        XCTAssertEqual(request.signURL, .withFullDetail)
    }
    
    func testConvertByItemIDRequestCodable() throws {
        let request = ConvertByItemIDRequest(sid: "sid123", pid: "mm_123_456_789", numIID: "987654321")
            .relationID("rel123")
            .signURL(.withFullDetail)
        
        let encoder = JSONEncoder()
        let data = try encoder.encode(request)
        let json = try JSONSerialization.jsonObject(with: data) as? [String: Any]
        
        XCTAssertNotNil(json)
        XCTAssertEqual(json?["sid"] as? String, "sid123")
        XCTAssertEqual(json?["pid"] as? String, "mm_123_456_789")
        XCTAssertEqual(json?["num_iid"] as? String, "987654321")
        XCTAssertEqual(json?["relation_id"] as? String, "rel123")
        XCTAssertEqual(json?["signurl"] as? Int, 5)
    }
    
    func testConvertByItemIDRequestOptionalFieldsNotSerialized() throws {
        let request = ConvertByItemIDRequest(sid: "sid", pid: "pid", numIID: "num_iid")
        
        let encoder = JSONEncoder()
        let data = try encoder.encode(request)
        let jsonString = String(data: data, encoding: .utf8)!
        
        XCTAssertFalse(jsonString.contains("relation_id"))
        XCTAssertFalse(jsonString.contains("special_id"))
        XCTAssertFalse(jsonString.contains("signurl"))
    }
    
    // MARK: - ConvertByTKLRequest Tests
    
    func testConvertByTKLRequestBasic() {
        let request = ConvertByTKLRequest(sid: "sid123", pid: "mm_123_456_789", tkl: "淘口令内容")
        
        XCTAssertEqual(request.sid, "sid123")
        XCTAssertEqual(request.pid, "mm_123_456_789")
        XCTAssertEqual(request.tkl, "淘口令内容")
        XCTAssertNil(request.relationID)
        XCTAssertNil(request.unionID)
        XCTAssertEqual(request.path, "/api/open_gaoyongzhuanlian.ashx")
        XCTAssertEqual(request.method, .get)
    }
    
    func testConvertByTKLRequestWithBuilder() {
        let request = ConvertByTKLRequest(sid: "sid123", pid: "mm_123_456_789", tkl: "淘口令内容")
            .relationID("rel123")
            .unionID("union456")
            .positionID("pos789")
            .customParameters("{\"key\":\"value\"}")
            .chanTag("tag123")
            .customerID("cust456")
        
        XCTAssertEqual(request.relationID, "rel123")
        XCTAssertEqual(request.unionID, "union456")
        XCTAssertEqual(request.positionID, "pos789")
        XCTAssertEqual(request.customParameters, "{\"key\":\"value\"}")
        XCTAssertEqual(request.chanTag, "tag123")
        XCTAssertEqual(request.customerID, "cust456")
    }
    
    // MARK: - BatchConvertRequest Tests
    
    func testBatchConvertRequestBasic() {
        let request = BatchConvertRequest(sid: "sid123", pid: "mm_123_456_789", numIID: "987654321")
        
        XCTAssertEqual(request.sid, "sid123")
        XCTAssertEqual(request.pid, "mm_123_456_789")
        XCTAssertEqual(request.numIID, "987654321")
        XCTAssertNil(request.relationIDs)
        XCTAssertNil(request.signURL)
    }
    
    func testBatchConvertRequestWithBuilder() {
        let request = BatchConvertRequest(sid: "sid123", pid: "mm_123_456_789", numIID: "987654321")
            .relationIDs("rel1,rel2,rel3")
            .signURL(.withSimpleDetail)
        
        XCTAssertEqual(request.relationIDs, "rel1,rel2,rel3")
        XCTAssertEqual(request.signURL, .withSimpleDetail)
    }
    
    // MARK: - QueryOrdersRequest Tests
    
    func testQueryOrdersRequestBasic() {
        let request = QueryOrdersRequest(sid: "sid123", startTime: "2024-01-01 00:00:00")
        
        XCTAssertEqual(request.sid, "sid123")
        XCTAssertEqual(request.startTime, "2024-01-01 00:00:00")
        XCTAssertNil(request.endTime)
        XCTAssertNil(request.queryType)
        XCTAssertEqual(request.path, "/api/open_dingdanchaxun.ashx")
        XCTAssertEqual(request.method, .get)
    }
    
    func testQueryOrdersRequestWithBuilder() {
        let request = QueryOrdersRequest(sid: "sid123", startTime: "2024-01-01 00:00:00")
            .endTime("2024-01-31 23:59:59")
            .queryType(.orderTime)
            .tkStatus(3)
            .pageNo(1)
            .pageSize(20)
            .relationID("rel123")
            .specialID("spec456")
        
        XCTAssertEqual(request.endTime, "2024-01-31 23:59:59")
        XCTAssertEqual(request.queryType, .orderTime)
        XCTAssertEqual(request.tkStatus, 3)
        XCTAssertEqual(request.pageNo, 1)
        XCTAssertEqual(request.pageSize, 20)
        XCTAssertEqual(request.relationID, "rel123")
        XCTAssertEqual(request.specialID, "spec456")
    }
    
    // MARK: - CreateTKLRequest Tests
    
    func testCreateTKLRequestBasic() {
        let request = CreateTKLRequest(sid: "sid123", pid: "mm_123_456_789")
        
        XCTAssertEqual(request.sid, "sid123")
        XCTAssertEqual(request.pid, "mm_123_456_789")
        XCTAssertNil(request.numIID)
        XCTAssertNil(request.url)
        XCTAssertNil(request.text)
        XCTAssertEqual(request.path, "/api/open_chuangkouling.ashx")
        XCTAssertEqual(request.method, .get)
    }
    
    func testCreateTKLRequestWithBuilder() {
        let request = CreateTKLRequest(sid: "sid123", pid: "mm_123_456_789")
            .numIID("987654321")
            .url("https://example.com")
            .text("推荐好物")
            .logo("https://example.com/logo.png")
            .relationID("rel123")
        
        XCTAssertEqual(request.numIID, "987654321")
        XCTAssertEqual(request.url, "https://example.com")
        XCTAssertEqual(request.text, "推荐好物")
        XCTAssertEqual(request.logo, "https://example.com/logo.png")
        XCTAssertEqual(request.relationID, "rel123")
    }
    
    // MARK: - ParseItemIDRequest Tests
    
    func testParseItemIDRequestBasic() {
        let request = ParseItemIDRequest(content: "https://item.taobao.com/item.htm?id=123456")
        
        XCTAssertEqual(request.content, "https://item.taobao.com/item.htm?id=123456")
        XCTAssertEqual(request.path, "/api/open_jieximokuai.ashx")
        XCTAssertEqual(request.method, .get)
    }
    
    // MARK: - SearchGoodsRequest Tests
    
    func testSearchGoodsRequestBasic() {
        let request = SearchGoodsRequest(sid: "sid123", pid: "mm_123_456_789")
        
        XCTAssertEqual(request.sid, "sid123")
        XCTAssertEqual(request.pid, "mm_123_456_789")
        XCTAssertNil(request.q)
        XCTAssertNil(request.page)
        XCTAssertEqual(request.path, "/api/open_shangpinsousuo.ashx")
        XCTAssertEqual(request.method, .get)
    }
    
    func testSearchGoodsRequestWithBuilder() {
        let request = SearchGoodsRequest(sid: "sid123", pid: "mm_123_456_789")
            .keyword("内存条")
            .page(1)
            .pageSize(20)
            .sort("sale_num_desc")
            .withCoupon()
            .tmallOnly()
            .overseasOnly()
            .location("北京")
            .commissionRateRange(start: 20, end: 50)
            .priceRange(start: 100.0, end: 200.0)
            .filter(2)
            .category("cat123")
        
        XCTAssertEqual(request.q, "内存条")
        XCTAssertEqual(request.page, 1)
        XCTAssertEqual(request.pageSize, 20)
        XCTAssertEqual(request.sort, "sale_num_desc")
        XCTAssertEqual(request.youquan, "1")
        XCTAssertEqual(request.tj, "tmall")
        XCTAssertEqual(request.haiwai, "1")
        XCTAssertEqual(request.itemloc, "北京")
        XCTAssertEqual(request.startTKRate, "20")
        XCTAssertEqual(request.endTKRate, "50")
        XCTAssertEqual(request.startPrice, "100.0")
        XCTAssertEqual(request.endPrice, "200.0")
        XCTAssertEqual(request.filterType, "2")
        XCTAssertEqual(request.cat, "cat123")
    }
    
    // MARK: - Builder Pattern Chain Tests
    
    func testBuilderPatternChainRetainsAllParameters() {
        // Test that chaining multiple builder methods retains all parameters
        let request = ConvertByItemIDRequest(sid: "sid", pid: "pid", numIID: "num")
            .relationID("rel1")
            .specialID("spec1")
            .signURL(.official)
        
        XCTAssertEqual(request.sid, "sid")
        XCTAssertEqual(request.pid, "pid")
        XCTAssertEqual(request.numIID, "num")
        XCTAssertEqual(request.relationID, "rel1")
        XCTAssertEqual(request.specialID, "spec1")
        XCTAssertEqual(request.signURL, .official)
    }
    
    func testBuilderPatternAllowsPartialConfiguration() {
        // Test that we can configure only some optional parameters
        let request1 = ConvertByItemIDRequest(sid: "sid", pid: "pid", numIID: "num")
            .relationID("rel1")
        
        XCTAssertEqual(request1.relationID, "rel1")
        XCTAssertNil(request1.specialID)
        XCTAssertNil(request1.signURL)
        
        let request2 = ConvertByItemIDRequest(sid: "sid", pid: "pid", numIID: "num")
            .signURL(.withFullDetail)
        
        XCTAssertNil(request2.relationID)
        XCTAssertNil(request2.specialID)
        XCTAssertEqual(request2.signURL, .withFullDetail)
    }
}
