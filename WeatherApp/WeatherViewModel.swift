//
//  WeatherViewModel.swift
//  WeatherApp
//
//  Created by VISHAL on 01/08/25.
//

// WeatherViewModel.swift
import Foundation

@MainActor // Ensures UI updates happen on the main thread
class WeatherViewModel: ObservableObject {
    @Published var weatherData: WeatherData?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    // ⚠️ PASTE YOUR API KEY HERE
    private let apiKey = "7d698f03cad26a11d003cce710b2bc50"
    private let baseURL = "https://api.openweathermap.org/data/2.5/weather"

    func fetchWeather(for city: String) {
        // 1. Create the URL
        guard let url = URL(string: "\(baseURL)?q=\(city)&appid=\(apiKey)&units=metric") else {
            errorMessage = "Invalid URL"
            return
        }
        
        isLoading = true
        errorMessage = nil
        weatherData = nil
        
        // 2. Create a URLSession data task
        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                
                // 3. Decode the JSON data
                let decodedData = try JSONDecoder().decode(WeatherData.self, from: data)
                
                // 4. Update published properties
                weatherData = decodedData
                isLoading = false
            } catch {
                errorMessage = "Failed to fetch weather: \(error.localizedDescription)"
                isLoading = false
            }
        }
    }
    
    // Converts weather condition code to an SF Symbol icon name
    var weatherIcon: String {
        guard let conditionId = weatherData?.weather.first?.id else { return "questionmark.diamond" }
        
        switch conditionId {
        case 200...232:
            return "cloud.bolt.rain.fill"
        case 300...321:
            return "cloud.drizzle.fill"
        case 500...531:
            return "cloud.rain.fill"
        case 600...622:
            return "cloud.snow.fill"
        case 701...781:
            return "sun.haze.fill"
        case 800:
            return "sun.max.fill"
        case 801...804:
            return "cloud.fill"
        default:
            return "questionmark.diamond"
        }
    }
}
