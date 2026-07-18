import Foundation

@MainActor
final class OpportunityStore: ObservableObject {
    @Published private(set) var opportunities: [Opportunity] = []
    @Published private(set) var loadState: LoadState = .loading

    enum LoadState {
        case loading, loaded, empty, error(String)
    }

    private let service = SupabaseService()
    private var didLoadOnce = false

    func loadIfNeeded() async {
        guard !didLoadOnce else { return }
        didLoadOnce = true
        await load()
    }

    func load() async {
        loadState = .loading
        do {
            let results = try await service.fetchOpportunities()
            opportunities = results
            loadState = results.isEmpty ? .empty : .loaded
        } catch {
            loadState = .error(error.localizedDescription)
        }
    }

    var soonestDeadlines: [Opportunity] {
        opportunities
            .filter { ($0.daysUntilDeadline ?? -1) >= 0 }
            .sorted { ($0.daysUntilDeadline ?? .max) < ($1.daysUntilDeadline ?? .max) }
    }
}
