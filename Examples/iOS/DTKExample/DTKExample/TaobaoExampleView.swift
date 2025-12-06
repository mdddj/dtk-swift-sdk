//
//  TaobaoExampleView.swift
//  DTKExample
//
//  Demonstrates Taobao product conversion functionality
//

import SwiftUI

struct TaobaoExampleView: View {
    @State private var itemID: String = "123456789"
    @State private var sid: String = "your_sid"
    @State private var pid: String = "your_pid"
    @State private var isLoading: Bool = false
    @State private var result: String = ""
    @State private var showAlert: Bool = false
    @State private var alertMessage: String = ""
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    Text("淘宝商品转链示例")
                        .font(.title2)
                        .fontWeight(.bold)
                    Text("输入商品ID、SID和PID进行高佣转链")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding(.horizontal)
                
                // Input Section
                VStack(spacing: 16) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("商品ID")
                            .font(.headline)
                        TextField("请输入商品ID", text: $itemID)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .autocapitalization(.none)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("SID (淘客账号授权ID)")
                            .font(.headline)
                        TextField("请输入SID", text: $sid)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .autocapitalization(.none)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("PID (推广位ID)")
                            .font(.headline)
                        TextField("请输入PID", text: $pid)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .autocapitalization(.none)
                    }
                }
                .padding(.horizontal)
                
                // Convert Button
                Button(action: convertProduct) {
                    HStack {
                        if isLoading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        } else {
                            Image(systemName: "arrow.right.circle.fill")
                            Text("开始转链")
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.orange)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
                .disabled(isLoading || itemID.isEmpty || sid.isEmpty || pid.isEmpty)
                .padding(.horizontal)
                
                // Result Section
                if !result.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("转链结果")
                            .font(.headline)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            Text(result)
                                .font(.system(.body, design: .monospaced))
                                .padding()
                                .background(Color.gray.opacity(0.1))
                                .cornerRadius(8)
                        }
                    }
                    .padding(.horizontal)
                }
                
                // Example Code
                VStack(alignment: .leading, spacing: 8) {
                    Text("示例代码")
                        .font(.headline)
                    
                    Text("""
                    // 创建客户端
                    let client = try DTKClientBuilder(appKey: "your_app_key")
                        .timeout(30)
                        .build()
                    
                    // 创建请求
                    let request = ConvertByItemIDRequest(
                        sid: "\(sid)",
                        pid: "\(pid)",
                        numIID: "\(itemID)"
                    )
                    
                    // 发起请求
                    let response = try await client.taobao.convertByItemID(request)
                    
                    // 处理响应
                    if response.isSuccess {
                        print("转链成功: \\(response.shortURL ?? "")")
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
        .navigationTitle("淘宝转链")
        .navigationBarTitleDisplayMode(.inline)
        .alert(isPresented: $showAlert) {
            Alert(
                title: Text("提示"),
                message: Text(alertMessage),
                dismissButton: .default(Text("确定"))
            )
        }
    }
    
    private func convertProduct() {
        isLoading = true
        result = ""
        
        // Simulate API call
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            isLoading = false
            
            // This is a mock response for demonstration
            // In a real app, you would use the actual DTK SDK
            result = """
            {
                "status": 200,
                "item_url": "https://item.taobao.com/item.htm?id=\(itemID)",
                "coupon_click_url": "https://uland.taobao.com/...",
                "shorturl": "https://s.click.taobao.com/...",
                "tkl": "￥abc123￥",
                "tao_id": "\(itemID)"
            }
            """
            
            alertMessage = "转链成功！\n\n注意：这是模拟数据。在实际应用中，请配置真实的 AppKey、SID 和 PID。"
            showAlert = true
        }
        
        /* 
         实际使用代码：
         
         Task {
             do {
                 let client = try DTKClientBuilder(appKey: "your_app_key")
                     .timeout(30)
                     .build()
                 
                 let request = ConvertByItemIDRequest(
                     sid: sid,
                     pid: pid,
                     numIID: itemID
                 )
                 
                 let response = try await client.taobao.convertByItemID(request)
                 
                 if response.isSuccess {
                     result = """
                     转链成功！
                     
                     商品链接: \(response.itemURL ?? "")
                     优惠券链接: \(response.couponClickURL ?? "")
                     短链接: \(response.shortURL ?? "")
                     淘口令: \(response.tkl ?? "")
                     """
                 } else {
                     alertMessage = "转链失败，状态码: \(response.status)"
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

struct TaobaoExampleView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            TaobaoExampleView()
        }
    }
}
