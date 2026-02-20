import Foundation

struct Fruit: Identifiable, Codable {
    var id = UUID()
    var title: String
    var headline: String
    var image: String
    var gradientColors: [String]
    var description: String
    var nutrition: [String]
    
    enum CodingKeys: String, CodingKey {
        case title
        case headline
        case image
        case gradientColors
        case description
        case nutrition
    }
}
