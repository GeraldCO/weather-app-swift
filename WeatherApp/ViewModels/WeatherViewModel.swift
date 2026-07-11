//
//  HomeView.swift
//  WeatherApp
//
//  Created by Gerald on 23/6/26.
//

import Foundation
import Combine

@MainActor
final class WeatherViewModel: ObservableObject {
    @Published var weatherResponse : WeatherResponse?
    private var weatherService: WeatherService?
    
    
    func fetchWeather(city : String) async throws -> Void{
        weatherService = WeatherService(city: city)
        do{
            try await weatherResponse = weatherService?.fetchWeather()
        }catch {
            print("Failed to fetch data: \(error)")
        }	
    }
}
