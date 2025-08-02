//
//  ContentView.swift
//  WeatherApp
//
//  Created by VISHAL on 01/08/25.
//

//import SwiftUI
//
//struct ContentView: View {
//    var body: some View {
//        VStack {
//            Image(systemName: "globe")
//                .imageScale(.large)
//                .foregroundStyle(.tint)
//            Text("Hello, world!")
//        }
//        .padding()
//    }
//}
//
//#Preview {
//    ContentView()
//}







// ContentView.swift
import SwiftUI

struct ContentView: View {
    // The view model that manages the app's state
    @StateObject private var viewModel = WeatherViewModel()
    
    // State for the city search text field
    @State private var city: String = ""

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                gradient: Gradient(colors: [Color.blue.opacity(0.6), Color.blue]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .edgesIgnoringSafeArea(.all)

            VStack(spacing: 20) {
                // MARK: - Search Bar
                HStack {
                    TextField("Enter City", text: $city)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.leading)
                    
                    Button(action: {
                        viewModel.fetchWeather(for: city)
                    }) {
                        Image(systemName: "magnifyingglass.circle.fill")
                            .font(.title2)
                            .foregroundColor(.white)
                    }
                    .padding(.trailing)
                }

                // MARK: - Main Weather Display
                if viewModel.isLoading {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                } else if let weather = viewModel.weatherData {
                    Text(weather.name)
                        .font(.system(size: 40, weight: .bold))
                        .foregroundColor(.white)
                        .shadow(radius: 5)
                    
                    Image(systemName: viewModel.weatherIcon)
                        .renderingMode(.original)
                        .font(.system(size: 100))
                        .shadow(radius: 10)

                    Text("\(weather.main.temp, specifier: "%.0f")°C")
                        .font(.system(size: 70, weight: .semibold))
                        .foregroundColor(.white)
                        .shadow(radius: 5)
                    
                    Text(weather.weather.first?.description.capitalized ?? "N/A")
                        .font(.headline)
                        .foregroundColor(.white)
                        .shadow(radius: 2)
                } else if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .padding()
                        .background(Color.white.opacity(0.8))
                        .cornerRadius(10)
                } else {
                    Text("Search for a city to see the weather.")
                        .foregroundColor(.white)
                }

                Spacer()
            }
            .padding(.top, 40)
        }
        .onAppear {
            // Fetch weather for a default city on launch
            viewModel.fetchWeather(for: "London")
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
