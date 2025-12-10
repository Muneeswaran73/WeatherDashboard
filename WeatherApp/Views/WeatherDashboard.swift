//
//   WeatherDashboard.swift
//  WeatherApp
//
//  Created by Sabari Velan on 07/10/25.
//

import SwiftUI

struct WeatherDashboard: View {
    @StateObject private var viewModel = WeatherViewModel()
    var body: some View {
        GeometryReader { geo in
            VStack(spacing: 20) {
                Text("Weather Dashboard")
                    .font(.largeTitle)
                    .bold()
                    .padding(.top, 50)
                
                HStack {
                    TextField("Enter city name", text: $viewModel.city)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.horizontal)
                
                        
                    
                    Button("Search") {
                        Task {
                            await viewModel.fetchWeather(for: viewModel.city)
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .padding(.trailing)
                }
                
                if viewModel.weather != nil {
                    Button {
                        Task {
                            await viewModel.fetchWeather(for: viewModel.city)
                        }
                    } label: {
                        Label("Refresh", systemImage: "arrow.clockwise.circle.fill")
                            .font(.headline)
                    }
                    .buttonStyle(.bordered)
                    .tint(.blue)
                }
                
                if viewModel.isLoading {
                    ProgressView("Fetching weather...")
                        .progressViewStyle(CircularProgressViewStyle())
                        .padding()
                } else if let weather = viewModel.weather {
                    VStack(spacing: 10) {
                        Text(weather.name)
                            .font(.title)
                            .bold()
                      
                        AsyncImage(url: URL(string: "https://openweathermap.org/img/wn/\(weather.weather.first?.icon ?? "01d")@2x.png")) { image in
                            image.resizable()
                                .scaledToFit()
                                .frame(width: 100, height: 100)
                        } placeholder: {
                            ProgressView()
                        }
                        
                        Text("\(Int(weather.main.temp - 273.15))°C")
                       

                            .font(.system(size: 50))
                            .bold()
                        Text("Humidity: \(weather.main.humidity)%")
                            .font(.subheadline)
                        Text(weather.weather.first?.description.capitalized ?? "")
                            .italic()
                    }
                    .frame(width: geo.size.width * 0.8)
                  
                     

                    .padding()
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(15)
                    .shadow(radius: 5)
                }
                
                if let errorMsg = viewModel.errorMsg {
                    Text(errorMsg)
                        .foregroundColor(.red)
                        .padding()
                }
                
                Spacer()
            }
            .padding()
            .onAppear {
                if !viewModel.lastcity.isEmpty {
                    viewModel.city = viewModel.lastcity
                    Task {
                        await viewModel.fetchWeather(for: viewModel.lastcity)
                    }
                }
            }
            .background(Color.gray.opacity(0.5))
        }
    }
}
    
