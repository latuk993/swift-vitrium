import SwiftUI

struct ContentView: View {
    @State private var rentagleWidth: CGFloat = 300.0
    @State private var rentagleHeight: CGFloat = 300.0

    var body: some View {
        ZStack {
            GlobalBackground()

            VStack(spacing: 20) {
                VStack(spacing: 4) {
                    Text("Vitrium")
                        .font(.largeTitle.bold())

                    Text("оч надо для анализа")
                        .font(.system(size: 16, weight: .medium))
                }

                ZStack {
                    GridBackground()
                    GlassSurface(
                        rentagleWidth: rentagleWidth,
                        rentagleHeight: rentagleHeight
                    )
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)

                ModifierSlider(
                    rentagleWidth: $rentagleWidth,
                    rentagleHeight: $rentagleHeight
                )
            }
            .padding()
        }.preferredColorScheme(.light)
    }
}

struct GlobalBackground: View {
    var body: some View {
        Canvas { context, size in 
            let rect = CGRect(origin: .zero, size: size)
            context.fill(Path(rect), with: .color(.white))
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .ignoresSafeArea()
    }
}

struct GridBackground: View {
    var body: some View {
        Canvas { context, size in 
            var path = Path()

            for x in stride(from: 0, through: size.width, by: 20) {
                path.move(to: CGPoint(x: x, y: 0))
                path.addLine(to: CGPoint(x: x, y: size.height))
            } 

            for y in stride(from: 0, through: size.height, by: 20) {
                path.move(to: CGPoint(x: 0, y: y))
                path.addLine(to: CGPoint(x: size.width, y: y))
            }

            context.stroke(path, with: .color(.black.opacity(0.35)), lineWidth: 0.75)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.clear)
        .clipShape(RoundedRectangle(cornerRadius: 24))
    }
}

struct GlassSurface: View {
    let diameter: CGFloat = 100
    let rentagleWidth: CGFloat
    let rentagleHeight: CGFloat

    var body: some View {
        VStack(spacing: 60) {
            Button {
                print("321")
            } label: {
                Color.clear
                    .frame(width: diameter, height: diameter)
                    .contentShape(Circle())
            }
            .buttonStyle(.glass(.clear))
            .buttonBorderShape(.circle)

            Button {
                print("123")
            } label: {
                Color.clear
                    .frame(
                        width: rentagleWidth,
                        height: rentagleHeight
                    )
                    .contentShape(
                        RoundedRectangle(cornerRadius: 24)
                    )
            }
            .buttonStyle(.glass(.clear))
            .buttonBorderShape(.roundedRectangle(radius: 24))
        }
    }
}

struct ModifierSlider: View {
    @Binding var rentagleWidth: CGFloat
    @Binding var rentagleHeight: CGFloat

    var body: some View {
        VStack(spacing: 16) {
            VStack(alignment: .leading, spacing: 6) {
                Text("Ширина: \(Int(rentagleWidth))")
                .font(.caption.weight(.medium))
                Slider(value: $rentagleWidth, in: 50...300)
            }
            VStack(alignment: .leading, spacing: 6) {
                Text("Высота: \(Int(rentagleHeight))")
                .font(.caption.weight(.medium))
                Slider(value: $rentagleHeight, in: 50...300)
            }
        }
        .padding(16)
        .glassEffect(.regular, in: RoundedRectangle(cornerRadius: 24))
        .padding(.horizontal)
    }
}