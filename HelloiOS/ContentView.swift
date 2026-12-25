import SwiftUI

struct ContentView: View {
    @State private var tapCount = 0

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.06, green: 0.10, blue: 0.24),
                    Color(red: 0.10, green: 0.30, blue: 0.62)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 22) {
                Image(systemName: "iphone")
                    .font(.system(size: 72, weight: .semibold))
                    .foregroundStyle(.white)

                Text("Hello, iOS!")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)

                Text("通过 GitHub Actions 构建的最小示例")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.82))
                    .multilineTextAlignment(.center)

                Button {
                    tapCount += 1
                } label: {
                    Label("点我：\(tapCount)", systemImage: "hand.tap.fill")
                        .font(.headline)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 14)
                        .background(.white)
                        .foregroundStyle(Color(red: 0.08, green: 0.22, blue: 0.50))
                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)
            }
            .padding(32)
        }
    }
}
