import Foundation

struct Plan: Hashable {
    let id: String
    let name: String
    let price: String
    let description: String
}

struct VPNViewModel {
    var isConnected = false
    var selectedLocation = "Germany"
    var connectionStatus = "Not Connected"
    var selectedPlanId = "free"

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

    mutating func toggleConnection() {
        isConnected.toggle()
        connectionStatus = isConnected ? "Connected" : "Not Connected"
    }

    mutating func selectLocation(_ location: String) {
        selectedLocation = location
    }

    mutating func selectPlan(_ planId: String) {
        selectedPlanId = planId
    }
}

var viewModel = VPNViewModel()

print("Initial status:", viewModel.connectionStatus)
viewModel.toggleConnection()
print("After toggle:", viewModel.connectionStatus)

viewModel.selectLocation("Japan")
print("Selected location:", viewModel.selectedLocation)

viewModel.selectPlan("pro-monthly")
print("Selected plan:", viewModel.selectedPlanId)
print("Available plans:", viewModel.plans.map { $0.name }.joined(separator: ", "))
