	//
//  ContentView.swift
//  WeatherApp
//
//  Created by Gerald on 23/6/26.
//

import SwiftData
import SwiftUI

struct ContentView: View {
    @State private var city = ""
    @StateObject private var weatherVM = WeatherViewModel()

    var body: some View {
        VStack(spacing: 24) {

            HStack {
                TextField("Enter city", text: $city)
                    .textFieldStyle(.roundedBorder)
                    .onSubmit {
                        fetchWeather()
                    }

                Button("Search") {
                    fetchWeather()
                }
                .buttonStyle(.borderedProminent)
            }

            if let weather = weatherVM.weatherResponse,
               let condition = weather.weather.first {

                VStack(spacing: 16) {

                    Text(condition.main)
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text(condition.description.capitalized)
                        .font(.title3)
                        .foregroundStyle(.secondary)

                    Text("\(weather.main.temp, specifier: "%.1f")°")
                        .font(.system(size: 72, weight: .thin))

                    HStack(spacing: 40) {

                        WeatherInfoView(
                            title: "Feels Like",
                            value: "\(weather.main.feels_like, default: "%.1f")°"
                        )

                        WeatherInfoView(
                            title: "Min",
                            value: "\(weather.main.temp_min, default: "%.1f")°"
                        )

                        WeatherInfoView(
                            title: "Max",
                            value: "\(weather.main.temp_max, default: "%.1f")°"
                        )
                    }
                }
                .padding()
            } else {
                ContentUnavailableView(
                    "No Weather Data",
                    systemImage: "cloud.sun",
                    description: Text("Search for a city to see the weather")
                )
            }

            Spacer()
        }
        .padding()
    }

    private func fetchWeather() {
        Task {
            do {
                try await weatherVM.fetchWeather(city: city)
            } catch {
                print("Error: \(error)")
            }
        }
    }
}

struct WeatherInfoView: View {
    let title: String
    let value: String

    var body: some View {
        VStack(spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)

            Text(value)
                .font(.headline)
        }
    }
}

#Preview {
    ContentView()
}
