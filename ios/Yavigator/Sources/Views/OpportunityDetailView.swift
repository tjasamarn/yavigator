import SwiftUI

struct OpportunityDetailView: View {
    let opportunity: Opportunity
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var savedStore: SavedStore
    @EnvironmentObject private var navigation: AppNavigation

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                photo
                sheet
            }
        }
        .background(Theme.background)
        .ignoresSafeArea(edges: .top)
        .navigationBarHidden(true)
        .onAppear { navigation.isShowingDetail = true }
        .onDisappear { navigation.isShowingDetail = false }
    }

    private var photo: some View {
        ZStack(alignment: .top) {
            HeroArt(theme: opportunity.theme, region: opportunity.region)

            LinearGradient(colors: [.black.opacity(0.35), .clear], startPoint: .top, endPoint: .bottom)
                .frame(height: 140)

            HStack {
                CircleButton(symbol: "chevron.left") { dismiss() }
                Spacer()
                CircleButton(symbol: savedStore.isSaved(opportunity) ? "heart.fill" : "heart", tint: savedStore.isSaved(opportunity) ? Theme.accent : .white) {
                    savedStore.toggle(opportunity)
                }
            }
            .padding(.horizontal, Theme.Spacing.lg)
            .padding(.top, 54)
        }
        .frame(height: 420)
    }

    private var sheet: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.lg) {
            HStack {
                Label(opportunity.theme.label, systemImage: opportunity.theme.symbol)
                    .font(.body(13, weight: .bold))
                    .foregroundStyle(opportunity.theme.tint)

                Spacer()

                if let days = opportunity.daysUntilDeadline {
                    Text(days >= 0 ? "Apply within \(days)d" : "Closed")
                        .font(.body(13, weight: .bold))
                        .foregroundStyle(days <= 7 && days >= 0 ? Theme.accent : Theme.textSecondary)
                }
            }

            Text(opportunity.title)
                .font(.heading(26, weight: .heavy))
                .foregroundStyle(Theme.textPrimary)

            if let location = opportunity.location {
                Label(location, systemImage: "mappin.and.ellipse")
                    .font(.body(14, weight: .semibold))
                    .foregroundStyle(Theme.textSecondary)
            }

            if opportunity.durationLabel != nil || opportunity.dateRangeLabel != nil {
                HStack(spacing: Theme.Spacing.sm) {
                    if let duration = opportunity.durationLabel {
                        DetailStatPill(symbol: "clock.fill", text: duration)
                    }
                    if let dateRange = opportunity.dateRangeLabel {
                        DetailStatPill(symbol: "calendar", text: dateRange)
                    }
                }
            }

            if savedStore.isSaved(opportunity) {
                AppliedRow(isApplied: savedStore.isApplied(opportunity)) {
                    savedStore.toggleApplied(opportunity)
                }
            }

            Divider().overlay(Theme.hairline)

            if let description = opportunity.description {
                Text(description)
                    .font(.body(15))
                    .foregroundStyle(Theme.textPrimary)
                    .lineSpacing(4)
            }

            if !opportunity.tags.isEmpty {
                TagsRow(tags: opportunity.tags, tint: opportunity.theme.tint)
            }

            if let urlString = opportunity.url, let url = URL(string: urlString) {
                Link(destination: url) {
                    HStack {
                        Text("View original listing")
                        Spacer()
                        Image(systemName: "arrow.up.right")
                    }
                    .font(.heading(16, weight: .bold))
                    .padding()
                    .background(Theme.accentGradient)
                    .foregroundStyle(.black)
                    .clipShape(Capsule())
                }
                .padding(.top, Theme.Spacing.sm)
            }
        }
        .padding(Theme.Spacing.lg)
        .padding(.top, Theme.Spacing.xl)
        .padding(.bottom, Theme.Spacing.xxl)
        .background(Theme.surface)
        .clipShape(.rect(topLeadingRadius: Theme.Radius.sheet, topTrailingRadius: Theme.Radius.sheet))
        .overlay(alignment: .top) {
            Capsule()
                .fill(Theme.hairlineStrong)
                .frame(width: 40, height: 5)
                .padding(.top, 10)
        }
        .offset(y: -28)
    }
}

private struct DetailStatPill: View {
    let symbol: String
    let text: String

    var body: some View {
        Label(text, systemImage: symbol)
            .font(.body(13, weight: .semibold))
            .foregroundStyle(Theme.textPrimary)
            .padding(.horizontal, Theme.Spacing.sm)
            .padding(.vertical, 6)
            .glassSurface(Theme.Radius.chip, tintOpacity: 0.04)
    }
}

private struct CircleButton: View {
    let symbol: String
    var tint: Color = .white
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: symbol)
                .font(.system(size: 15, weight: .bold))
                .foregroundStyle(tint)
                .frame(width: 40, height: 40)
                .glassSurface(20, tintOpacity: 0.1)
        }
    }
}

private struct AppliedRow: View {
    let isApplied: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: isApplied ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(isApplied ? Theme.accent : Theme.textSecondary)
                Text(isApplied ? "Applied" : "Mark as applied")
                    .font(.body(14, weight: .semibold))
                    .foregroundStyle(Theme.textPrimary)
                Spacer()
            }
            .padding(.horizontal, Theme.Spacing.md)
            .padding(.vertical, Theme.Spacing.sm)
            .glassSurface(Theme.Radius.tile, tintOpacity: 0.04)
        }
        .buttonStyle(.plain)
    }
}

private struct TagsRow: View {
    let tags: [String]
    let tint: Color

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Theme.Spacing.xs) {
                ForEach(tags, id: \.self) { tag in
                    Text(tag.replacingOccurrences(of: "-", with: " "))
                        .font(.body(12, weight: .semibold))
                        .padding(.horizontal, Theme.Spacing.sm)
                        .padding(.vertical, 6)
                        .background(tint.opacity(0.14))
                        .foregroundStyle(tint)
                        .clipShape(Capsule())
                }
            }
        }
    }
}
