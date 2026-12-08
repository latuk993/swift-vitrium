import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            GlobalBackground()
            GridBackground()
            GlassSurface()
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
    let width: Double = 300.0
    let height: Double = 300.0

    var body: some View {
        Canvas { context, size in 
            var path = Path()

            for x in stride(from: 0, through: width, by: 20) {
                path.move(to: CGPoint(x: x, y: 0))
                path.addLine(to: CGPoint(x: x, y: height))
            } 

            for y in stride(from: 0, through: height, by: 20) {
                path.move(to: CGPoint(x: 0, y: y))
                path.addLine(to: CGPoint(x: width, y: y))
            }

            context.stroke(path, with: .color(.black), lineWidth: 1)
        }
        .frame(width: width, height: height)
        .background(.white)
    }
}

struct GlassSurface: View {
    let diameter: Double = 100.0
    
    var body: some View {
        Color.clear
        .frame(width: diameter, height: diameter)
        .glassEffect(.clear.interactive(), in: Circle())
    }
}