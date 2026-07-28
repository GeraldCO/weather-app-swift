# 🌤️ Weather App

A simple weather application built with **SwiftUI** following the **MVVM architecture**. The app retrieves real-time weather information from the OpenWeather API and displays it in a clean and responsive interface.

## Features

- Search weather by city
- Current temperature
- Weather condition and description
- Feels like temperature
- Minimum and maximum temperature
- Loading indicator while fetching data
- Error handling for network failures and invalid cities

## Screenshots




| Home | Weather Result 
|------|----------------|
|<img width="1206" height="2622" alt="Simulator Screenshot - iPhone 17 Pro - 2026-07-27 at 21 42 01" src="https://github.com/user-attachments/assets/71489cea-9f29-4ac7-8e16-60c0dbf8c274" /> | <img width="1206" height="2622" alt="Simulator Screenshot - iPhone 17 Pro - 2026-07-27 at 21 42 15" src="https://github.com/user-attachments/assets/691818fd-ed16-47d3-a569-3c8d87b7e985" /> 

| Error State |
|------|
| <img width="400" height="930" alt="Simulator Screenshot - iPhone 17 Pro - 2026-07-27 at 21 46 03" src="https://github.com/user-attachments/assets/fc916e37-af1a-4caf-b9ca-21463f99e38f" /> |
 
---

## Technologies

- Swift
- SwiftUI
- MVVM
- Async/Await
- URLSession
- Protocol-Oriented Programming
- Dependency Injection

---

## Architecture

This project follows the MVVM (Model-View-ViewModel) architecture.

```
View
    ↓
ViewModel
    ↓
WeatherServiceProtocol
    ↓
WeatherService
    ↓
OpenWeather API
```

### Responsibilities

**View**
- Displays data
- Handles user interaction
- Observes the ViewModel

**ViewModel**
- Manages the UI state
- Formats data for presentation
- Requests data through the service

**WeatherService**
- Handles API requests
- Decodes JSON responses
- Throws networking errors

---

## Why Dependency Injection?

The `WeatherViewModel` depends on a `WeatherServiceProtocol` instead of a concrete `WeatherService`.

This allows:

- Loose coupling
- Easier testing using mock services
- Better separation of responsibilities

---

## API

This project uses the **OpenWeather API**.

https://openweathermap.org/api

---

## Future Improvements

- Unit Tests
- Search history
- Persist last searched city
- Pull-to-refresh
- Weather icons
- Hourly forecast

---

## Running the project

1. Clone the repository.

```bash
git clone https://github.com/GeraldCO/weather-app-swift.git
```

2. Open the project using Xcode.

3. Add your OpenWeather API key to `AppConfig.swift`.

4. Build and run.

---

## What I learned

While developing this project I learned how to:

- Apply the MVVM architectural pattern
- Use Dependency Injection through protocols
- Consume REST APIs using async/await
- Manage loading and error states in SwiftUI
- Separate networking logic from presentation logic
