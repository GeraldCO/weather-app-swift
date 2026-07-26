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
    //Store state
    @Published var weatherResponse : WeatherResponse?
    @Published var isLoading = false
    @Published var errorMessage: Error?
    
    //Dependencies
    private let weatherService : WeatherServiceProtocol
    
    init(weatherService: WeatherServiceProtocol){
        self.weatherService = weatherService
    }
    
    //private derived data
    private var currentWeather: Weather? {
        weatherResponse?.weather.first
    }
    
    //UI computed properties
    var weatherDescription: String {
        currentWeather?.description ?? "No Data"
    }
    var weatherCondition: String {
        currentWeather?.main ?? "No Data"
    }
    var temperatureText : String {
        formattedTemperature(weatherResponse?.main.temp)
    }
    
    var feelsLikeText : String {
        formattedTemperature(weatherResponse?.main.feels_like)
    }
    var minTemperatureText: String {
        formattedTemperature(weatherResponse?.main.temp_min)
    }
    var maxTemperatureText: String {
        formattedTemperature(weatherResponse?.main.temp_max)
    } 
    
    private func formattedTemperature(_ value: Double?) -> String {
        guard let value else {
            return "No Data"
        }

        return String(format: "%.2f°C", value)
    }
    
    
    
    func fetchWeather(city : String) async {

        isLoading = true
        errorMessage = nil
        
        defer {
            isLoading = false
        }
        do{
           weatherResponse = try await weatherService.fetchWeather(city: city)
        } catch {
            errorMessage = error
        }
    }
}
