//
//  WeatherService.swift
//  WeatherApp
//
//  Created by Gerald on 24/6/26.
//

import Foundation

enum NetworkError: Error {
    case invalidURL
    case invalidResponse
    case cityNotFound
}

protocol WeatherServiceProtocol{
    static func convertCityToGeoCodingAPI(city: String) -> String
    static func getWeatherAPI(lat: Double, lon: Double) -> String
    static func fetchCity(for city: String ) async throws  -> CityCoords
    func fetchWeather(city: String) async throws -> WeatherResponse
}

class WeatherService: WeatherServiceProtocol{
    
    var weather: WeatherResponse?
    
    init(){
    }
    
    static func convertCityToGeoCodingAPI(city: String) -> String {
        return AppConfig.baseGeoCodingAPIURL + city + "&limit=1&appid=" + AppConfig.apiKey
    }
    
    static func getWeatherAPI(lat: Double, lon: Double) -> String {
        return AppConfig.baseURL + "\(lat)&lon=\(lon)&appid=" + AppConfig.apiKey
    }
    
    static func fetchCity(for city: String ) async throws  -> CityCoords {
        //create and validate url
        guard let url = URL(string : Self.convertCityToGeoCodingAPI(city: city)) else {
            throw NetworkError.invalidURL
        }
        
        //Fetch data from the network
            let (data, response) = try await URLSession.shared.data(from: url)
        
        //verify http status code
        guard let httpResponse = response as? HTTPURLResponse,httpResponse.statusCode == 200 else {
            throw NetworkError.invalidResponse
        }
        
        //Decode JSON payload
        let coordsList = try JSONDecoder().decode([CityCoords].self, from: data)
                
        // 5. Ensure the array isn't empty before picking the first result
        guard let coords = coordsList.first else {
            throw NetworkError.cityNotFound	
        }
        
        return coords;
    }
    
    func fetchWeather(city: String) async throws -> WeatherResponse {
        let coords = try await Self.fetchCity(for: city)
        
        guard let url = URL(string: Self.getWeatherAPI(lat: coords.lat, lon: coords.lon)) else {
            throw NetworkError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw NetworkError.invalidResponse
        }
        
        let weatherData = try JSONDecoder().decode(WeatherResponse.self, from: data)
        
        return weatherData
    }
}
