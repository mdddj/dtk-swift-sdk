import XCTest
@testable import DTKSwiftSDK

/// Tests for Taobao response types
///
/// These tests verify that response types can be properly decoded from JSON
/// and that the CodingKeys mappings are correct.
final class TaobaoResponsesTests: XCTestCase {
    
    // MARK: - ConvertResponse Tests
    
    func testConvertResponseDecoding() throws {
        let json = """
        {
            "status": 200,
            "item_url": "https://s.click.taobao.com/xxx",
            "coupon_click_url": "https://uland.taobao.com/xxx",
            "shorturl": "https://m.tb.cn/xxx",
            "shorturl2": "https://m.tb.cn/yyy",
            "tkl": "淘口令内容",
            "tao_id": "123456789"
        }
        """
        
        let data = json.data(using: .utf8)!
        let response = try JSONDecoder().decode(ConvertResponse.self, from: data)
        
        XCTAssertEqual(response.status, 200)
        XCTAssertTrue(response.isSuccess)
        XCTAssertEqual(response.itemURL, "https://s.click.taobao.com/xxx")
        XCTAssertEqual(response.couponClickURL, "https://uland.taobao.com/xxx")
        XCTAssertEqual(response.shortURL, "https://m.tb.cn/xxx")
        XCTAssertEqual(response.shortURL2, "https://m.tb.cn/yyy")
        XCTAssertEqual(response.tkl, "淘口令内容")
        XCTAssertEqual(response.taoID, "123456789")
    }
    
    func testConvertResponseWithGoodsDetail() throws {
        let json = """
        {
            "status": 200,
            "item_url": "https://s.click.taobao.com/xxx",
            "tkl": "淘口令",
            "goods_detail": {
                "tao_id": "123456789",
                "title": "商品标题",
                "quanhou_jiage": "99.00",
                "tkrate3": "20.00"
            }
        }
        """
        
        let data = json.data(using: .utf8)!
        let response = try JSONDecoder().decode(ConvertResponse.self, from: data)
        
        XCTAssertEqual(response.status, 200)
        XCTAssertNotNil(response.goodsDetail)
        XCTAssertEqual(response.goodsDetail?.taoID, "123456789")
        XCTAssertEqual(response.goodsDetail?.title, "商品标题")
        XCTAssertEqual(response.goodsDetail?.quanhouJiage, "99.00")
        XCTAssertEqual(response.goodsDetail?.tkrate3, "20.00")
    }
    
    func testConvertResponseWithMissingFields() throws {
        let json = """
        {
            "status": 200
        }
        """
        
        let data = json.data(using: .utf8)!
        let response = try JSONDecoder().decode(ConvertResponse.self, from: data)
        
        XCTAssertEqual(response.status, 200)
        XCTAssertNil(response.itemURL)
        XCTAssertNil(response.tkl)
        XCTAssertNil(response.goodsDetail)
    }
    
    // MARK: - ConvertByTKLResponse Tests
    
    func testConvertByTKLResponseDecoding() throws {
        let json = """
        {
            "status": 200,
            "content": "转换后的文案",
            "tao_id": "123456789",
            "plat": "1",
            "plat2": "2",
            "is_youquan": "1",
            "title": "商品标题",
            "tao_title": "商品长标题",
            "quanhou_jiage": "99.00",
            "tkrate3": "20.00",
            "result_tkl": "新淘口令",
            "result_url": "https://s.click.taobao.com/xxx"
        }
        """
        
        let data = json.data(using: .utf8)!
        let response = try JSONDecoder().decode(ConvertByTKLResponse.self, from: data)
        
        XCTAssertEqual(response.status, 200)
        XCTAssertTrue(response.isSuccess)
        XCTAssertEqual(response.content, "转换后的文案")
        XCTAssertEqual(response.taoID, "123456789")
        XCTAssertEqual(response.plat, "1")
        XCTAssertEqual(response.plat2, "2")
        XCTAssertEqual(response.isYouquan, "1")
        XCTAssertEqual(response.title, "商品标题")
        XCTAssertEqual(response.taoTitle, "商品长标题")
        XCTAssertEqual(response.quanhouJiage, "99.00")
        XCTAssertEqual(response.tkrate3, "20.00")
        XCTAssertEqual(response.resultTKL, "新淘口令")
        XCTAssertEqual(response.resultURL, "https://s.click.taobao.com/xxx")
    }
    
    // MARK: - BatchConvertResponse Tests
    
    func testBatchConvertResponseDecoding() throws {
        let json = """
        {
            "status": 200,
            "data": [
                {
                    "relation_id": "rel1",
                    "item_url": "https://s.click.taobao.com/xxx",
                    "coupon_click_url": "https://uland.taobao.com/xxx",
                    "tkl": "淘口令1"
                },
                {
                    "relation_id": "rel2",
                    "item_url": "https://s.click.taobao.com/yyy",
                    "tkl": "淘口令2"
                }
            ]
        }
        """
        
        let data = json.data(using: .utf8)!
        let response = try JSONDecoder().decode(BatchConvertResponse.self, from: data)
        
        XCTAssertEqual(response.status, 200)
        XCTAssertTrue(response.isSuccess)
        XCTAssertNotNil(response.data)
        XCTAssertEqual(response.data?.count, 2)
        XCTAssertEqual(response.data?[0].relationID, "rel1")
        XCTAssertEqual(response.data?[0].itemURL, "https://s.click.taobao.com/xxx")
        XCTAssertEqual(response.data?[1].relationID, "rel2")
        XCTAssertEqual(response.data?[1].tkl, "淘口令2")
    }
    
    // MARK: - QueryOrdersResponse Tests
    
    func testQueryOrdersResponseDecoding() throws {
        let json = """
        {
            "status": 200,
            "data": {
                "has_next": true,
                "results": [
                    {
                        "trade_id": "123456",
                        "trade_parent_id": "789",
                        "num_iid": "987654321",
                        "item_title": "测试商品",
                        "item_num": 2,
                        "item_price": "100.00",
                        "alipay_total_price": "200.00",
                        "pub_share_pre_fee": "20.00",
                        "tk_status": 3,
                        "tk_create_time": "2024-01-01 10:00:00"
                    }
                ]
            }
        }
        """
        
        let data = json.data(using: .utf8)!
        let response = try JSONDecoder().decode(QueryOrdersResponse.self, from: data)
        
        XCTAssertEqual(response.status, 200)
        XCTAssertTrue(response.isSuccess)
        XCTAssertNotNil(response.data)
        XCTAssertEqual(response.data?.hasNext, true)
        XCTAssertNotNil(response.data?.results)
        XCTAssertEqual(response.data?.results?.count, 1)
        
        let order = response.data?.results?[0]
        XCTAssertEqual(order?.tradeID, "123456")
        XCTAssertEqual(order?.tradeParentID, "789")
        XCTAssertEqual(order?.numIID, "987654321")
        XCTAssertEqual(order?.itemTitle, "测试商品")
        XCTAssertEqual(order?.itemNum, 2)
        XCTAssertEqual(order?.itemPrice, "100.00")
        XCTAssertEqual(order?.alipayTotalPrice, "200.00")
        XCTAssertEqual(order?.pubSharePreFee, "20.00")
        XCTAssertEqual(order?.tkStatus, 3)
        XCTAssertEqual(order?.tkCreateTime, "2024-01-01 10:00:00")
    }
    
    // MARK: - CreateTKLResponse Tests
    
    func testCreateTKLResponseDecoding() throws {
        let json = """
        {
            "status": 200,
            "tkl": "新生成的淘口令",
            "model": "淘口令模型"
        }
        """
        
        let data = json.data(using: .utf8)!
        let response = try JSONDecoder().decode(CreateTKLResponse.self, from: data)
        
        XCTAssertEqual(response.status, 200)
        XCTAssertTrue(response.isSuccess)
        XCTAssertEqual(response.tkl, "新生成的淘口令")
        XCTAssertEqual(response.model, "淘口令模型")
    }
    
    // MARK: - ParseItemIDResponse Tests
    
    func testParseItemIDResponseDecoding() throws {
        let json = """
        {
            "status": 200,
            "num_iid": "987654321",
            "tao_id": "987654321",
            "title": "商品标题",
            "pic": "https://img.alicdn.com/xxx.jpg"
        }
        """
        
        let data = json.data(using: .utf8)!
        let response = try JSONDecoder().decode(ParseItemIDResponse.self, from: data)
        
        XCTAssertEqual(response.status, 200)
        XCTAssertTrue(response.isSuccess)
        XCTAssertEqual(response.numIID, "987654321")
        XCTAssertEqual(response.taoID, "987654321")
        XCTAssertEqual(response.title, "商品标题")
        XCTAssertEqual(response.pic, "https://img.alicdn.com/xxx.jpg")
    }
    
    // MARK: - SearchGoodsResponse Tests
    
    func testSearchGoodsResponseDecoding() throws {
        let json = """
        {
            "status": 200,
            "content": [
                {
                    "tao_id": "123456789",
                    "title": "商品1",
                    "pict_url": "https://img.alicdn.com/xxx.jpg",
                    "quanhou_jiage": "99.00",
                    "tkrate3": "20.00",
                    "volume": "1000",
                    "user_type": "1"
                },
                {
                    "tao_id": "987654321",
                    "title": "商品2",
                    "quanhou_jiage": "199.00",
                    "tkrate3": "15.00"
                }
            ]
        }
        """
        
        let data = json.data(using: .utf8)!
        let response = try JSONDecoder().decode(SearchGoodsResponse.self, from: data)
        
        XCTAssertEqual(response.status, 200)
        XCTAssertTrue(response.isSuccess)
        XCTAssertNotNil(response.content)
        XCTAssertEqual(response.content?.count, 2)
        
        let item1 = response.content?[0]
        XCTAssertEqual(item1?.taoID, "123456789")
        XCTAssertEqual(item1?.title, "商品1")
        XCTAssertEqual(item1?.pictURL, "https://img.alicdn.com/xxx.jpg")
        XCTAssertEqual(item1?.quanhouJiage, "99.00")
        XCTAssertEqual(item1?.tkrate3, "20.00")
        XCTAssertEqual(item1?.volume, "1000")
        XCTAssertEqual(item1?.userType, "1")
        
        let item2 = response.content?[1]
        XCTAssertEqual(item2?.taoID, "987654321")
        XCTAssertEqual(item2?.title, "商品2")
        XCTAssertEqual(item2?.quanhouJiage, "199.00")
    }
    
    // MARK: - GoodsDetail Tests
    
    func testGoodsDetailDecoding() throws {
        let json = """
        {
            "tao_id": "123456789",
            "title": "商品标题",
            "pict_url": "https://img.alicdn.com/xxx.jpg",
            "quanhou_jiage": "99.00",
            "tkrate3": "20.00",
            "tkfee3": "19.80",
            "volume": "1000",
            "user_type": "1",
            "shop_title": "店铺名称",
            "nick": "卖家昵称",
            "coupon_info_money": "10",
            "item_url": "https://s.click.taobao.com/xxx",
            "tkl": "淘口令"
        }
        """
        
        let data = json.data(using: .utf8)!
        let detail = try JSONDecoder().decode(GoodsDetail.self, from: data)
        
        XCTAssertEqual(detail.taoID, "123456789")
        XCTAssertEqual(detail.title, "商品标题")
        XCTAssertEqual(detail.pictURL, "https://img.alicdn.com/xxx.jpg")
        XCTAssertEqual(detail.quanhouJiage, "99.00")
        XCTAssertEqual(detail.tkrate3, "20.00")
        XCTAssertEqual(detail.tkfee3, "19.80")
        XCTAssertEqual(detail.volume, "1000")
        XCTAssertEqual(detail.userType, "1")
        XCTAssertEqual(detail.shopTitle, "店铺名称")
        XCTAssertEqual(detail.nick, "卖家昵称")
        XCTAssertEqual(detail.couponInfoMoney, "10")
        XCTAssertEqual(detail.itemURL, "https://s.click.taobao.com/xxx")
        XCTAssertEqual(detail.tkl, "淘口令")
    }
    
    // MARK: - Error Handling Tests
    
    func testResponseWithErrorStatus() throws {
        let json = """
        {
            "status": 400
        }
        """
        
        let data = json.data(using: .utf8)!
        let response = try JSONDecoder().decode(ConvertResponse.self, from: data)
        
        XCTAssertEqual(response.status, 400)
        XCTAssertFalse(response.isSuccess)
    }
    
    func testResponseWithInvalidJSON() {
        let json = """
        {
            "invalid": "json"
        }
        """
        
        let data = json.data(using: .utf8)!
        
        XCTAssertThrowsError(try JSONDecoder().decode(ConvertResponse.self, from: data)) { error in
            XCTAssertTrue(error is DecodingError)
        }
    }
}
