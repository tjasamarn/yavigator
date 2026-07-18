import SwiftUI

@main
struct YavigatorApp: App {
    @StateObject private var opportunityStore = OpportunityStore()
    @StateObject private var savedStore = SavedStore()
    @StateObject private var navigation = AppNavigation()
    @StateObject private var themeManager = ThemeManager()

    var body: some Scene {
        WindowGroup {
            RootTabView()
                .environmentObject(opportunityStore)
                .environmentObject(savedStore)
                .environmentObject(navigation)
                .environmentObject(themeManager)
                // Theme colors are resolved from static `Theme` state, not observed
                // directly by SwiftUI — `.id` forces a full rebuild on toggle so every
                // view re-reads the new palette instead of keeping stale colors.
                .id(themeManager.mode)
                .preferredColorScheme(themeManager.mode == .dark ? .dark : .light)
        }
    }
}
