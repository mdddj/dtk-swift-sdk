//
//  ErrorHandlingExampleView.swift
//  DTKExample
//
//  Demonstrates error handling scenarios with DTK SDK
//

import SwiftUI

struct ErrorHandlingExampleView: View {
    @State private var selectedScenario: ErrorScenario = .invalidAppKey
    @State private var isLoading: Bool = false
    @State private var errorMessage: String = ""
    @State private var showAlert: Bool = false
    
    enum ErrorScenario: String, CaseIterable {
        case invalidAppKey = "无效的 AppKey"
        case networkError = "网络错误"
        case apiError = "API 业务错误"
        case decodingError = "JSON 解析错误"
        case validationError = "参数验证错误"
        case timeout = "请求超时"
        case cancelled = "请求取消"
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    Text("错误处理演示")
                        .font(.title2)
                        .fontWeight(.bold)
                    Text("演示各种错误场景的处理方式")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding(.horizontal)
                
                // Scenario Selector
                VStack(alignment: .leading, spacing: 8) {
                    Text("选择错误场景")
                        .font(.headline)
                    
                    Picker("错误场景", selection: $selectedScenario) {
                        ForEach(ErrorScenario.allCases, id: \.self) { scenario in
                            Text(scenario.rawValue).tag(scenario)
                        }
                    }
                    .pickerStyle(MenuPickerStyle())
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(8)
                }
                .padding(.horizontal)
                
                // Scenario Description
                VStack(alignment: .leading, spacing: 8) {
                    Text("场景说明")
                        .font(.headline)
                    
                    Text(getScenarioDescription())
                        .font(.body)
                        .padding()
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(8)
                }
                .padding(.horizontal)
                
                // Trigger Button
                Button(action: triggerError) {
                    HStack {
                        if isLoading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        } else {
                            Image(systemName: "exclamationmark.triangle.fill")
                            Text("触发错误")
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.yellow)
                    .foregroundColor(.black)
                    .cornerRadius(10)
                }
                .disabled(isLoading)
                .padding(.horizontal)
                
                // Error Display
                if !errorMessage.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("错误信息")
                            .font(.headline)
                        
                        Text(errorMessage)
                            .font(.body)
                            .padding()
                            .background(Color.red.opacity(0.1))
                            .cornerRadius(8)
                    }
                    .padding(.horizontal)
                }
                
                // Example Code
                VStack(alignment: .leading, spacing: 8) {
                    Text("错误处理代码示例")
                        .font(.headline)
                    
                    Text(getExampleCode())
                        .font(.system(.caption, design: .monospaced))
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(8)
                }
                .padding(.horizontal)
                
                // Best Practices
                VStack(alignment: .leading, spacing: 12) {
                    Text("错误处理最佳实践")
                        .font(.headline)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        BestPracticeItem(
                            icon: "checkmark.circle.fill",
                            text: "始终使用 do-catch 捕获错误"
                        )
                        BestPracticeItem(
                            icon: "checkmark.circle.fill",
                            text: "根据错误类型提供不同的用户提示"
                        )
                        BestPracticeItem(
                            icon: "checkmark.circle.fill",
                            text: "网络错误和超时错误可以重试"
                        )
                        BestPracticeItem(
                            icon: "checkmark.circle.fill",
                            text: "记录错误日志便于调试"
                        )
                        BestPracticeItem(
                            icon: "checkmark.circle.fill",
                            text: "向用户展示友好的错误信息"
                        )
                    }
                }
                .padding(.horizontal)
                
                Spacer()
            }
            .padding(.vertical)
        }
        .navigationTitle("错误处理")
        .navigationBarTitleDisplayMode(.inline)
        .alert(isPresented: $showAlert) {
            Alert(
                title: Text("错误"),
                message: Text(errorMessage),
                dismissButton: .default(Text("确定"))
            )
        }
    }
    
    private func getScenarioDescription() -> String {
        switch selectedScenario {
        case .invalidAppKey:
            return "当提供的 AppKey 为空或无效时，SDK 会抛出 invalidAppKey 错误。这通常发生在客户端初始化阶段。"
        case .networkError:
            return "当网络连接失败、DNS 解析失败或服务器无法访问时，SDK 会抛出 networkError。这类错误通常可以重试。"
        case .apiError:
            return "当 API 返回业务错误（如参数错误、权限不足等）时，SDK 会抛出 apiError，包含错误码和错误消息。"
        case .decodingError:
            return "当服务器返回的 JSON 数据格式不正确或无法解析时，SDK 会抛出 decodingError。"
        case .validationError:
            return "当请求参数验证失败（如必需参数缺失、格式不正确等）时，SDK 会在发送请求前抛出 validationError。"
        case .timeout:
            return "当请求超过配置的超时时间仍未完成时，SDK 会抛出 timeout 错误。可以通过调整超时时间或重试来解决。"
        case .cancelled:
            return "当用户主动取消请求（如关闭页面、取消操作等）时，SDK 会抛出 cancelled 错误。"
        }
    }
    
    private func triggerError() {
        isLoading = true
        errorMessage = ""
        
        // Simulate error scenario
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            isLoading = false
            
            switch selectedScenario {
            case .invalidAppKey:
                errorMessage = "DTKError.invalidAppKey\n\nAppKey 不能为空\n\n这个错误通常在创建客户端时发生，请确保提供了有效的 AppKey。"
                
            case .networkError:
                errorMessage = "DTKError.networkError\n\n网络错误: The Internet connection appears to be offline.\n\n建议：检查网络连接后重试。"
                
            case .apiError:
                errorMessage = "DTKError.apiError\n\nAPI 错误 [401]: 无效的 AppKey 或签名错误\nsubCode: INVALID_APP_KEY\nsubMessage: 应用密钥无效\n\n建议：检查 AppKey 配置是否正确。"
                
            case .decodingError:
                errorMessage = "DTKError.decodingError\n\nJSON 解析失败: The data couldn't be read because it isn't in the correct format.\n\n建议：检查 API 返回的数据格式，或联系技术支持。"
                
            case .validationError:
                errorMessage = "DTKError.validationError\n\n参数验证失败: 商品ID不能为空\n\n建议：检查请求参数是否完整且格式正确。"
                
            case .timeout:
                errorMessage = "DTKError.timeout\n\n请求超时\n\n建议：检查网络状况，或增加超时时间后重试。"
                
            case .cancelled:
                errorMessage = "DTKError.cancelled\n\n请求已取消\n\n用户主动取消了请求操作。"
            }
            
            showAlert = true
        }
    }
    
    private func getExampleCode() -> String {
        return """
        // 完整的错误处理示例
        Task {
            do {
                // 创建客户端
                let client = try DTKClientBuilder(appKey: "your_app_key")
                    .timeout(30)
                    .retryPolicy(.default)
                    .build()
                
                // 创建请求
                let request = ConvertByItemIDRequest(
                    sid: "your_sid",
                    pid: "your_pid",
                    numIID: "123456789"
                )
                
                // 发起请求
                let response = try await client.taobao.convertByItemID(request)
                
                // 处理响应
                if response.isSuccess {
                    print("成功: \\(response.shortURL ?? "")")
                } else {
                    print("失败: 状态码 \\(response.status)")
                }
                
            } catch DTKError.invalidAppKey {
                // 处理无效 AppKey
                print("错误: AppKey 无效，请检查配置")
                
            } catch DTKError.networkError(let error) {
                // 处理网络错误
                print("网络错误: \\(error.localizedDescription)")
                print("建议: 检查网络连接后重试")
                
            } catch DTKError.apiError(let code, let message, _, _) {
                // 处理 API 业务错误
                print("API 错误 [\\(code)]: \\(message)")
                
            } catch DTKError.decodingError(let error) {
                // 处理 JSON 解析错误
                print("解析错误: \\(error.localizedDescription)")
                
            } catch DTKError.validationError(let message) {
                // 处理参数验证错误
                print("验证错误: \\(message)")
                
            } catch DTKError.timeout {
                // 处理超时错误
                print("请求超时，请稍后重试")
                
            } catch DTKError.cancelled {
                // 处理取消错误
                print("请求已取消")
                
            } catch {
                // 处理其他错误
                print("未知错误: \\(error.localizedDescription)")
            }
        }
        """
    }
}

struct BestPracticeItem: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: icon)
                .foregroundColor(.green)
            Text(text)
                .font(.body)
        }
    }
}

struct ErrorHandlingExampleView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            ErrorHandlingExampleView()
        }
    }
}
