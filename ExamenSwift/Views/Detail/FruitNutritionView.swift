import SwiftUI

struct FruitNutritionView: View {
    var fruit: Fruit
    
    var body: some View {
        GroupBox {
            DisclosureGroup("Nutritional value per 100g") {
                VStack(alignment: .leading, spacing: 12) {
                    if fruit.nutrition.count >= 1 {
                        NutritionRow(label: "Energy", value: fruit.nutrition[0], color: Color(fruit.gradientColors.first ?? "ColorAppleLight"))
                    }
                    
                    if fruit.nutrition.count >= 2 {
                        NutritionRow(label: "Sugar", value: fruit.nutrition[1], color: Color(fruit.gradientColors.first ?? "ColorAppleLight"))
                    }
                    
                    if fruit.nutrition.count >= 3 {
                        NutritionRow(label: "Fat", value: fruit.nutrition[2], color: Color(fruit.gradientColors.first ?? "ColorAppleLight"))
                    }
                    
                    if fruit.nutrition.count >= 4 {
                        NutritionRow(label: "Protein", value: fruit.nutrition[3], color: Color(fruit.gradientColors.first ?? "ColorAppleLight"))
                    }
                    
                    if fruit.nutrition.count >= 5 {
                        NutritionRow(label: "Vitamins", value: fruit.nutrition[4], color: Color(fruit.gradientColors.first ?? "ColorAppleLight"))
                    }
                    
                    if fruit.nutrition.count >= 6 {
                        NutritionRow(label: "Minerals", value: fruit.nutrition[5], color: Color(fruit.gradientColors.first ?? "ColorAppleLight"))
                    }
                }
                .padding(.top, 8)
            }
        }
    }
}

struct NutritionRow: View {
    var label: String
    var value: String
    var color: Color = .blue
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "info.circle")
                .foregroundColor(color)
                .font(.body)
            
            Text(label)
                .fontWeight(.semibold)
                .foregroundColor(color)
            
            Spacer()
            
            Text(value)
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.trailing)
        }
    }
}

#Preview {
    FruitNutritionView(fruit: Fruit(
        title: "Blueberry",
        headline: "Blueberries are sweet, nutritious and wildly popular fruit all over the world.",
        image: "blueberry",
        gradientColors: ["ColorBlueberryLight", "ColorBlueberryDark"],
        description: "Sample description",
        nutrition: [
            "240 kJ (57 kcal)",
            "9.96 g",
            "0.33 g",
            "0.74 g",
            "A, B1, B2, B3, B5, B6, B9, C, E, K",
            "Calcium, Iron, Magnasium, Manganese, Phosphorus, Sodium, Zinc"
        ]
    ))
    .padding()
}
