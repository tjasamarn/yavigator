import Foundation

enum AppTab: Hashable {
    case explore, saved
}

@MainActor
final class AppNavigation: ObservableObject {
    @Published var selectedTab: AppTab = .explore
    @Published var exploreCategoryFilter: OpportunityCategory?
    @Published var isShowingDetail = false

    func openExplore(filteredBy category: OpportunityCategory? = nil) {
        exploreCategoryFilter = category
        selectedTab = .explore
    }
}
