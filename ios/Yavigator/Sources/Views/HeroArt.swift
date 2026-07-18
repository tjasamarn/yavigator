import SwiftUI

/// The visual identity of a card: theme (subject matter) first, location second.
///
/// This intentionally does not show a photo of the town — two cards in the same city
/// but different programs (e.g. a cooking exchange vs. a climate exchange) should not
/// look identical. Built from layered SF Symbols + gradients as a stand-in; swap the
/// body for real per-theme illustration assets later without touching call sites.
struct HeroArt: View {
    let theme: OpportunityTheme
    let region: OpportunityRegion

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                theme.gradient

                // Soft decorative blobs for depth, echoing the flat-illustration reference.
                Circle()
                    .fill(.white.opacity(0.10))
                    .frame(width: proxy.size.width * 0.9)
                    .offset(x: proxy.size.width * 0.45, y: -proxy.size.height * 0.35)
                Circle()
                    .fill(.black.opacity(0.08))
                    .frame(width: proxy.size.width * 0.7)
                    .offset(x: -proxy.size.width * 0.4, y: proxy.size.height * 0.4)

                // Region landmark glyph, watermark-scale in the far corner — a location hint,
                // not the headline.
                Image(systemName: region.landmarkSymbol)
                    .font(.system(size: proxy.size.width * 0.32, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.10))
                    .offset(x: proxy.size.width * 0.28, y: proxy.size.height * 0.3)

                // Theme glyph, front and center — this is what should register first.
                Image(systemName: theme.symbol)
                    .font(.system(size: proxy.size.width * 0.22, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.9))
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
        }
    }
}

#Preview {
    HStack(spacing: 12) {
        HeroArt(
            theme: .from(tags: ["youth-exchange", "climate"], category: .exchange),
            region: .southern
        )
        HeroArt(
            theme: .from(tags: ["volunteering", "cooking"], category: .volunteering),
            region: .central
        )
    }
    .frame(height: 220)
    .padding()
    .background(Theme.background)
}
