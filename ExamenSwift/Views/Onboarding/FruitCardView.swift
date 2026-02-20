import SwiftUI

struct FruitCardView: View {
    var fruit: Fruit
    @StateObject var viewModel = FruitViewModel()
    
    var body: some View {
        ZStack {
            viewModel.getGradient(for: fruit)
                .cornerRadius(20)
                .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 5)
            
            VStack(spacing: 20) {
                Image(fruit.image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 240, height: 240)
                    .shadow(color: .black.opacity(0.15), radius: 8, x: 6, y: 8)
                
                Text(fruit.title)
                    .font(.largeTitle)
                    .fontWeight(.heavy)
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.2), radius: 2, x: 2, y: 2)
                
                Text(fruit.headline)
                    .font(.headline)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)
                    .frame(maxWidth: 480)
            }
            .padding(.vertical, 20)
        }
        .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
        .padding(.horizontal, 20)
    }
}

#Preview {
    FruitCardView(fruit: Fruit(
        title: "Blueberry",
        headline: "Blueberries are sweet, nutritious and wildly popular fruit all over the world.",
        image: "blueberry",
        gradientColors: ["ColorBlueberryLight", "ColorBlueberryDark"],
        description: "Sample description",
        nutrition: ["240 kJ (57 kcal)"]
    ))
}
