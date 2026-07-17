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
    var temperatureText: Double? {
        weatherResponse?.main.temp 
    }
    var feelsLikeText: String {
        String(format: "%.2f"+"°", weatherResponse?.main.feels_like  ?? "no data")
    }
    var minTemperatureText: String {
        String(format: "%.2f"+"°", weatherResponse?.main.temp_min  ?? "no data")
    }
    var maxTemperatureText: String {
        String(format: "%.2f"+"°", weatherResponse?.main.temp_max  ?? "no data")
    }
    
    func fetchWeather(city : String) async {
        do{
           weatherResponse = try await weatherService.fetchWeather(city: city)
        } catch {
            print("Failed to fetch data: \(error)")
        }	
    }
}
