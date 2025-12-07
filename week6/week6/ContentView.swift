//
//  ContentView.swift
//  week6
//
//  Created by Erika Coreth on 12/4/25.
//

import SwiftUI
import MapKit


struct WeatherResponse: Codable {
    let main: Main
    let weather: [Weather]
}

struct Main: Codable {
    let temp: Double
}

struct Weather: Codable {
    let description: String
}


struct ContentView: View {
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 39.9526, longitude: -75.1652),
        span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)
    )
    
    @State private var temperature = ""
    @State private var conditions = ""
    
    func fetchWeather() {
        // Philly coordinates
        let lat = 39.9526
        let lon = -75.1652
        
        let apiKey = "1d783a216e1c94b63fde7aa8f4d2ee36"
        let urlString = "https://api.openweathermap.org/data/2.5/weather?lat=\(lat)&lon=\(lon)&appid=\(apiKey)&units=imperial"
        
        guard let url = URL(string: urlString) else { return }
        
        URLSession.shared.dataTask(with: url) { data, _, error in
            guard let data = data else { return }
            
            if let decoded = try? JSONDecoder().decode(WeatherResponse.self, from: data) {
                DispatchQueue.main.async {
                    temperature = "\(decoded.main.temp)°F"
                    conditions = decoded.weather.first?.description ?? ""
                }
            }
        }.resume()
    }
    
    
    var body: some View{
        VStack{
            Map(coordinateRegion: $region)
                .frame(height: 300)
                .edgesIgnoringSafeArea(.top)
            
            
            Button("Get Weather") {
                fetchWeather()
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            
            Text("Temperature: \(temperature)")
                .padding(.top)
            
            Text("Conditions: \(conditions)")
        }
    }
    
}

#Preview{
    ContentView()
}

