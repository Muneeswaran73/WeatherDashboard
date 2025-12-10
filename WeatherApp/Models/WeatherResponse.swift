//
//  WeatherResponse.swift
//  WeatherApp
//
//  Created by Sabari Velan on 07/10/25.
//

import Foundation

struct WeatherResponse : Codable{
    let name : String
    let main : Main
    let weather : [Weather]
}
struct Main : Codable{
    let temp: Double
    let humidity: Int
    
}
struct Weather: Codable{
    let description : String
    let icon: String
}
