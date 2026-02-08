import SwiftUI

struct ConnectButtonView: View {
    let isConnected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .fill(isConnected ? Color.green : Color.red)
                    .frame(width: 120, height: 120)

                Image(systemName: "power")
                    .font(.system(size: 36, weight: .bold))
                    .foregroundStyle(.white)
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(isConnected ? "Disconnect" : "Connect")
    }
}

#Preview {
    ConnectButtonView(isConnected: false, action: {})
}
