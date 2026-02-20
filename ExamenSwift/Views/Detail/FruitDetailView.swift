import SwiftUI

struct FruitDetailView: View {
    var fruit: Fruit
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                FruitHeaderView(fruit: fruit)
                
                VStack(alignment: .leading, spacing: 20) {
                    Text(fruit.headline)
                        .font(.headline)
                        .foregroundColor(Color(fruit.gradientColors.first ?? "ColorAppleLight"))
                        .multilineTextAlignment(.leading)
                        .padding(.horizontal)
                    
                    FruitNutritionView(fruit: fruit)
                        .padding(.horizontal)
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("LEARN MORE ABOUT \(fruit.title.uppercased())")
                            .font(.footnote)
                            .fontWeight(.bold)
                            .foregroundColor(Color(fruit.gradientColors.first ?? "ColorAppleLight"))
                        
                        Text(fruit.description)
                            .font(.body)
                            .multilineTextAlignment(.leading)
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 40)
                }
            }
        }
        .edgesIgnoringSafeArea(.top)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        FruitDetailView(fruit: Fruit(
            title: "Blueberry",
            headline: "Blueberries are sweet, nutritious and wildly popular fruit all over the world.",
            image: "blueberry",
            gradientColors: ["ColorBlueberryLight", "ColorBlueberryDark"],
            description: "Blueberries are perennial flowering plants with blue or purple berries. They are classified in the section Cyanococcus within the genus Vaccinium. Commercial blueberries are all native to North America.",
            nutrition: [
                "240 kJ (57 kcal)",
                "9.96 g",
                "0.33 g",
                "0.74 g",
                "A, B1, B2, B3, B5, B6, B9, C, E, K",
                "Calcium, Iron, Magnasium, Manganese, Phosphorus, Sodium, Zinc"
            ]
        ))
    }
}
