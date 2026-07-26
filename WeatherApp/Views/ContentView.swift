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
    let service : WeatherService
    @StateObject private var weatherVM : WeatherViewModel
    
    init(service: WeatherService = WeatherService()) {
        self.service = service
        self._weatherVM = StateObject(wrappedValue: WeatherViewModel(weatherService: service))
    }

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

            if weatherVM.temperatureText != "No Data" {
                if weatherVM.isLoading {
                    ProgressView()
                }

                VStack(spacing: 16) {

                    Text(weatherVM.weatherCondition)
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text(weatherVM.weatherDescription.capitalized)
                        .font(.title3)
                        .foregroundStyle(.secondary)

                    Text(weatherVM.temperatureText)
                        .font(.system(size: 72, weight: .thin))

                    HStack(spacing: 40) {

                        WeatherInfoView(
                            title: "Feels Like",
                            value: weatherVM.feelsLikeText
                        )

                        WeatherInfoView(
                            title: "Min",
                            value: weatherVM.minTemperatureText
                        )

                        WeatherInfoView(
                            title: "Max",
                            value: weatherVM.maxTemperatureText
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
        }.alert(
            "Error",
            isPresented: .constant(weatherVM.errorMessage != nil)
        ) {
            Button("OK") {
                weatherVM.errorMessage = nil
            }
        } message: {
            Text(weatherVM.errorMessage?.localizedDescription ?? "")
        }
        .padding()
    }

    private func fetchWeather() {
        Task {
            await weatherVM.fetchWeather(city: city)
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
