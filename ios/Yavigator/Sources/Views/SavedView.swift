import SwiftUI

struct SavedView: View {
    @EnvironmentObject private var store: OpportunityStore
    @EnvironmentObject private var savedStore: SavedStore
    @EnvironmentObject private var navigation: AppNavigation

    private var savedOpportunities: [Opportunity] {
        store.opportunities.filter { savedStore.isSaved($0) }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    header

                    if savedOpportunities.isEmpty {
                        emptyState
                    } else {
                        LazyVStack(spacing: Theme.Spacing.lg) {
                            ForEach(savedOpportunities) { opportunity in
                                NavigationLink(value: opportunity) {
                                    OpportunityCardView(opportunity: opportunity, showAppliedToggle: true)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, Theme.Spacing.lg)
                        .padding(.bottom, 120)
                    }
                }
            }
            .background(backgroundLayer)
            .navigationBarHidden(true)
            .navigationDestination(for: Opportunity.self) { opportunity in
                OpportunityDetailView(opportunity: opportunity)
            }
        }
    }

    private var backgroundLayer: some View {
        ZStack {
            Theme.background
            Theme.Glow.radial(Theme.accentYellow, opacity: 0.12)
                .frame(width: 420, height: 420)
                .offset(x: -140, y: -220)
                .blur(radius: 10)
            Theme.Glow.radial(Theme.accentTurquoise, opacity: 0.1)
                .frame(width: 340, height: 340)
                .offset(x: 160, y: 160)
                .blur(radius: 14)
        }
        .ignoresSafeArea()
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("SAVED")
                .font(.body(12, weight: .heavy))
                .tracking(2)
                .foregroundStyle(Theme.accent)

            HStack {
                Text("Your shortlist")
                    .font(.heading(28, weight: .heavy))
                    .foregroundStyle(Theme.textPrimary)
                Spacer()
                if !savedOpportunities.isEmpty {
                    let appliedCount = savedOpportunities.filter { savedStore.isApplied($0) }.count
                    Text("\(appliedCount) applied")
                        .font(.body(12, weight: .semibold))
                        .foregroundStyle(Theme.textSecondary)
                        .padding(.horizontal, Theme.Spacing.sm)
                        .padding(.vertical, 6)
                        .glassSurface(30, tintOpacity: 0.04)
                }
            }
        }
        .padding(.horizontal, Theme.Spacing.lg)
        .padding(.top, Theme.Spacing.xl)
        .padding(.bottom, Theme.Spacing.lg)
    }

    private var emptyState: some View {
        VStack(spacing: Theme.Spacing.lg) {
            Image("Mascot")
                .resizable()
                .scaledToFill()
                .frame(width: 88, height: 88)
                .clipShape(Circle())
                .overlay { Circle().strokeBorder(Theme.hairlineStrong) }

            StateMessage(
                icon: "heart",
                title: "Nothing saved yet",
                message: "Tap the heart on any opportunity to save it here."
            )

            Button {
                navigation.openExplore()
            } label: {
                Text("Browse opportunities")
                    .font(.heading(15, weight: .bold))
                    .padding(.horizontal, Theme.Spacing.xl)
                    .padding(.vertical, Theme.Spacing.md)
                    .background(Theme.accentGradient, in: Capsule())
                    .foregroundStyle(.black)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.top, Theme.Spacing.xl)
    }
}

#Preview {
    SavedView()
        .environmentObject(OpportunityStore())
        .environmentObject(SavedStore())
        .environmentObject(AppNavigation())
}
