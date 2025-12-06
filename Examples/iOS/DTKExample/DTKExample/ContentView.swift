//
//  ContentView.swift
//  DTKExample
//
//  Main navigation view for DTK SDK examples
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationView {
            List {
                Section(header: Text("平台示例")) {
                    NavigationLink(destination: TaobaoExampleView()) {
                        HStack {
                            Image(systemName: "cart.fill")
                                .foregroundColor(.orange)
                            VStack(alignment: .leading) {
                                Text("淘宝商品转链")
                                    .font(.headline)
                                Text("演示淘宝商品转链功能")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    
                    NavigationLink(destination: JDExampleView()) {
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.red)
                            VStack(alignment: .leading) {
                                Text("京东商品搜索")
                                    .font(.headline)
                                Text("演示京东商品搜索功能")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    
                    NavigationLink(destination: OrderQueryExampleView()) {
                        HStack {
                            Image(systemName: "doc.text.magnifyingglass")
                                .foregroundColor(.blue)
                            VStack(alignment: .leading) {
                                Text("订单查询")
                                    .font(.headline)
                                Text("演示订单查询功能")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                }
                
                Section(header: Text("错误处理")) {
                    NavigationLink(destination: ErrorHandlingExampleView()) {
                        HStack {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(.yellow)
                            VStack(alignment: .leading) {
                                Text("错误处理演示")
                                    .font(.headline)
                                Text("演示各种错误场景的处理")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                }
            }
            .navigationTitle("DTK SDK 示例")
            .listStyle(InsetGroupedListStyle())
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
