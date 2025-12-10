//
//  WeatherViewModel.swift
//  WeatherApp
//
//  Created by Sabari Velan on 07/10/25.
//

import SwiftUI
import Foundation


@MainActor
class WeatherViewModel: ObservableObject{
    @Published var city: String = ""
    @AppStorage("lastCity") var lastcity: String = ""
    @Published var weather : WeatherResponse?
    @Published var isLoading: Bool = false
    @Published var errorMsg: String?
    
    private var apiKey: String{
        let apiKey = Bundle.main.apiKey(for: "Weather_api_key")
        print("API KEY",apiKey)
        return apiKey
         
    }
    
    
    func fetchWeather(for city: String ) async{
        guard !city.isEmpty else
        { return
        }
        isLoading = true
        errorMsg = nil
        weather = nil
        
    
         

        let cityQuery = city.addingPercentEncoding(withAllowedCharacters:  .urlQueryAllowed) ?? city
        let urlString = "https://api.openweathermap.org/data/2.5/weather?q=\(cityQuery)&appid=\(apiKey)"
 
        
        guard let url = URL(string:  urlString)
        else{
            errorMsg = "Invalid URL."
            isLoading = false
            return
        }
        
        do{
            let(data, _) = try await URLSession.shared.data(from : url)
            let decoded = try JSONDecoder().decode( WeatherResponse.self, from:  data)
            weather = decoded
            lastcity = city
             
                
                 

        }
        catch{
            print("Error:", error)
                errorMsg = "city not found or network issue."

        }
        isLoading = false
    }
    
}

 
