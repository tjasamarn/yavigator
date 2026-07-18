import Foundation

@MainActor
final class SavedStore: ObservableObject {
    @Published private(set) var savedIDs: Set<UUID>
    @Published private(set) var appliedIDs: Set<UUID>

    private let defaultsKey = "yavigator.savedOpportunityIDs"
    private let appliedDefaultsKey = "yavigator.appliedOpportunityIDs"

    init() {
        let stored = UserDefaults.standard.stringArray(forKey: defaultsKey) ?? []
        savedIDs = Set(stored.compactMap(UUID.init))

        let appliedStored = UserDefaults.standard.stringArray(forKey: appliedDefaultsKey) ?? []
        appliedIDs = Set(appliedStored.compactMap(UUID.init))
    }

    func isSaved(_ opportunity: Opportunity) -> Bool {
        savedIDs.contains(opportunity.id)
    }

    func toggle(_ opportunity: Opportunity) {
        if savedIDs.contains(opportunity.id) {
            savedIDs.remove(opportunity.id)
            appliedIDs.remove(opportunity.id)
            persistApplied()
        } else {
            savedIDs.insert(opportunity.id)
        }
        persistSaved()
    }

    func isApplied(_ opportunity: Opportunity) -> Bool {
        appliedIDs.contains(opportunity.id)
    }

    func toggleApplied(_ opportunity: Opportunity) {
        if appliedIDs.contains(opportunity.id) {
            appliedIDs.remove(opportunity.id)
        } else {
            appliedIDs.insert(opportunity.id)
        }
        persistApplied()
    }

    private func persistSaved() {
        UserDefaults.standard.set(savedIDs.map(\.uuidString), forKey: defaultsKey)
    }

    private func persistApplied() {
        UserDefaults.standard.set(appliedIDs.map(\.uuidString), forKey: appliedDefaultsKey)
    }
}
