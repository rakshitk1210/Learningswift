import SwiftUI

struct ContentView: View {
    @AppStorage("hasOnboarded") private var hasOnboarded = false

    var body: some View {
        NavigationStack {
            if hasOnboarded {
                HomeView()
                    .navigationBarBackButtonHidden(true)
            } else {
                OnboardingView(hasOnboarded: $hasOnboarded)
                    .navigationBarBackButtonHidden(true)
            }
        }
    }
}

#Preview {
    ContentView()
}
