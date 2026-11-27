struct Hero: Decodable {
    let id: Int
    let name: String
    let appearance: Appearance
    let powerstats: Powerstats
    let work: Work
    let biography: Biography
    let images: Images

    struct Appearance: Decodable {
        let gender: String
        let race: String?
        let height: [String?]
        let weight: [String?]
    }
    struct Powerstats: Decodable {
        let intelligence: Int?
        let strength: Int?
        let speed: Int?
        let durability: Int?
    }
    struct Work: Decodable {
        let occupation: String?
    }
    struct Biography: Decodable {
        let fullName: String?
        let alterEgos: String?
        let alignment: String
        let publisher: String?
    }
    struct Images: Decodable {
        let md: String
    }
}

enum Gender {
    case male, female, unknown
    init(_ raw: String?) {
        switch raw?.lowercased() {
        case "male": self = .male
        case "female": self = .female
        default: self = .unknown
        }
    }
}

enum Alignment {
    case good, bad, other
    init(_ raw: String?) {
        switch raw?.lowercased() {
        case "good": self = .good
        case "bad": self = .bad
        default: self = .other
        }
    }
}
