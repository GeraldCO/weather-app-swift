//
//  WeatherResponse.swift
//  WeatherApp
//
//  Created by Gerald on 24/6/26.
//

struct WeatherResponse: Codable {
    var weather : [Weather]
    var main : Main
}
