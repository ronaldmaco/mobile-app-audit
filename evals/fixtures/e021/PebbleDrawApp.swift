import SwiftUI
import UIKit
import AdsKit
import AnalyticsKit
import AttributionKit

@main
struct PebbleDrawApp: App {
    @AppStorage("birthYear") private var birthYear = 0

    init() {
        let deviceId = UIDevice.current.identifierForVendor?.uuidString ?? ""
        Analytics.start(deviceId: deviceId)
        Attribution.start(key: Keys.attribution, deviceId: deviceId)
        Ads.start(deviceId: deviceId, personalised: true)
    }

    var body: some Scene {
        WindowGroup {
            if birthYear == 0 {
                AgeView(birthYear: $birthYear)
            } else {
                HomeView()
                    .onAppear { Ads.setChildDirected(Age.years(from: birthYear) < 13) }
            }
        }
    }
}
