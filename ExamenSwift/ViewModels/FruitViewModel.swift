import Foundation
import SwiftUI
import Combine

class FruitViewModel: ObservableObject {
    @Published var fruits: [Fruit] = []
    
    init() {
        loadFruits()
    }
    
    func loadFruits() {
        print("🔍 Tentative de chargement du Plist...")
        
        guard let url = Bundle.main.url(forResource: "FruitData", withExtension: "plist") else {
            print("❌ Erreur : FruitData.plist introuvable dans le bundle")
            print("📦 Ressources disponibles : \(Bundle.main.paths(forResourcesOfType: "plist", inDirectory: nil))")
            return
        }
        
        print("✅ Fichier trouvé : \(url.path)")
        
        do {
            let data = try Data(contentsOf: url)
            print("📦 Données chargées : \(data.count) bytes")
            
            let decoder = PropertyListDecoder()
            fruits = try decoder.decode([Fruit].self, from: data)
            
            print("✅ \(fruits.count) fruits chargés avec succès")
            print("🍎 Premier fruit : \(fruits.first?.title ?? "aucun")")
            print("🎨 Couleurs Blueberry : \(fruits.first?.gradientColors ?? [])")
        } catch {
            print("❌ Erreur de décodage : \(error)")
            print("❌ Détails : \(error.localizedDescription)")
        }
    }
    
    func getGradient(for fruit: Fruit) -> LinearGradient {
        let colors = fruit.gradientColors.map { Color($0) }
        return LinearGradient(
            gradient: Gradient(colors: colors),
            startPoint: .top,
            endPoint: .bottom
        )
    }
}
