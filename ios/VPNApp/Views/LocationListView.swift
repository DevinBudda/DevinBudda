import SwiftUI

struct LocationListView: View {
    @ObservedObject var viewModel: VPNViewModel

    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.locations, id: \\.self) { location in
                    Button(action: {
                        viewModel.selectLocation(location)
                    }) {
                        HStack {
                            Text(location)
                            Spacer()
                            if viewModel.selectedLocation == location {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(.blue)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Select Location")
        }
    }
}

#Preview {
    LocationListView(viewModel: VPNViewModel())
}
