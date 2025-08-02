//
//  WeatherModel.swift
//  WeatherApp
//
//  Created by VISHAL on 01/08/25.
//




// WeatherModel.swift
import Foundation

// This struct matches the overall JSON structure from OpenWeatherMap
struct WeatherData: Codable {
    let name: String
    let main: Main
    let weather: [Weather]
}

// This struct matches the 'main' object in the JSON
struct Main: Codable {
    let temp: Double
}

// This struct matches the objects inside the 'weather' array in the JSON
struct Weather: Codable {
    let id: Int
    let description: String
}
