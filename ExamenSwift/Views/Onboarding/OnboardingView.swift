import SwiftUI

struct OnboardingView: View {
    @StateObject private var viewModel = FruitViewModel()
    @AppStorage("isOnboarding") var isOnboarding: Bool = true
    
    var body: some View {
        TabView {
            ForEach(viewModel.fruits.prefix(5)) { fruit in
                FruitCardView(fruit: fruit)
            }
        }
        .tabViewStyle(.page)
        .padding(.vertical, 20)
        .overlay(
            Button(action: {
                isOnboarding = false
            }) {
                Text("Start")
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 60)
                    .padding(.vertical, 16)
                    .background(
                        Capsule()
                            .fill(Color.blue)
                            .shadow(color: .black.opacity(0.3), radius: 5, x: 0, y: 3)
                    )
            }
            .padding(.bottom, 80)
            , alignment: .bottom
        )
    }
}

#Preview {
    OnboardingView()
}
