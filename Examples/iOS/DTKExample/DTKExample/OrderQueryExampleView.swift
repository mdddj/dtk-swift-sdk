//
//  OrderQueryExampleView.swift
//  DTKExample
//
//  Demonstrates order query functionality across platforms
//

import SwiftUI

struct OrderQueryExampleView: View {
    @State private var selectedPlatform: Platform = .taobao
    @State private var startDate: String = "2024-01-01"
    @State private var endDate: String = "2024-12-31"
    @State private var queryType: String = "1"
    @State private var isLoading: Bool = false
    @State private var orders: [MockOrder] = []
    @State private var showAlert: Bool = false
    @State private var alertMessage: String = ""
    
    enum Platform: String, CaseIterable {
        case taobao = "淘宝"
        case jd = "京东"
        case pinduoduo = "拼多多"
        case douyin = "抖音"
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    Text("订单查询示例")
                        .font(.title2)
                        .fontWeight(.bold)
                    Text("查询各平台的订单数据")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding(.horizontal)
                
                // Platform Selector
                VStack(alignment: .leading, spacing: 8) {
                    Text("选择平台")
                        .font(.headline)
                    
                    Picker("平台", selection: $selectedPlatform) {
                        ForEach(Platform.allCases, id: \.self) { platform in
                            Text(platform.rawValue).tag(platform)
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }
                .padding(.horizontal)
                
                // Input Section
                VStack(spacing: 16) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("开始日期")
                            .font(.headline)
                        TextField("YYYY-MM-DD", text: $startDate)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("结束日期")
                            .font(.headline)
                        TextField("YYYY-MM-DD", text: $endDate)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("查询类型")
                            .font(.headline)
                        Picker("查询类型", selection: $queryType) {
                            Text("订单时间").tag("1")
                            Text("完成时间").tag("2")
                            Text("更新时间").tag("3")
                        }
                        .pickerStyle(SegmentedPickerStyle())
                    }
                }
                .padding(.horizontal)
                
                // Query Button
                Button(action: queryOrders) {
                    HStack {
                        if isLoading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        } else {
                            Image(systemName: "doc.text.magnifyingglass")
                            Text("查询订单")
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
                .disabled(isLoading)
                .padding(.horizontal)
                
                // Results Section
                if !orders.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("订单列表 (\(orders.count) 个订单)")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        ForEach(orders) { order in
                            OrderCard(order: order)
                                .padding(.horizontal)
                        }
                    }
                }
                
                // Example Code
                VStack(alignment: .leading, spacing: 8) {
                    Text("示例代码 - \(selectedPlatform.rawValue)")
                        .font(.headline)
                    
                    Text(getExampleCode())
                        .font(.system(.caption, design: .monospaced))
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(8)
                }
                .padding(.horizontal)
                
                Spacer()
            }
            .padding(.vertical)
        }
        .navigationTitle("订单查询")
        .navigationBarTitleDisplayMode(.inline)
        .alert(isPresented: $showAlert) {
            Alert(
                title: Text("提示"),
                message: Text(alertMessage),
                dismissButton: .default(Text("确定"))
            )
        }
    }
    
    private func queryOrders() {
        isLoading = true
        orders = []
        
        // Simulate API call
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            isLoading = false
            
            // Mock data for demonstration
            orders = [
                MockOrder(
                    id: "ORDER001",
                    platform: selectedPlatform.rawValue,
                    productName: "示例商品 1",
                    orderAmount: 299.00,
                    commission: 29.90,
                    status: "已结算",
                    createTime: startDate
                ),
                MockOrder(
                    id: "ORDER002",
                    platform: selectedPlatform.rawValue,
                    productName: "示例商品 2",
                    orderAmount: 599.00,
                    commission: 59.90,
                    status: "已付款",
                    createTime: startDate
                ),
                MockOrder(
                    id: "ORDER003",
                    platform: selectedPlatform.rawValue,
                    productName: "示例商品 3",
                    orderAmount: 199.00,
                    commission: 19.90,
                    status: "已结算",
                    createTime: startDate
                )
            ]
            
            alertMessage = "查询完成！\n\n注意：这是模拟数据。在实际应用中，请配置真实的 AppKey 和授权信息。"
            showAlert = true
        }
        
        /*
         实际使用代码示例见 getExampleCode() 方法
         */
    }
    
    private func getExampleCode() -> String {
        switch selectedPlatform {
        case .taobao:
            return """
            // 淘宝订单查询
            let client = try DTKClientBuilder(appKey: "your_app_key")
                .build()
            
            let request = QueryOrdersRequest(
                queryType: .orderTime,
                startTime: "\(startDate)",
                endTime: "\(endDate)",
                pageNo: 1,
                pageSize: 20
            )
            
            let response = try await client.taobao.queryOrders(request)
            
            if response.isSuccess {
                for order in response.data ?? [] {
                    print("订单号: \\(order.tradeID ?? "")")
                    print("佣金: \\(order.pubShareFee ?? 0)")
                }
            }
            """
            
        case .jd:
            return """
            // 京东订单查询
            let client = try DTKClientBuilder(appKey: "your_app_key")
                .build()
            
            let request = JDOrderQueryRequest(
                pageIndex: 1,
                pageSize: 20,
                type: 1,
                startTime: "\(startDate)",
                endTime: "\(endDate)"
            )
            
            let response = try await client.jd.queryOrders(request)
            
            if response.isSuccess {
                for order in response.data ?? [] {
                    print("订单号: \\(order.orderID ?? "")")
                    print("佣金: \\(order.estimateCosPrice ?? 0)")
                }
            }
            """
            
        case .pinduoduo:
            return """
            // 拼多多订单查询
            let client = try DTKClientBuilder(appKey: "your_app_key")
                .build()
            
            let request = PinduoduoOrderQueryRequest(
                startTime: "\(startDate)",
                endTime: "\(endDate)",
                page: 1,
                pageSize: 20
            )
            
            let response = try await client.pinduoduo.queryOrders(request)
            
            if response.isSuccess {
                for order in response.data ?? [] {
                    print("订单号: \\(order.orderSN ?? "")")
                    print("佣金: \\(order.promotionAmount ?? 0)")
                }
            }
            """
            
        case .douyin:
            return """
            // 抖音订单查询
            let client = try DTKClientBuilder(appKey: "your_app_key")
                .build()
            
            let request = DouyinOrderQueryRequest(
                startTime: "\(startDate)",
                endTime: "\(endDate)",
                page: 1,
                pageSize: 20
            )
            
            let response = try await client.douyin.queryOrders(request)
            
            if response.isSuccess {
                for order in response.data ?? [] {
                    print("订单号: \\(order.orderID ?? "")")
                    print("佣金: \\(order.estimatedCommission ?? 0)")
                }
            }
            """
        }
    }
}

// Mock data model for demonstration
struct MockOrder: Identifiable {
    let id: String
    let platform: String
    let productName: String
    let orderAmount: Double
    let commission: Double
    let status: String
    let createTime: String
}

struct OrderCard: View {
    let order: MockOrder
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(order.platform)
                    .font(.caption)
                    .padding(4)
                    .background(Color.blue.opacity(0.2))
                    .cornerRadius(4)
                
                Spacer()
                
                Text(order.status)
                    .font(.caption)
                    .foregroundColor(order.status == "已结算" ? .green : .orange)
            }
            
            Text(order.productName)
                .font(.headline)
            
            Text("订单号: \(order.id)")
                .font(.caption)
                .foregroundColor(.gray)
            
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("订单金额: ¥\(String(format: "%.2f", order.orderAmount))")
                        .font(.subheadline)
                    Text("预估佣金: ¥\(String(format: "%.2f", order.commission))")
                        .font(.subheadline)
                        .foregroundColor(.green)
                }
                
                Spacer()
                
                Text(order.createTime)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(10)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}

struct OrderQueryExampleView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            OrderQueryExampleView()
        }
    }
}
