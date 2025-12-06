//
//  JDExampleView.swift
//  DTKExample
//
//  Demonstrates JD product search functionality
//

import SwiftUI

struct JDExampleView: View {
    @State private var keyword: String = "手机"
    @State private var pageIndex: String = "1"
    @State private var pageSize: String = "20"
    @State private var isLoading: Bool = false
    @State private var results: [MockJDProduct] = []
    @State private var showAlert: Bool = false
    @State private var alertMessage: String = ""
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    Text("京东商品搜索示例")
                        .font(.title2)
                        .fontWeight(.bold)
                    Text("输入关键词搜索京东精选商品")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding(.horizontal)
                
                // Input Section
                VStack(spacing: 16) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("搜索关键词")
                            .font(.headline)
                        TextField("请输入关键词", text: $keyword)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                    }
                    
                    HStack(spacing: 16) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("页码")
                                .font(.headline)
                            TextField("页码", text: $pageIndex)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .keyboardType(.numberPad)
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("每页数量")
                                .font(.headline)
                            TextField("数量", text: $pageSize)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .keyboardType(.numberPad)
                        }
                    }
                }
                .padding(.horizontal)
                
                // Search Button
                Button(action: searchProducts) {
                    HStack {
                        if isLoading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        } else {
                            Image(systemName: "magnifyingglass")
                            Text("搜索商品")
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
                .disabled(isLoading || keyword.isEmpty)
                .padding(.horizontal)
                
                // Results Section
                if !results.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("搜索结果 (\(results.count) 个商品)")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        ForEach(results) { product in
                            ProductCard(product: product)
                                .padding(.horizontal)
                        }
                    }
                }
                
                // Example Code
                VStack(alignment: .leading, spacing: 8) {
                    Text("示例代码")
                        .font(.headline)
                    
                    Text("""
                    // 创建客户端
                    let client = try DTKClientBuilder(appKey: "your_app_key")
                        .build()
                    
                    // 创建搜索请求
                    let request = JingfenGoodsRequest(
                        eliteID: .selected,
                        pageIndex: \(pageIndex),
                        pageSize: \(pageSize)
                    )
                    
                    // 发起搜索
                    let response = try await client.jd.jingfenGoods(request)
                    
                    // 处理结果
                    if response.isSuccess {
                        for goods in response.data ?? [] {
                            print("商品: \\(goods.skuName ?? "")")
                            print("价格: \\(goods.priceInfo?.price ?? 0)")
                        }
                    }
                    """)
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
        .navigationTitle("京东搜索")
        .navigationBarTitleDisplayMode(.inline)
        .alert(isPresented: $showAlert) {
            Alert(
                title: Text("提示"),
                message: Text(alertMessage),
                dismissButton: .default(Text("确定"))
            )
        }
    }
    
    private func searchProducts() {
        isLoading = true
        results = []
        
        // Simulate API call
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            isLoading = false
            
            // Mock data for demonstration
            results = [
                MockJDProduct(
                    id: "1",
                    name: "\(keyword) - 高端旗舰款",
                    price: 3999.00,
                    commission: 399.90,
                    commissionRate: 10.0
                ),
                MockJDProduct(
                    id: "2",
                    name: "\(keyword) - 性价比之选",
                    price: 1999.00,
                    commission: 199.90,
                    commissionRate: 10.0
                ),
                MockJDProduct(
                    id: "3",
                    name: "\(keyword) - 入门款",
                    price: 999.00,
                    commission: 99.90,
                    commissionRate: 10.0
                )
            ]
            
            alertMessage = "搜索完成！\n\n注意：这是模拟数据。在实际应用中，请配置真实的 AppKey。"
            showAlert = true
        }
        
        /*
         实际使用代码：
         
         Task {
             do {
                 let client = try DTKClientBuilder(appKey: "your_app_key")
                     .build()
                 
                 let request = JingfenGoodsRequest(
                     eliteID: .selected,
                     pageIndex: Int(pageIndex) ?? 1,
                     pageSize: Int(pageSize) ?? 20
                 )
                 
                 let response = try await client.jd.jingfenGoods(request)
                 
                 if response.isSuccess {
                     // Process response data
                     results = response.data?.map { goods in
                         MockJDProduct(
                             id: goods.skuID ?? "",
                             name: goods.skuName ?? "",
                             price: goods.priceInfo?.price ?? 0,
                             commission: goods.commissionInfo?.commission ?? 0,
                             commissionRate: goods.commissionInfo?.commissionShare ?? 0
                         )
                     } ?? []
                 } else {
                     alertMessage = "搜索失败，状态码: \(response.status)"
                     showAlert = true
                 }
             } catch {
                 alertMessage = "错误: \(error.localizedDescription)"
                 showAlert = true
             }
             isLoading = false
         }
         */
    }
}

// Mock data model for demonstration
struct MockJDProduct: Identifiable {
    let id: String
    let name: String
    let price: Double
    let commission: Double
    let commissionRate: Double
}

struct ProductCard: View {
    let product: MockJDProduct
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(product.name)
                .font(.headline)
            
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("价格: ¥\(String(format: "%.2f", product.price))")
                        .font(.subheadline)
                        .foregroundColor(.red)
                    Text("佣金: ¥\(String(format: "%.2f", product.commission))")
                        .font(.caption)
                        .foregroundColor(.green)
                }
                
                Spacer()
                
                Text("\(String(format: "%.1f", product.commissionRate))%")
                    .font(.caption)
                    .padding(6)
                    .background(Color.orange.opacity(0.2))
                    .cornerRadius(4)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(10)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}

struct JDExampleView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            JDExampleView()
        }
    }
}
