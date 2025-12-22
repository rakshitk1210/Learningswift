import SwiftUI

struct OnboardingView: View {
    @Binding var hasOnboarded: Bool
    @State private var started = false

    var body: some View {
        VStack {
            Spacer()

            VStack(spacing: 16) {
                Image(systemName: "hands.and.sparkles.fill")
                    .font(.system(size: 64))
                    .foregroundStyle(.primary)
                    .scaleEffect(started ? 1.05 : 1.0)
                    .animation(.spring(), value: started)

                Text("Welcome")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                if started {
                    Text("You're all set to begin 🚀")
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .transition(.opacity.combined(with: .move(edge: .bottom)))
                } else {
                    Text("This is my first SwiftUI screen.")
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .transition(.opacity.combined(with: .move(edge: .bottom)))
                }
            }
            .animation(.easeInOut, value: started)

            Spacer()

            Button(started ? "Continue" : "Get Started") {
                if started {
                    hasOnboarded = true   // ✅ this “completes” onboarding
                } else {
                    withAnimation(.spring()) {
                        started = true
                    }
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview {
    NavigationStack {
        OnboardingView(hasOnboarded: .constant(false))
    }
}

//  OnboardingView.swift
//  Learning swift
//
//  Created by Rakshit Keswani on 19/12/25.
//

