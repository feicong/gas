import SwiftUI
import UsageCore

struct ProviderIcon: View {
    let provider: ProviderID
    var size: CGFloat = 14

    var body: some View {
        if let name = assetName {
            Image(name)
                .renderingMode(.template)
                .resizable()
                .interpolation(.high)
                .frame(width: size * glyphScale, height: size * glyphScale)
                .frame(width: size, height: size)
                .foregroundStyle(tint)
        } else {
            Text(provider.glyph)
                .font(.system(size: size * 0.85, weight: .semibold))
                .frame(width: size, height: size)
                .foregroundStyle(tint)
        }
    }

    /// Optical scale per template glyph so every provider logo reads at the same visual weight.
    private var glyphScale: CGFloat {
        switch provider {
        case .claude: return 1.3
        case .gemini: return 1.05
        default: return 1.0
        }
    }

    private var tint: Color {
        provider == .claude ? Color(red: 0.85, green: 0.47, blue: 0.34) : .primary
    }

    private var assetName: String? {
        switch provider {
        case .claude: return "ClaudeIcon"
        case .openai: return "OpenAIIcon"
        case .gemini: return "GeminiIcon"
        case .xai: return nil
        }
    }
}
