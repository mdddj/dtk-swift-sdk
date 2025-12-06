import Foundation

// MARK: - String URL Encoding Extension

/// URL 编码扩展
///
/// 提供字符串的 URL 编码和解码功能，支持中文字符和特殊字符的正确处理。
extension String {
    
    /// URL 编码字符串
    ///
    /// 将字符串进行 URL 编码，正确处理中文字符和特殊字符。
    /// 使用 RFC 3986 标准，保留字符集为字母、数字、"-"、"."、"_"、"~"。
    ///
    /// ## 使用示例
    ///
    /// ```swift
    /// let text = "你好世界"
    /// let encoded = text.urlEncoded
    /// // 结果: "%E4%BD%A0%E5%A5%BD%E4%B8%96%E7%95%8C"
    ///
    /// let special = "hello world!"
    /// let encodedSpecial = special.urlEncoded
    /// // 结果: "hello%20world%21"
    /// ```
    ///
    /// - Returns: URL 编码后的字符串，如果编码失败则返回原字符串
    public var urlEncoded: String {
        // 定义允许的字符集（RFC 3986 unreserved characters）
        // 字母、数字、"-"、"."、"_"、"~" 不需要编码
        var allowedCharacters = CharacterSet.alphanumerics
        allowedCharacters.insert(charactersIn: "-._~")
        
        // 使用 addingPercentEncoding 进行编码
        // 这会正确处理中文字符和特殊字符
        return self.addingPercentEncoding(withAllowedCharacters: allowedCharacters) ?? self
    }
    
    /// URL 解码字符串
    ///
    /// 将 URL 编码的字符串解码为原始字符串。
    /// 可以正确解码中文字符和特殊字符。
    ///
    /// ## 使用示例
    ///
    /// ```swift
    /// let encoded = "%E4%BD%A0%E5%A5%BD%E4%B8%96%E7%95%8C"
    /// let decoded = encoded.urlDecoded
    /// // 结果: "你好世界"
    ///
    /// let encodedSpecial = "hello%20world%21"
    /// let decodedSpecial = encodedSpecial.urlDecoded
    /// // 结果: "hello world!"
    /// ```
    ///
    /// - Returns: URL 解码后的字符串，如果解码失败则返回原字符串
    public var urlDecoded: String {
        // 使用 removingPercentEncoding 进行解码
        return self.removingPercentEncoding ?? self
    }
    
    /// 编码淘口令或其他包含特殊格式的字符串
    ///
    /// 专门用于编码淘口令等包含特殊符号的字符串。
    /// 这个方法会编码所有非字母数字字符，包括空格、标点符号等。
    ///
    /// ## 使用示例
    ///
    /// ```swift
    /// let tkl = "￥abc123￥"
    /// let encoded = tkl.urlEncodedForTKL
    /// // 正确编码包含特殊货币符号的淘口令
    /// ```
    ///
    /// - Returns: URL 编码后的字符串，如果编码失败则返回原字符串
    public var urlEncodedForTKL: String {
        // 对于淘口令，只保留字母和数字，其他都编码
        let allowedCharacters = CharacterSet.alphanumerics
        return self.addingPercentEncoding(withAllowedCharacters: allowedCharacters) ?? self
    }
}

// MARK: - Dictionary URL Query Extension

/// Dictionary 扩展，用于构建 URL 查询参数
extension Dictionary where Key == String, Value == String {
    
    /// 将字典转换为 URL 查询字符串
    ///
    /// 将字典的键值对转换为 URL 查询参数格式，自动进行 URL 编码。
    /// 参数按键名排序，确保生成的查询字符串是确定性的。
    ///
    /// ## 使用示例
    ///
    /// ```swift
    /// let params = [
    ///     "keyword": "手机",
    ///     "page": "1",
    ///     "sort": "price"
    /// ]
    /// let queryString = params.urlQueryString
    /// // 结果: "keyword=%E6%89%8B%E6%9C%BA&page=1&sort=price"
    /// ```
    ///
    /// - Returns: URL 查询字符串，如果字典为空则返回空字符串
    public var urlQueryString: String {
        guard !self.isEmpty else { return "" }
        
        // 按键名排序，确保输出是确定性的
        let sortedKeys = self.keys.sorted()
        
        // 构建查询参数
        let queryItems = sortedKeys.compactMap { key -> String? in
            guard let value = self[key] else { return nil }
            
            // 对键和值都进行 URL 编码
            let encodedKey = key.urlEncoded
            let encodedValue = value.urlEncoded
            
            return "\(encodedKey)=\(encodedValue)"
        }
        
        return queryItems.joined(separator: "&")
    }
}

// MARK: - URL Extension

/// URL 扩展，用于添加查询参数
extension URL {
    
    /// 向 URL 添加查询参数
    ///
    /// 将字典中的键值对作为查询参数添加到 URL 中。
    /// 如果 URL 已有查询参数，新参数会追加到现有参数后面。
    ///
    /// ## 使用示例
    ///
    /// ```swift
    /// let baseURL = URL(string: "https://api.example.com/search")!
    /// let params = ["keyword": "手机", "page": "1"]
    /// let urlWithParams = baseURL.appendingQueryParameters(params)
    /// // 结果: https://api.example.com/search?keyword=%E6%89%8B%E6%9C%BA&page=1
    /// ```
    ///
    /// - Parameter parameters: 要添加的查询参数字典
    /// - Returns: 添加了查询参数的新 URL，如果添加失败则返回原 URL
    public func appendingQueryParameters(_ parameters: [String: String]) -> URL {
        guard !parameters.isEmpty else { return self }
        
        // 使用 URLComponents 来安全地添加查询参数
        guard var components = URLComponents(url: self, resolvingAgainstBaseURL: true) else {
            return self
        }
        
        // 获取现有的查询参数
        var queryItems = components.queryItems ?? []
        
        // 添加新的查询参数（已经进行 URL 编码）
        let newQueryItems = parameters.map { key, value in
            URLQueryItem(name: key, value: value)
        }
        
        queryItems.append(contentsOf: newQueryItems)
        components.queryItems = queryItems
        
        return components.url ?? self
    }
}
