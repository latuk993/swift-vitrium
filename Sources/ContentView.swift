import SwiftUI

struct ContentView: View {
    @State private var rentagleWidth: CGFloat = 300.0
    @State private var rentagleHeight: CGFloat = 300.0

    var body: some View {
        VStack {
            Text("Vitrium")
            .font(.title)

            Text("оч надо для анализа")
            .font(.system(size:16, weight: .medium))

            ZStack {
                GlobalBackground()
                GridBackground()
                GlassSurface(rentagleWidth: rentagleWidth, rentagleHeight: rentagleHeight)
                ModifierSlider(rentagleWidth: $rentagleWidth, rentagleHeight: $rentagleHeight)
                .padding()
            }
        }
        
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

            context.stroke(path, with: .color(.black), lineWidth: 1)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.white)
    }
}

struct GlassSurface: View {
    let diameter: Double = 100.0
    var rentagleWidth: Double = 200
    var rentagleHeight: Double = 75
    
    var body: some View {
        VStack(spacing: 60) {
            Color.clear
            .frame(width: diameter, height: diameter)
            .glassEffect(.clear.interactive(), in: Circle())
            .contentShape(Circle())

            Spacer()

            Color.clear
            .frame(width: rentagleWidth, height: rentagleHeight)
            .glassEffect(.clear.interactive(), in: Rectangle())
            .contentShape(Rectangle())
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
                Slider(value: $rentagleWidth, in: 50...500)
            }
            VStack(alignment: .leading, spacing: 6) {
                Text("Высота: \(Int(rentagleHeight))")
                .font(.caption.weight(.medium))
                Slider(value: $rentagleHeight, in: 50...500)
            }
        }
        .padding(16)
        .glassEffect(.regular, in: RoundedRectangle(cornerRadius: 24))
        .padding(.horizontal)
    }
}