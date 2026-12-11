# BankingBox

A small SwiftUI banking demo. It shows a customer profile alongside sample accounts, cards, and activity.

## Architecture

BankingBox uses a lightweight MVVM structure:

- SwiftUI views display the screens and pass user actions to view models.
- `HomeViewModel` owns the Home screen’s loading state and combines customer data with account and transaction data.
- Services handle authentication, customer requests, and sample banking data. Protocols keep these dependencies replaceable in previews and tests.
- `RootView` and `SessionStore` manage the app’s launch, sign-in, and tab flow.
- Only Homepage data coming from JSON API, Other screen used Local Data

The app keeps this structure small rather than splitting the code into separate Clean Architecture layers. `AppColors` holds the shared palette, and `AppStorage` remembers the dark mode setting.

## Libraries

- SwiftUI for the interface; Foundation and Observation for app and view model state.
- [](https://github.com/Alamofire/Alamofire)Alamofire or the customer API request, added through Swift Package Manager.

## Build and run

Open `BankingBox.xcodeproj` in Xcode, select the `BankingBox` scheme and an iOS simulator, then press **Run** (⌘R). Xcode will resolve the Swift Package dependency if needed.

## What’s demo-only

Sign-in uses fixed demo credentials and does not authenticate with a bank. Customer details come from JSON API
Balances, transactions, and cards are local data examples and are not tied to that customer. 
The app needs an internet connection to fetch the profile.
