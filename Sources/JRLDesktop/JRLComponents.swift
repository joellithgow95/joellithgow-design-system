import SwiftUI

/// A faint grid behind a heading or an empty state.
public struct JRLGrid: View {
    public init() {}

    public var body: some View {
        Canvas { context, size in
            var lines = Path()
            for x in stride(from: 0.5, to: size.width, by: JRLDesktopMetrics.gridStep) {
                lines.move(to: CGPoint(x: x, y: 0))
                lines.addLine(to: CGPoint(x: x, y: size.height))
            }
            for y in stride(from: 0.5, to: size.height, by: JRLDesktopMetrics.gridStep) {
                lines.move(to: CGPoint(x: 0, y: y))
                lines.addLine(to: CGPoint(x: size.width, y: y))
            }
            context.stroke(lines, with: .color(JRLColor.accent.opacity(JRLDesktopMetrics.gridOpacity)), lineWidth: 1)
        }
        .background(JRLColor.bg)
        .accessibilityHidden(true)
        .allowsHitTesting(false)
    }
}

public struct JRLAction: ButtonStyle {
    @Environment(\.isEnabled) private var enabled
    @Environment(\.isFocused) private var focused
    private let fill: Color

    public init(fill: Color = JRLColor.accent2) {
        self.fill = fill
    }

    public func makeBody(configuration: Configuration) -> some View {
        let pressed = configuration.isPressed
        configuration.label
            .font(.callout.weight(.semibold))
            .foregroundStyle(enabled ? JRLColor.onAccent : JRLColor.textMuted)
            .padding(.horizontal, 12)
            .padding(.vertical, 7)
            .jrlPanel(enabled ? fill : JRLColor.surface,
                      depth: enabled && !pressed ? 2 : 0,
                      border: enabled ? JRLColor.border : JRLColor.borderSubtle)
            .overlay {
                if focused {
                    RoundedRectangle(cornerRadius: JRLDesktopMetrics.cornerRadius + 3)
                        .strokeBorder(JRLColor.focus, lineWidth: 2).padding(-3)
                }
            }
            .offset(x: pressed ? 2 : 0, y: pressed ? 2 : 0)
    }
}

public extension View {
    func jrlPanel(_ fill: Color = JRLColor.surface, depth: CGFloat = 0,
                  border: Color = JRLColor.border) -> some View {
        let shape = RoundedRectangle(cornerRadius: JRLDesktopMetrics.cornerRadius)
        return background(fill, in: shape)
            .overlay(shape.strokeBorder(border, lineWidth: JRLDesktopMetrics.borderWidth).allowsHitTesting(false))
            .background {
                if depth > 0 {
                    shape.fill(JRLColor.shadow).offset(x: depth, y: depth).allowsHitTesting(false)
                }
            }
    }
}
