# 实现计划

## 任务列表

- [x] 1. 创建项目结构和核心模块
  - 创建 Swift Package 项目结构
  - 设置 Package.swift 配置文件，支持 iOS 13+、macOS 10.15+、watchOS 6+、tvOS 13+
  - 创建核心模块目录结构（Core、Platforms、Common）
  - _需求: 10.3_

- [x] 2. 实现错误类型系统
  - 创建 DTKError 枚举，包含所有错误类型
  - 实现 LocalizedError 协议，提供中文错误描述
  - 添加错误创建的便捷方法
  - _需求: 4.1, 4.2, 4.3, 4.4, 4.5_

- [ ]* 2.1 编写错误类型单元测试
  - 测试各种错误类型的创建
  - 测试错误信息的本地化
  - _需求: 4.1, 4.2, 4.3, 4.4_

- [x] 3. 实现重试策略
  - 创建 RetryPolicy 结构体
  - 实现默认重试策略和无重试策略
  - 实现指数退避算法
  - _需求: 15.1, 15.2, 15.3_

- [ ]* 3.1 编写重试策略属性测试
  - **属性 16: 临时错误自动重试**
  - **验证需求: 15.1**

- [ ]* 3.2 编写重试次数属性测试
  - **属性 17: 重试次数符合配置**
  - **验证需求: 15.2**

- [ ]* 3.3 编写指数退避属性测试
  - **属性 18: 重试延迟使用指数退避**
  - **验证需求: 15.3**

- [ ]* 3.4 编写重试上限属性测试
  - **属性 19: 达到重试上限返回错误**
  - **验证需求: 15.4**

- [ ]* 3.5 编写成功后不重试属性测试
  - **属性 20: 成功后不再重试**
  - **验证需求: 15.5**

- [x] 4. 实现 HTTP 客户端
  - 创建 HTTPClient 类，封装 URLSession
  - 实现 GET 和 POST 方法
  - 实现 URL 构建和参数编码
  - 实现请求执行和响应解析
  - 集成重试机制
  - _需求: 3.1, 3.2, 3.3, 3.4, 3.5, 15.1_

- [ ]* 4.1 编写 HTTP 客户端单元测试
  - 测试 URL 构建
  - 测试参数编码
  - 测试请求执行
  - _需求: 3.2, 3.3_

- [ ]* 4.2 编写异步操作属性测试
  - **属性 3: 异步操作正确完成**
  - **验证需求: 3.2**

- [ ]* 4.3 编写错误类型匹配属性测试
  - **属性 4: 错误类型匹配失败原因**
  - **验证需求: 3.3, 4.1, 4.2, 4.3, 4.4**

- [ ]* 4.4 编写任务取消属性测试
  - **属性 5: 任务取消正确处理**
  - **验证需求: 3.4**

- [ ]* 4.5 编写主线程不阻塞属性测试
  - **属性 6: 主线程不阻塞**
  - **验证需求: 3.5**

- [x] 5. 实现客户端构建器
  - 创建 DTKClientBuilder 类
  - 实现链式调用方法（baseURL、timeout、retryPolicy）
  - 实现 build() 方法，验证配置并创建客户端
  - 实现默认值设置
  - _需求: 1.1, 1.2, 1.3, 1.4, 14.1, 14.2_

- [ ]* 5.1 编写客户端构建器单元测试
  - 测试 Builder 模式的各种配置组合
  - 测试默认值的正确应用
  - 测试无效配置的错误处理
  - _需求: 1.1, 1.2, 1.3, 1.4, 1.5_

- [ ]* 5.2 编写客户端配置保留属性测试
  - **属性 1: 客户端创建保留配置**
  - **验证需求: 1.1, 1.2, 1.3**

- [ ]* 5.3 编写 Builder 链式调用属性测试
  - **属性 2: Builder 链式调用保留所有配置**
  - **验证需求: 1.4**

- [x] 6. 实现核心客户端
  - 创建 DTKClient 类
  - 实现内部 HTTPClient 管理
  - 实现平台 API 访问器（懒加载）
  - 添加配置属性（appKey、baseURL、timeout）
  - _需求: 1.1, 1.2, 1.3_

- [ ]* 6.1 编写核心客户端单元测试
  - 测试客户端创建
  - 测试配置属性访问
  - 测试平台 API 访问器
  - _需求: 1.1, 1.2, 1.3_

- [x] 7. 实现公共类型和枚举
  - 创建 HTTPMethod 枚举
  - 创建 TaobaoSignURLType 枚举
  - 创建 SortDirection 枚举
  - 创建 JDEliteID 枚举
  - 创建 JDSortField 枚举
  - 创建 OrderQueryType 枚举
  - 实现 Codable 协议
  - _需求: 2.1, 2.2_

- [ ]* 7.1 编写枚举类型单元测试
  - 测试枚举的编码和解码
  - 测试默认值
  - _需求: 2.2, 14.5_

- [x] 8. 实现请求和响应协议
  - 创建 DTKRequest 协议
  - 创建 DTKResponse 协议
  - 定义通用的请求和响应接口
  - _需求: 2.1, 2.3, 2.4_

- [x] 9. 实现 URL 编码工具
  - 创建 URL 编码扩展
  - 实现中文字符编码
  - 实现特殊字符转义
  - 实现 URL 解码
  - _需求: 13.1, 13.2, 13.3, 13.4, 13.5_

- [ ]* 9.1 编写 URL 编码属性测试
  - **属性 14: 中文和特殊字符正确编码**
  - **验证需求: 13.1, 13.2, 13.3, 13.4**

- [ ]* 9.2 编写 URL 解码属性测试
  - **属性 15: URL 编码内容正确解码**
  - **验证需求: 13.5**

- [x] 10. 实现淘宝平台 API - 请求类型
  - 创建 ConvertByItemIDRequest 结构体
  - 创建 ConvertByTKLRequest 结构体
  - 创建 BatchConvertRequest 结构体
  - 创建 QueryOrdersRequest 结构体
  - 创建 CreateTKLRequest 结构体
  - 创建 ParseItemIDRequest 结构体
  - 创建 SearchGoodsRequest 结构体
  - 实现 Builder 模式方法
  - 实现 Codable 协议
  - _需求: 5.1, 5.2, 5.3, 5.4, 5.5, 5.6, 5.7, 12.1, 12.2_

- [ ]* 10.1 编写淘宝请求 Builder 属性测试
  - **属性 12: 请求 Builder 链式调用保留参数**
  - **验证需求: 12.1**

- [ ]* 10.2 编写可选参数序列化属性测试
  - **属性 13: 可选参数正确序列化**
  - **验证需求: 12.2**

- [x] 11. 实现淘宝平台 API - 响应类型
  - 创建 ConvertResponse 结构体
  - 创建 ConvertByTKLResponse 结构体
  - 创建 BatchConvertResponse 结构体
  - 创建 QueryOrdersResponse 结构体
  - 创建 CreateTKLResponse 结构体
  - 创建 ParseItemIDResponse 结构体
  - 创建 SearchGoodsResponse 结构体
  - 创建 GoodsDetail 结构体
  - 实现 Codable 协议和 CodingKeys
  - _需求: 5.1, 5.2, 5.3, 5.4, 5.5, 5.6, 5.7_

- [ ]* 11.1 编写淘宝响应解析单元测试
  - 测试 JSON 到 Swift 对象的映射
  - 测试缺失字段的处理
  - 测试无效 JSON 的错误处理
  - _需求: 4.3_

- [x] 12. 实现淘宝平台 API - API 方法
  - 创建 TaobaoAPI 结构体
  - 实现 convertByItemID 方法
  - 实现 convertByTKL 方法（自动 URL 编码）
  - 实现 batchConvert 方法
  - 实现 queryOrders 方法
  - 实现 createTKL 方法
  - 实现 parseItemID 方法（自动 URL 编码）
  - 实现 searchGoods 方法（自动 URL 编码）
  - _需求: 5.1, 5.2, 5.3, 5.4, 5.5, 5.6, 5.7, 13.3, 13.4_

- [ ]* 12.1 编写淘宝 API 属性测试
  - **属性 7: 淘宝 API 返回有效响应**
  - **验证需求: 5.1, 5.2, 5.3, 5.4, 5.5, 5.6, 5.7**

- [x] 13. 实现京东平台 API - 请求类型
  - 创建 JDConvertRequest 结构体
  - 创建 JingfenGoodsRequest 结构体
  - 创建 JDGoodsDetailRequest 结构体
  - 创建 JDHotGoodsRequest 结构体
  - 创建 JDOrderQueryRequest 结构体
  - 实现 Builder 模式方法
  - 实现 Codable 协议
  - _需求: 6.1, 6.2, 6.3, 6.4, 6.5_

- [x] 14. 实现京东平台 API - 响应类型
  - 创建 JDConvertResponse 结构体
  - 创建 JingfenGoodsResponse 结构体
  - 创建 JDGoodsDetailResponse 结构体
  - 创建 JDHotGoodsResponse 结构体
  - 创建 JDOrderResponse 结构体
  - 实现 Codable 协议和 CodingKeys
  - _需求: 6.1, 6.2, 6.3, 6.4, 6.5_

- [x] 15. 实现京东平台 API - API 方法
  - 创建 JDAPI 结构体
  - 实现 convert 方法
  - 实现 jingfenGoods 方法
  - 实现 goodsDetail 方法
  - 实现 hotGoods 方法
  - 实现 queryOrders 方法
  - _需求: 6.1, 6.2, 6.3, 6.4, 6.5_

- [ ]* 15.1 编写京东 API 属性测试
  - **属性 8: 京东 API 返回有效响应**
  - **验证需求: 6.1, 6.2, 6.3, 6.4, 6.5**

- [x] 16. 实现拼多多平台 API - 请求类型
  - 创建 PinduoduoConvertRequest 结构体
  - 创建 PinduoduoGoodsDetailSimpleRequest 结构体
  - 创建 PinduoduoGoodsDetailFullRequest 结构体
  - 创建 PinduoduoOrderQueryRequest 结构体
  - 创建 PinduoduoAuthorizeRequest 结构体
  - 实现 Builder 模式方法
  - 实现 Codable 协议
  - _需求: 7.1, 7.2, 7.3, 7.4, 7.5_

- [x] 17. 实现拼多多平台 API - 响应类型
  - 创建 PinduoduoConvertResponse 结构体
  - 创建 PinduoduoGoodsDetailSimpleResponse 结构体
  - 创建 PinduoduoGoodsDetailFullResponse 结构体
  - 创建 PinduoduoOrderResponse 结构体
  - 创建 PinduoduoAuthorizeResponse 结构体
  - 实现 Codable 协议和 CodingKeys
  - _需求: 7.1, 7.2, 7.3, 7.4, 7.5_

- [x] 18. 实现拼多多平台 API - API 方法
  - 创建 PinduoduoAPI 结构体
  - 实现 convert 方法
  - 实现 goodsDetailSimple 方法
  - 实现 goodsDetailFull 方法
  - 实现 queryOrders 方法
  - 实现 authorize 方法
  - _需求: 7.1, 7.2, 7.3, 7.4, 7.5_

- [ ]* 18.1 编写拼多多 API 属性测试
  - **属性 9: 拼多多 API 返回有效响应**
  - **验证需求: 7.1, 7.2, 7.3, 7.4, 7.5**

- [x] 19. 实现抖音平台 API - 请求类型
  - 创建 DouyinGoodsConvertRequest 结构体
  - 创建 DouyinLiveConvertRequest 结构体
  - 创建 DouyinActivityConvertRequest 结构体
  - 创建 DouyinSearchGoodsRequest 结构体
  - 创建 DouyinGoodsDetailRequest 结构体
  - 创建 DouyinParseCommandRequest 结构体
  - 创建 DouyinOrderQueryRequest 结构体
  - 实现 Builder 模式方法
  - 实现 Codable 协议
  - _需求: 8.1, 8.2, 8.3, 8.4, 8.5, 8.6, 8.7_

- [x] 20. 实现抖音平台 API - 响应类型
  - 创建 DouyinGoodsConvertResponse 结构体
  - 创建 DouyinLiveConvertResponse 结构体
  - 创建 DouyinActivityConvertResponse 结构体
  - 创建 DouyinSearchGoodsResponse 结构体
  - 创建 DouyinGoodsDetailResponse 结构体
  - 创建 DouyinParseCommandResponse 结构体
  - 创建 DouyinOrderQueryResponse 结构体
  - 实现 Codable 协议和 CodingKeys
  - _需求: 8.1, 8.2, 8.3, 8.4, 8.5, 8.6, 8.7_

- [x] 21. 实现抖音平台 API - API 方法
  - 创建 DouyinAPI 结构体
  - 实现 convertGoods 方法
  - 实现 convertLive 方法
  - 实现 convertActivity 方法
  - 实现 searchGoods 方法
  - 实现 goodsDetail 方法
  - 实现 parseCommand 方法
  - 实现 queryOrders 方法
  - _需求: 8.1, 8.2, 8.3, 8.4, 8.5, 8.6, 8.7_

- [ ]* 21.1 编写抖音 API 属性测试
  - **属性 10: 抖音 API 返回有效响应**
  - **验证需求: 8.1, 8.2, 8.3, 8.4, 8.5, 8.6, 8.7**

- [x] 22. 实现唯品会平台 API
  - 创建请求类型（VipConvertRequest、VipAuthorizeRequest、VipOrderQueryRequest、VipSearchGoodsRequest）
  - 创建响应类型（VipConvertResponse、VipAuthorizeResponse、VipOrderResponse、VipSearchGoodsResponse）
  - 创建 VipAPI 结构体并实现 API 方法
  - _需求: 9.1_

- [x] 23. 实现美团平台 API
  - 创建请求类型（MeituanConvertRequest、MeituanOrderQueryRequest）
  - 创建响应类型（MeituanConvertResponse、MeituanOrderResponse）
  - 创建 MeituanAPI 结构体并实现 API 方法
  - _需求: 9.2_

- [x] 24. 实现考拉平台 API
  - 创建请求类型（KaolaConvertRequest、KaolaGoodsListRequest、KaolaSearchGoodsRequest、KaolaOrderQueryRequest）
  - 创建响应类型（KaolaConvertResponse、KaolaGoodsListResponse、KaolaSearchGoodsResponse、KaolaOrderResponse）
  - 创建 KaolaAPI 结构体并实现 API 方法
  - _需求: 9.3_

- [x] 25. 实现饿了么平台 API
  - 创建请求类型（ElemeConvertRequest、ElemeOrderQueryRequest）
  - 创建响应类型（ElemeConvertResponse、ElemeOrderResponse）
  - 创建 ElemeAPI 结构体并实现 API 方法
  - _需求: 9.4_

- [ ]* 25.1 编写其他平台 API 属性测试
  - **属性 11: 其他平台 API 返回有效响应**
  - **验证需求: 9.1, 9.2, 9.3, 9.4**

- [x] 26. 集成所有平台到核心客户端
  - 在 DTKClient 中添加所有平台 API 访问器
  - 实现懒加载机制
  - 确保所有平台 API 共享同一个 HTTPClient
  - _需求: 1.1, 9.5_

- [ ]* 26.1 编写平台集成测试
  - 测试所有平台 API 访问器
  - 测试平台切换
  - _需求: 9.5_

- [x] 27. 编写 README 文档
  - 添加项目简介和特性说明
  - 添加安装指南（Swift Package Manager）
  - 添加快速开始示例
  - 添加各平台的使用示例
  - 添加错误处理示例
  - 添加 API 参考链接
  - _需求: 11.1, 11.2, 11.5_

- [x] 28. 编写 API 文档注释
  - 为所有公共类型添加 DocC 注释
  - 为所有公共方法添加详细说明
  - 添加参数说明和返回值说明
  - 添加使用示例代码
  - _需求: 11.1, 11.3, 11.4_

- [x] 29. 创建示例项目
  - 创建 iOS 示例应用
  - 实现淘宝商品转链示例
  - 实现京东商品搜索示例
  - 实现订单查询示例
  - 添加错误处理演示
  - _需求: 11.2_

- [x] 30. 最终检查点 - 确保所有测试通过
  - 运行所有单元测试
  - 运行所有属性测试
  - 运行所有集成测试
  - 检查代码覆盖率
  - 验证在所有支持的平台上编译通过
  - 如有问题，请向用户询问
