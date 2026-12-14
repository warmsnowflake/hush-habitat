import SwiftUI

@main
struct HushHabitatApp: App {
    @State private var viewModel = HabitatViewModel()

    var body: some Scene {
        WindowGroup {
            RootHabitatView(viewModel: viewModel)
                #if os(macOS)
                .frame(minWidth: 820, minHeight: 560)
                #endif
        }
        #if os(macOS)
        .defaultSize(width: 1100, height: 720)
        #endif
    }
}
