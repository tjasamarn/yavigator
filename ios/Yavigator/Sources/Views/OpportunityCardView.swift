import SwiftUI

struct OpportunityCardView: View {
    let opportunity: Opportunity
    var showAppliedToggle: Bool = false
    @EnvironmentObject private var savedStore: SavedStore

    var body: some View {
        ZStack(alignment: .bottom) {
            HeroArt(theme: opportunity.theme, region: opportunity.region)
                .frame(height: 320)

            LinearGradient(
                colors: [.clear, .black.opacity(0.15), .black.opacity(0.78)],
                startPoint: .top,
                endPoint: .bottom
            )

            VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                if opportunity.durationLabel != nil || opportunity.location != nil {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 6) {
                            if let duration = opportunity.durationLabel {
                                InfoPill(symbol: "clock.fill", text: duration)
                            }
                            if let dateRange = opportunity.dateRangeLabel {
                                InfoPill(symbol: "calendar", text: dateRange)
                            }
                            if let location = opportunity.location {
                                InfoPill(symbol: "mappin.and.ellipse", text: location)
                            }
                        }
                    }
                }

                Text(opportunity.title)
                    .font(.heading(20, weight: .bold))
                    .foregroundStyle(.white)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)

                if showAppliedToggle {
                    AppliedToggle(isApplied: savedStore.isApplied(opportunity)) {
                        savedStore.toggleApplied(opportunity)
                    }
                    .padding(.top, 2)
                }
            }
            .padding(Theme.Spacing.lg)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .overlay(alignment: .top) {
            HStack {
                ThemePill(theme: opportunity.theme)
                Spacer()
                SaveButton(isSaved: savedStore.isSaved(opportunity)) {
                    savedStore.toggle(opportunity)
                }
            }
            .padding(Theme.Spacing.md)
        }
        .clipShape(RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous)
                .strokeBorder(Theme.hairlineStrong, lineWidth: 1)
        }
        .themeShadow()
    }
}

private struct ThemePill: View {
    let theme: OpportunityTheme

    var body: some View {
        Label(theme.label.uppercased(), systemImage: theme.symbol)
            .font(.body(11, weight: .heavy))
            .tracking(0.4)
            .foregroundStyle(.white)
            .padding(.horizontal, Theme.Spacing.sm)
            .padding(.vertical, 6)
            .glassSurface(30, tintOpacity: 0.08)
    }
}

private struct InfoPill: View {
    let symbol: String
    let text: String

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: symbol)
                .font(.system(size: 10, weight: .bold))
            Text(text.uppercased())
                .font(.body(10, weight: .bold))
                .tracking(0.3)
                .lineLimit(1)
        }
        .foregroundStyle(.white.opacity(0.85))
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .glassSurface(30, tintOpacity: 0.06)
    }
}

private struct SaveButton: View {
    let isSaved: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: isSaved ? "heart.fill" : "heart")
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(isSaved ? Theme.accent : .white)
                .frame(width: 32, height: 32)
                .glassSurface(16, tintOpacity: 0.08)
        }
        .buttonStyle(.plain)
    }
}

private struct AppliedToggle: View {
    let isApplied: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Label(isApplied ? "Applied" : "Mark as applied", systemImage: isApplied ? "checkmark.circle.fill" : "circle")
                .font(.body(12, weight: .semibold))
                .foregroundStyle(isApplied ? .black : .white)
                .padding(.horizontal, Theme.Spacing.md)
                .padding(.vertical, 8)
                .background {
                    if isApplied {
                        Capsule().fill(Theme.accentGradient)
                    }
                }
                .glassSurface(30, tintOpacity: isApplied ? 0 : 0.1)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ScrollView {
        VStack(spacing: 20) {
            OpportunityCardView(
                opportunity: Opportunity(
                    id: UUID(),
                    title: "European Solidarity Corps: Youth Worker in Lisbon",
                    description: "6-month volunteering placement, all costs covered.",
                    url: "https://europa.eu",
                    source: "web:europa.eu",
                    location: "Lisbon, Portugal",
                    deadline: "2026-07-22",
                    startDate: "2026-09-15",
                    endDate: "2027-03-15",
                    tags: ["volunteering", "fully-funded"],
                    imageURL: nil
                ),
                showAppliedToggle: true
            )
        }
        .padding()
    }
    .background(Theme.background)
    .environmentObject(SavedStore())
    .environmentObject(ThemeManager())
}
