import SwiftUI

struct PlanCardView: View {
    let plan: Plan
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 8) {
                Text(plan.name)
                    .font(.headline)
                Text(plan.price)
                    .font(.title3)
                    .bold()
                Text(plan.description)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding()
            .frame(width: 160, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(isSelected ? Color.blue.opacity(0.15) : Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(isSelected ? Color.blue : Color.clear, lineWidth: 2)
                    )
                    .shadow(color: .black.opacity(0.05), radius: 6, x: 0, y: 4)
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    PlanCardView(plan: Plan(id: "free", name: "Free", price: "$0", description: "Basic"), isSelected: true, action: {})
}
