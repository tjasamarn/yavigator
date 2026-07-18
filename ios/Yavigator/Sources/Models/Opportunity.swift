import Foundation

struct Opportunity: Identifiable, Decodable, Hashable {
    let id: UUID
    let title: String
    let description: String?
    let url: String?
    let source: String
    let location: String?
    let deadline: String?
    let startDate: String?
    let endDate: String?
    let tags: [String]
    let imageURL: URL?

    enum CodingKeys: String, CodingKey {
        case id, title, description, url, source, location, deadline, tags
        case imageURL = "image_url"
        case startDate = "start_date"
        case endDate = "end_date"
    }

    var deadlineDate: Date? {
        guard let deadline else { return nil }
        return Opportunity.dateFormatter.date(from: deadline)
    }

    var daysUntilDeadline: Int? {
        guard let deadlineDate else { return nil }
        let start = Calendar.current.startOfDay(for: Date())
        let end = Calendar.current.startOfDay(for: deadlineDate)
        return Calendar.current.dateComponents([.day], from: start, to: end).day
    }

    var startDateValue: Date? {
        guard let startDate else { return nil }
        return Opportunity.dateFormatter.date(from: startDate)
    }

    var endDateValue: Date? {
        guard let endDate else { return nil }
        return Opportunity.dateFormatter.date(from: endDate)
    }

    /// Inclusive length of the experience itself, in days — distinct from the application deadline.
    var durationDays: Int? {
        guard let start = startDateValue, let end = endDateValue else { return nil }
        let days = Calendar.current.dateComponents([.day], from: start, to: end).day ?? 0
        return days + 1
    }

    /// Short duration label, e.g. "8 days", "3 weeks", "6 months".
    var durationLabel: String? {
        guard let days = durationDays else { return nil }
        if days >= 60 {
            let months = Int((Double(days) / 30.0).rounded())
            return "\(months) month\(months == 1 ? "" : "s")"
        }
        if days >= 14 {
            let weeks = Int((Double(days) / 7.0).rounded())
            return "\(weeks) week\(weeks == 1 ? "" : "s")"
        }
        return "\(days) day\(days == 1 ? "" : "s")"
    }

    /// Compact date range label, e.g. "15 Sep – 15 Mar".
    var dateRangeLabel: String? {
        guard let start = startDateValue, let end = endDateValue else { return nil }
        return "\(Opportunity.displayFormatter.string(from: start)) – \(Opportunity.displayFormatter.string(from: end))"
    }

    var category: OpportunityCategory {
        OpportunityCategory.from(tags: tags)
    }

    var theme: OpportunityTheme {
        OpportunityTheme.from(tags: tags, category: category)
    }

    var region: OpportunityRegion {
        OpportunityRegion.from(location: location)
    }

    private static let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.timeZone = TimeZone(identifier: "UTC")
        return formatter
    }()

    private static let displayFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM"
        formatter.timeZone = TimeZone(identifier: "UTC")
        return formatter
    }()
}

enum OpportunityCategory: String {
    case volunteering = "Volunteering"
    case exchange = "Youth Exchange"
    case travelPass = "Travel Pass"
    case training = "Training"
    case culture = "Culture"
    case other = "Opportunity"

    var symbol: String {
        switch self {
        case .volunteering: return "hands.sparkles.fill"
        case .exchange: return "person.3.fill"
        case .travelPass: return "tram.fill"
        case .training: return "graduationcap.fill"
        case .culture: return "theatermasks.fill"
        case .other: return "star.fill"
        }
    }

    static func from(tags: [String]) -> OpportunityCategory {
        if tags.contains("volunteering") { return .volunteering }
        if tags.contains("youth-exchange") { return .exchange }
        if tags.contains("travel-pass") { return .travelPass }
        if tags.contains("training") || tags.contains("study-visit") { return .training }
        if tags.contains("culture") { return .culture }
        return .other
    }
}

/// The specific subject of the experience (climate, AI, cooking, animals, media…) as
/// opposed to `OpportunityCategory`, which is the broad program type (volunteering,
/// exchange…). This is what should read first on a card — theme, not town.
struct OpportunityTheme {
    let tag: String
    let label: String
    let symbol: String
    let category: OpportunityCategory

    /// Tags that describe program logistics, not subject matter — never chosen as the theme.
    private static let genericTags: Set<String> = [
        "fully-funded", "esc", "erasmus", "short-term", "medium-term", "long-term",
        "under-30", "flexible-dates", "discount", "weekend", "volunteering",
        "youth-exchange", "travel-pass", "training", "study-visit", "culture",
    ]

    private static let known: [String: (label: String, symbol: String)] = [
        "climate": ("Climate Action", "leaf.fill"),
        "environment": ("Environment", "leaf.fill"),
        "digital-skills": ("Digital Skills", "cpu.fill"),
        "ai": ("Artificial Intelligence", "cpu.fill"),
        "cooking": ("Cooking", "fork.knife"),
        "culinary": ("Culinary", "fork.knife"),
        "animals": ("Animal Welfare", "pawprint.fill"),
        "media": ("Media Literacy", "text.bubble.fill"),
        "inclusion": ("Inclusion", "figure.wave"),
        "energy": ("Renewable Energy", "bolt.fill"),
        "health": ("Mental Health", "heart.text.square.fill"),
        "social": ("Social Impact", "person.2.fill"),
        "sports": ("Sports", "figure.run"),
        "arts": ("Arts", "paintpalette.fill"),
        "music": ("Music", "music.note"),
        "language": ("Language", "character.bubble.fill"),
        "tech": ("Technology", "laptopcomputer"),
    ]

    /// Picks the most specific, subject-matter tag; falls back to the category itself.
    static func from(tags: [String], category: OpportunityCategory) -> OpportunityTheme {
        for tag in tags where !genericTags.contains(tag) {
            if let match = known[tag] {
                return OpportunityTheme(tag: tag, label: match.label, symbol: match.symbol, category: category)
            }
        }
        return OpportunityTheme(tag: category.rawValue, label: category.rawValue, symbol: category.symbol, category: category)
    }
}

/// Coarse European region, used only to give the hero art a location-flavored accent
/// (landmark glyph + hue) without reverting to a literal town photo.
enum OpportunityRegion: String {
    case southern, western, northern, central, eastern, wide

    var label: String {
        switch self {
        case .southern: return "Southern Europe"
        case .western: return "Western Europe"
        case .northern: return "Northern Europe"
        case .central: return "Central Europe"
        case .eastern: return "Eastern Europe"
        case .wide: return "EU-wide"
        }
    }

    var landmarkSymbol: String {
        switch self {
        case .southern: return "sun.max.fill"
        case .western: return "building.columns.fill"
        case .northern: return "sailboat.fill"
        case .central: return "mountain.2.fill"
        case .eastern: return "building.2.fill"
        case .wide: return "globe.europe.africa.fill"
        }
    }

    private static let countryRegions: [String: OpportunityRegion] = [
        "portugal": .southern, "greece": .southern, "croatia": .southern,
        "spain": .southern, "italy": .southern,
        "france": .western, "ireland": .western, "belgium": .western,
        "netherlands": .western, "germany": .central, "austria": .central,
        "poland": .central, "czechia": .central, "hungary": .central,
        "latvia": .eastern, "lithuania": .eastern, "estonia": .eastern,
        "denmark": .northern, "sweden": .northern, "finland": .northern, "norway": .northern,
    ]

    static func from(location: String?) -> OpportunityRegion {
        guard let location else { return .wide }
        guard let country = location.split(separator: ",").last?
            .trimmingCharacters(in: .whitespaces).lowercased() else { return .wide }
        return countryRegions[country] ?? .wide
    }
}
