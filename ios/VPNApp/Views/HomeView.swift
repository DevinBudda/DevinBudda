import SwiftUI

struct HomeView: View {
    @ObservedObject var viewModel: VPNViewModel

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                headerSection
                statusCard
                planSection
                quickActions
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
    }

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("VPN APP")
                .font(.system(size: 22, weight: .bold))
            Text("Secure browsing with no limits")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var statusCard: some View {
        VStack(spacing: 16) {
            Image(systemName: "infinity")
                .font(.system(size: 40, weight: .bold))
                .foregroundStyle(.blue)

            ConnectButtonView(isConnected: viewModel.isConnected) {
                viewModel.toggleConnection()
            }

            VStack(spacing: 4) {
                Text(viewModel.connectionStatus)
                    .font(.headline)
                Text("Location: \(viewModel.selectedLocation)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(Color.white)
                .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: 6)
        )
    }

    private var planSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Choose your plan")
                .font(.headline)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(viewModel.plans) { plan in
                        PlanCardView(plan: plan, isSelected: plan.id == viewModel.selectedPlanId) {
                            viewModel.selectedPlanId = plan.id
                        }
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var quickActions: some View {
        VStack(spacing: 12) {
            Button(action: {}) {
                HStack {
                    Image(systemName: "crown")
                    Text("Get Premium")
                        .font(.headline)
                    Spacer()
                    Image(systemName: "chevron.right")
                        .foregroundStyle(.secondary)
                }
                .padding()
                .background(RoundedRectangle(cornerRadius: 16).fill(Color.blue))
                .foregroundStyle(.white)
            }

            Button(action: {}) {
                HStack {
                    Image(systemName: "questionmark.circle")
                    Text("How to pay")
                        .font(.headline)
                    Spacer()
                    Image(systemName: "chevron.right")
                        .foregroundStyle(.secondary)
                }
                .padding()
                .background(RoundedRectangle(cornerRadius: 16).fill(Color.white))
            }
        }
    }
}

#Preview {
    HomeView(viewModel: VPNViewModel())
}
