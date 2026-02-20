import SwiftUI

struct FruitRowView: View {
    var fruit: Fruit
    @StateObject var viewModel = FruitViewModel()
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: fruit.gradientColors.map { Color($0) }),
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: 64, height: 64)
                
                Image(fruit.image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50, height: 50)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(fruit.title)
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                
                Text(fruit.headline)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
                .font(.body)
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    FruitRowView(fruit: Fruit(
        title: "Blueberry",
        headline: "Blueberries are sweet, nutritious and wildly popular fruit all over the world.",
        image: "blueberry",
        gradientColors: ["ColorBlueberryLight", "ColorBlueberryDark"],
        description: "Sample description",
        nutrition: ["240 kJ (57 kcal)"]
    ))
    .padding()
}
