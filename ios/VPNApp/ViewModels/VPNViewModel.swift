import Foundation

final class VPNViewModel: ObservableObject {
    @Published var isConnected = false
    @Published var selectedLocation = "Germany"
    @Published var connectionStatus = "Not Connected"
    @Published var selectedPlanId = "free"

    let locations = [
        "Germany",
        "United Kingdom",
        "United States",
        "Czech Republic",
        "Turkey",
        "Mexico",
        "Thailand",
        "Greece",
        "Japan"
    ]

    let plans: [Plan] = [
        Plan(id: "free", name: "Free", price: "$0", description: "Basic speed, limited locations"),
        Plan(id: "pro-monthly", name: "1 Month", price: "$9.99", description: "Unlimited speed & locations"),
        Plan(id: "pro-yearly", name: "12 Months", price: "$59.99", description: "Best value with premium support")
    ]

    func toggleConnection() {
        isConnected.toggle()
        connectionStatus = isConnected ? "Connected" : "Not Connected"
    }

    func selectLocation(_ location: String) {
        selectedLocation = location
    }
}
