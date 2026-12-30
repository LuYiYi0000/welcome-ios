import SwiftUI

@main
struct WelcomeApp: App {
    var body: some Scene {
        WindowGroup {
            WelcomeView()
        }
    }
}

struct WelcomeView: View {
    @State private var appeared = false
    @State private var breath = false

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            Circle()
                .fill(RadialGradient(colors: [Color.blue.opacity(0.55), Color.clear],
                                      center: .center, startRadius: 5, endRadius: 260))
                .frame(width: 520, height: 520)
                .offset(x: -110, y: -180)
                .blur(radius: 40)
                .scaleEffect(breath ? 1.15 : 0.90)
                .animation(.easeInOut(duration: 4).repeatForever(autoreverses: true), value: breath)

            Circle()
                .fill(RadialGradient(colors: [Color.purple.opacity(0.50), Color.clear],
                                      center: .center, startRadius: 5, endRadius: 240))
                .frame(width: 480, height: 480)
                .offset(x: 120, y: 200)
                .blur(radius: 45)
                .scaleEffect(breath ? 0.92 : 1.12)
                .animation(.easeInOut(duration: 5).repeatForever(autoreverses: true), value: breath)

            VStack(spacing: 12) {
                Text("欢迎来到")
                    .font(.system(size: 32, weight: .semibold, design: .rounded))
                    .foregroundColor(.white.opacity(0.75))

                Text("iOS 系统")
                    .font(.system(size: 54, weight: .bold, design: .rounded))
                    .foregroundStyle(LinearGradient(colors: [.cyan, .blue, .purple],
                                                    startPoint: .leading, endPoint: .trailing))

                Text("这是你自己编译、自己签名装上的第一个 App")
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.45))
                    .padding(.top, 6)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }
            .opacity(appeared ? 1 : 0)
            .offset(y: appeared ? 0 : 14)
        }
        .statusBarHidden(true)
        .onAppear {
            withAnimation(.easeOut(duration: 1.0)) { appeared = true }
            breath = true
        }
    }
}
