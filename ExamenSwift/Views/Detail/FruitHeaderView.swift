import SwiftUI

struct FruitHeaderView: View {
    var fruit: Fruit
    
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: fruit.gradientColors.map { Color($0) }),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .frame(height: 440)
            
            VStack(spacing: 20) {
                Image(fruit.image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 280, height: 280)
                    .shadow(color: Color.black.opacity(0.15), radius: 8, x: 6, y: 8)
                
                Text(fruit.title)
                    .font(.system(size: 48, weight: .heavy, design: .default))
                    .foregroundColor(Color(fruit.gradientColors[0]))
                    .shadow(color: Color.black.opacity(0.1), radius: 2, x: 2, y: 2)
            }
            .padding(.top, 40)
        }
        .frame(height: 440)
    }
}

#Preview {
    FruitHeaderView(fruit: Fruit(
        title: "Blueberry",
        headline: "Blueberries are sweet, nutritious and wildly popular fruit all over the world.",
        image: "blueberry",
        gradientColors: ["ColorBlueberryLight", "ColorBlueberryDark"],
        description: "Sample description",
        nutrition: ["240 kJ (57 kcal)"]
    ))
}
