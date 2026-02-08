import SwiftUI

struct PaymentInstructionView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Payment Instructions")
                .font(.title2)
                .bold()

            Text("1. Choose a plan (Monthly or Yearly).")
            Text("2. Tap 'Get Premium' from the Home tab.")
            Text("3. Complete payment with Apple Pay or card.")
            Text("4. Subscription activates instantly on success.")

            Spacer()
        }
        .padding()
        .navigationTitle("Payment")
    }
}

#Preview {
    PaymentInstructionView()
}
