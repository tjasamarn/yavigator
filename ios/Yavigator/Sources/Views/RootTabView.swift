import SwiftUI

struct RootTabView: View {
    @EnvironmentObject private var navigation: AppNavigation
    @EnvironmentObject private var opportunityStore: OpportunityStore

    var body: some View {
        ZStack(alignment: .bottom) {
            Theme.background.ignoresSafeArea()

            Group {
                switch navigation.selectedTab {
                case .explore:
                    ExploreView()
                case .saved:
                    SavedView()
                }
            }

            if !navigation.isShowingDetail {
                FloatingTabBar(selection: $navigation.selectedTab)
                    .padding(.horizontal, Theme.Spacing.xxl)
                    .padding(.bottom, Theme.Spacing.sm)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .animation(.spring(response: 0.35, dampingFraction: 0.85), value: navigation.isShowingDetail)
        .task { await opportunityStore.loadIfNeeded() }
    }
}

private struct FloatingTabBar: View {
    @Binding var selection: AppTab
    @Namespace private var indicator

    private let items: [(tab: AppTab, symbol: String, label: String)] = [
        (.explore, "safari.fill", "Explore"),
        (.saved, "bookmark.fill", "Saved")
    ]

    var body: some View {
        HStack(spacing: 0) {
            ForEach(items, id: \.tab) { item in
                Button {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                        selection = item.tab
                    }
                } label: {
                    tabButton(item)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(6)
        .glassSurface(30, tint: .white, tintOpacity: 0.05)
        .themeShadow()
    }

    @ViewBuilder
    private func tabButton(_ item: (tab: AppTab, symbol: String, label: String)) -> some View {
        let isSelected = selection == item.tab
        HStack(spacing: 8) {
            Image(systemName: item.symbol)
                .font(.system(size: 15, weight: .semibold))
            if isSelected {
                Text(item.label)
                    .font(.heading(14, weight: .bold))
                    .transition(.opacity.combined(with: .scale(scale: 0.9, anchor: .leading)))
            }
        }
        .foregroundStyle(isSelected ? Color.black : Theme.textSecondary)
        .padding(.vertical, 14)
        .padding(.horizontal, isSelected ? 20 : 18)
        .frame(maxWidth: .infinity)
        .background {
            if isSelected {
                Capsule()
                    .fill(Theme.accentGradient)
                    .matchedGeometryEffect(id: "tab", in: indicator)
            }
        }
    }
}
