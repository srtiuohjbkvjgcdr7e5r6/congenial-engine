import SwiftUI

@main
struct HelloExplodeApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    var body: some View {
        ZStack {
            Color.white
                .ignoresSafeArea()

            VStack(spacing: 24) {
                Text("Hello, I hate everything.")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.black)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)

                Button(action: {
                    print("BOOM!")
                }) {
                    Text("Explode")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding(.vertical, 12)
                        .padding(.horizontal, 24)
                        .background(Color.black)
                        .cornerRadius(12)
                }
                .accessibilityLabel("Explode")
            }
        }
    }
}

#Preview {
    ContentView()
}