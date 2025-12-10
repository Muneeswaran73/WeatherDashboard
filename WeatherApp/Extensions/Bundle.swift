//
//  Bundle.swift
//  WeatherApp
//
//  Created by Sabari Velan on 07/10/25.
//

import Foundation

extension Bundle{
    func apiKey(for key: String) -> String {
        guard let path = self.path(forResource: "Keys", ofType: "plist"),
            let plist = NSDictionary(contentsOfFile: path),
            let value = plist[key] as? String else {
            fatalError("API key \(key) not found in Keys.plist")
        }
        return value
    }
    
}
