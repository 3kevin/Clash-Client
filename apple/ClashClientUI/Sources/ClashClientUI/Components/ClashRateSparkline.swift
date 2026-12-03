import SwiftUI

// iOS 14: Canvas is iOS 15+; draw the same sparkline with GeometryReader + Path.
struct ClashRateSparkline: View {
    struct Series {
        let values: [Double]
        let tint: Color
    }

    let series: [Series]

    var body: some View {
        GeometryReader { geo in
            let size = geo.size
            ZStack {
                ForEach(Array(series.enumerated()), id: \.offset) { _, entry in
                    if entry.values.count >= 2 {
                        let step = size.width / CGFloat(entry.values.count - 1)
                        let line = Path { line in
                            for (index, value) in entry.values.enumerated() {
                                let point = CGPoint(
                                    x: CGFloat(index) * step,
                                    y: size.height - CGFloat(value) * size.height
                                )
                                index == 0
                                    ? line.move(to: point)
                                    : line.addLine(to: point)
                            }
                        }
                        let fill = Path { p in
                            p.addPath(line)
                            p.addLine(to: CGPoint(x: size.width, y: size.height))
                            p.addLine(to: CGPoint(x: 0, y: size.height))
                            p.closeSubpath()
                        }
                        fill.fill(
                            LinearGradient(
                                colors: [
                                    entry.tint.opacity(0.24),
                                    entry.tint.opacity(0.02),
                                ],
                                startPoint: .zero,
                                endPoint: UnitPoint(x: 0, y: 1)
                            )
                        )
                        line.stroke(entry.tint.opacity(0.9), lineWidth: 1.5)
                    }
                }
            }
        }
        .drawingGroup()
    }
}
