import SwiftUI

struct ExploreView: View {
    @EnvironmentObject private var store: OpportunityStore
    @EnvironmentObject private var navigation: AppNavigation
    @EnvironmentObject private var themeManager: ThemeManager

    @State private var searchText = ""
    @State private var regionFilter: OpportunityRegion?
    @State private var fundedOnly = false
    @State private var isShowingFilters = false

    private var isFiltering: Bool {
        navigation.exploreCategoryFilter != nil || regionFilter != nil || fundedOnly || !searchText.isEmpty
    }

    private var activeFilterCount: Int {
        [regionFilter != nil, fundedOnly].filter { $0 }.count
    }

    private var visibleOpportunities: [Opportunity] {
        store.opportunities.filter { opportunity in
            if let category = navigation.exploreCategoryFilter, opportunity.category != category { return false }
            if let regionFilter, opportunity.region != regionFilter { return false }
            if fundedOnly, !opportunity.tags.contains("fully-funded") { return false }
            if !searchText.isEmpty {
                let query = searchText.lowercased()
                let haystack = [
                    opportunity.title, opportunity.location ?? "", opportunity.theme.label,
                ] + opportunity.tags
                guard haystack.joined(separator: " ").lowercased().contains(query) else { return false }
            }
            return true
        }
    }

    private var closingSoon: [Opportunity] {
        Array(store.soonestDeadlines.prefix(5))
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    header

                    if !isFiltering && !closingSoon.isEmpty {
                        closingSoonSection
                            .padding(.top, Theme.Spacing.xl)
                    }

                    SearchBar(text: $searchText, isShowingFilters: $isShowingFilters, activeFilterCount: activeFilterCount)
                        .padding(.horizontal, Theme.Spacing.lg)
                        .padding(.top, Theme.Spacing.xl)

                    CategoryFilterBar(selected: $navigation.exploreCategoryFilter)
                        .padding(.top, Theme.Spacing.md)
                        .padding(.bottom, Theme.Spacing.md)

                    content
                        .padding(.horizontal, Theme.Spacing.lg)
                        .padding(.bottom, 120)
                }
            }
            .background(backgroundLayer)
            .navigationBarHidden(true)
            .navigationDestination(for: Opportunity.self) { opportunity in
                OpportunityDetailView(opportunity: opportunity)
            }
            .refreshable { await store.load() }
            .sheet(isPresented: $isShowingFilters) {
                FilterSheet(regionFilter: $regionFilter, fundedOnly: $fundedOnly)
                    .presentationDetents([.fraction(0.4)])
                    .presentationDragIndicator(.visible)
            }
        }
    }

    private var backgroundLayer: some View {
        ZStack {
            Theme.background
            Theme.Glow.radial(Theme.accentTurquoise, opacity: 0.16)
                .frame(width: 440, height: 440)
                .offset(x: 140, y: -260)
                .blur(radius: 10)
            Theme.Glow.radial(Theme.accentYellow, opacity: 0.1)
                .frame(width: 360, height: 360)
                .offset(x: -160, y: 120)
                .blur(radius: 14)
        }
        .ignoresSafeArea()
    }

    private var header: some View {
        HStack(alignment: .top, spacing: Theme.Spacing.md) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Hi, Explorer")
                    .font(.body(13, weight: .semibold))
                    .foregroundStyle(Theme.textSecondary)
                Text("Where to next?")
                    .font(.heading(30, weight: .heavy))
                    .foregroundStyle(Theme.textPrimary)
            }

            Spacer()

            ThemeModeSwitch(mode: $themeManager.mode)

            Image("Mascot")
                .resizable()
                .scaledToFill()
                .frame(width: 46, height: 46)
                .clipShape(Circle())
                .overlay { Circle().strokeBorder(Theme.hairlineStrong) }
        }
        .padding(.horizontal, Theme.Spacing.lg)
        .padding(.top, Theme.Spacing.md)
    }

    private var closingSoonSection: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.md) {
            HStack {
                Label("Closing soon", systemImage: "clock.fill")
                    .font(.heading(15, weight: .bold))
                    .foregroundStyle(Theme.textPrimary)
                Spacer()
                Text("\(closingSoon.count)")
                    .font(.heading(13, weight: .bold))
                    .foregroundStyle(.black)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(Theme.accentGradient, in: Capsule())
            }
            .padding(.horizontal, Theme.Spacing.lg)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: Theme.Spacing.md) {
                    ForEach(closingSoon) { opportunity in
                        NavigationLink(value: opportunity) {
                            UrgentCard(opportunity: opportunity)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, Theme.Spacing.lg)
            }
        }
    }

    @ViewBuilder
    private var content: some View {
        switch store.loadState {
        case .loading:
            VStack(spacing: Theme.Spacing.lg) {
                ForEach(0..<2, id: \.self) { _ in SkeletonCard() }
            }
        case .error(let message):
            StateMessage(icon: "wifi.slash", title: "Couldn't load opportunities", message: message)
        case .empty:
            StateMessage(icon: "airplane.departure", title: "No opportunities yet", message: "Check back soon — new ones are added regularly.")
        case .loaded:
            if visibleOpportunities.isEmpty {
                StateMessage(icon: "line.3.horizontal.decrease.circle", title: "No matches", message: "Try a different search term or filter.")
            } else {
                LazyVStack(spacing: Theme.Spacing.lg) {
                    ForEach(visibleOpportunities) { opportunity in
                        NavigationLink(value: opportunity) {
                            OpportunityCardView(opportunity: opportunity)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }
}

private struct UrgentCard: View {
    let opportunity: Opportunity

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
            HeroArt(theme: opportunity.theme, region: opportunity.region)
                .frame(width: 180, height: 120)
                .clipShape(RoundedRectangle(cornerRadius: Theme.Radius.tile, style: .continuous))

            Text(opportunity.title)
                .font(.heading(13, weight: .bold))
                .foregroundStyle(Theme.textPrimary)
                .lineLimit(2)
                .frame(width: 180, alignment: .leading)

            if let duration = opportunity.durationLabel {
                Label(duration, systemImage: "clock.fill")
                    .font(.body(11, weight: .semibold))
                    .foregroundStyle(Theme.textSecondary)
            }
        }
        .padding(10)
        .glassSurface(Theme.Radius.tile + 6, tintOpacity: 0.03)
    }
}

/// Temporary A/B control so the dark-glass and light-illustrated palettes can be
/// compared live in-app. Remove once a direction is picked.
struct ThemeModeSwitch: View {
    @Binding var mode: ThemeMode

    var body: some View {
        HStack(spacing: 2) {
            ForEach(ThemeMode.allCases) { option in
                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.85)) { mode = option }
                } label: {
                    Text(option.label)
                        .font(.body(11, weight: .bold))
                        .foregroundStyle(mode == option ? .black : Theme.textSecondary)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background {
                            if mode == option {
                                Capsule().fill(Theme.accentGradient)
                            }
                        }
                }
                .buttonStyle(.plain)
            }
        }
        .padding(3)
        .glassSurface(30, tintOpacity: 0.03)
    }
}

struct SearchBar: View {
    @Binding var text: String
    @Binding var isShowingFilters: Bool
    let activeFilterCount: Int
    @FocusState private var isFocused: Bool

    var body: some View {
        HStack(spacing: Theme.Spacing.sm) {
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(Theme.textSecondary)

                TextField("Search theme, city, tag…", text: $text)
                    .font(.body(15, weight: .medium))
                    .foregroundStyle(Theme.textPrimary)
                    .tint(Theme.accent)
                    .focused($isFocused)
                    .submitLabel(.search)

                if !text.isEmpty {
                    Button {
                        text = ""
                        isFocused = false
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 14))
                            .foregroundStyle(Theme.textTertiary)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, Theme.Spacing.md)
            .padding(.vertical, 12)
            .glassSurface(Theme.Radius.tile, tintOpacity: 0.03)

            Button {
                isShowingFilters = true
            } label: {
                ZStack(alignment: .topTrailing) {
                    Image(systemName: "slider.horizontal.3")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(Theme.textPrimary)
                        .frame(width: 46, height: 46)
                        .glassSurface(Theme.Radius.tile, tintOpacity: 0.03)

                    if activeFilterCount > 0 {
                        Circle()
                            .fill(Theme.accentGradient)
                            .frame(width: 9, height: 9)
                            .offset(x: -4, y: 4)
                    }
                }
            }
            .buttonStyle(.plain)
        }
    }
}

private struct FilterSheet: View {
    @Binding var regionFilter: OpportunityRegion?
    @Binding var fundedOnly: Bool
    @Environment(\.dismiss) private var dismiss

    private let regions: [OpportunityRegion] = [.southern, .western, .northern, .central, .eastern, .wide]

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.lg) {
            HStack {
                Text("Filters")
                    .font(.heading(20, weight: .bold))
                    .foregroundStyle(Theme.textPrimary)
                Spacer()
                if regionFilter != nil || fundedOnly {
                    Button("Reset") {
                        regionFilter = nil
                        fundedOnly = false
                    }
                    .font(.body(14, weight: .semibold))
                    .foregroundStyle(Theme.accent)
                }
            }

            VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                Text("Region")
                    .font(.body(13, weight: .bold))
                    .foregroundStyle(Theme.textSecondary)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: Theme.Spacing.sm) {
                        ForEach(regions, id: \.self) { region in
                            FilterChip(
                                title: region.label,
                                symbol: region.landmarkSymbol,
                                isSelected: regionFilter == region
                            ) {
                                regionFilter = regionFilter == region ? nil : region
                            }
                        }
                    }
                }
            }

            Toggle(isOn: $fundedOnly) {
                Text("Fully funded only")
                    .font(.body(15, weight: .semibold))
                    .foregroundStyle(Theme.textPrimary)
            }
            .tint(Theme.accent)

            Spacer()

            Button {
                dismiss()
            } label: {
                Text("Show results")
                    .font(.heading(16, weight: .bold))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, Theme.Spacing.md)
                    .background(Theme.accentGradient, in: Capsule())
                    .foregroundStyle(.black)
            }
        }
        .padding(Theme.Spacing.lg)
        .padding(.top, Theme.Spacing.md)
        .background(Theme.background)
    }
}

struct CategoryFilterBar: View {
    @Binding var selected: OpportunityCategory?
    private let categories: [OpportunityCategory] = [.volunteering, .exchange, .travelPass, .training, .culture]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Theme.Spacing.sm) {
                FilterChip(title: "All", symbol: "square.grid.2x2.fill", isSelected: selected == nil) {
                    selected = nil
                }
                ForEach(categories, id: \.self) { category in
                    FilterChip(
                        title: category.rawValue,
                        symbol: category.symbol,
                        isSelected: selected == category
                    ) {
                        selected = selected == category ? nil : category
                    }
                }
            }
            .padding(.horizontal, Theme.Spacing.lg)
        }
    }
}

private struct FilterChip: View {
    let title: String
    let symbol: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Label(title, systemImage: symbol)
                .font(.body(13, weight: .semibold))
                .padding(.horizontal, Theme.Spacing.md)
                .padding(.vertical, 10)
                .foregroundStyle(isSelected ? .black : Theme.textPrimary)
                .background {
                    if isSelected {
                        Capsule().fill(Theme.accentGradient)
                    }
                }
                .glassSurface(30, tintOpacity: isSelected ? 0 : 0.03)
        }
    }
}

struct StateMessage: View {
    let icon: String
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: Theme.Spacing.md) {
            Image(systemName: icon)
                .font(.system(size: 40))
                .foregroundStyle(Theme.textPrimary)
            Text(title)
                .font(.heading(18))
                .foregroundStyle(Theme.textPrimary)
            Text(message)
                .font(.body(15))
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, Theme.Spacing.xxl)
        .padding(.horizontal, Theme.Spacing.xl)
    }
}

struct SkeletonCard: View {
    @State private var isAnimating = false

    var body: some View {
        VStack(spacing: 0) {
            RoundedRectangle(cornerRadius: 0).frame(height: 280)
            VStack(alignment: .leading, spacing: 8) {
                RoundedRectangle(cornerRadius: 4).frame(width: 100, height: 10)
                RoundedRectangle(cornerRadius: 4).frame(height: 18)
                RoundedRectangle(cornerRadius: 4).frame(width: 160, height: 12)
            }
            .padding(Theme.Spacing.lg)
        }
        .foregroundStyle(Color.white.opacity(isAnimating ? 0.06 : 0.12))
        .background(Theme.surface)
        .clipShape(RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous))
        .onAppear {
            withAnimation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true)) {
                isAnimating = true
            }
        }
    }
}

#Preview {
    ExploreView()
        .environmentObject(OpportunityStore())
        .environmentObject(SavedStore())
        .environmentObject(AppNavigation())
        .environmentObject(ThemeManager())
}
