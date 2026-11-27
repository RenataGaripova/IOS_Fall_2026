import UIKit

class HeroDetailViewController: UIViewController {
    var hero: Hero?
    
    
    @IBOutlet weak var alignmentBadge: UIButton!
    @IBOutlet weak var firstInBadge: UIButton!
    @IBOutlet weak var imageLabel: UIImageView!
    @IBOutlet weak var genderLabel: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    
    @IBOutlet weak var raceLabel: UILabel!
    @IBOutlet weak var intelligenceLabel: UILabel!
    @IBOutlet weak var strengthLabel: UILabel!
    @IBOutlet weak var speedLabel: UILabel!
    @IBOutlet weak var heightLabel: UILabel!
    @IBOutlet weak var weightLabel: UILabel!
    @IBOutlet weak var alterEgosLabel: UILabel!
    @IBOutlet weak var workLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        nameLabel.text = hero?.name ?? "Unknown"
        
        Network.shared.downloadImage(from: hero?.images.md) { [weak self] image in
            DispatchQueue.main.async {
                guard let self, let image else { return }
                self.imageLabel.image = image
            }
        }
        
        let (symbol, genderColor): (String, UIColor)
        switch Gender(hero?.appearance.gender) {
        case .male: (symbol, genderColor) = ("figure.stand", .systemBlue)
        case .female:  (symbol, genderColor) = ("figure.stand.dress", .systemPink)
        case .unknown: (symbol, genderColor) = ("questionmark.circle", .systemGray)
        }
        genderLabel.image = UIImage(systemName: symbol)
        genderLabel.tintColor = genderColor
        
        let alignmentText = hero?.biography.alignment
        if alignmentText == "-" || alignmentText == "" {
            alignmentBadge.isHidden = true
        } else {
            alignmentBadge.configuration?.title = alignmentText
            alignmentBadge.tintColor = alignmentText == "good" ? .systemGreen
            : alignmentText == "bad"  ? .systemRed : .systemGray
        }
        
        let firstInText = hero?.biography.publisher
        if firstInText == "-" || firstInText == "" {
            firstInBadge.isHidden = true
        } else {
            firstInBadge.configuration?.title = hero?.biography.publisher?.capitalized
        }

        raceLabel.text = "Race: \(hero?.appearance.race ?? "Unknown")"
        intelligenceLabel.text = "Intelligence: \(hero?.powerstats.intelligence ?? 0)"
        strengthLabel.text = "Strength: \(hero?.powerstats.strength ?? 0)"
        speedLabel.text = "Speed: \(hero?.powerstats.speed ?? 0)"
        heightLabel.text = "Height: \(hero?.appearance.height[1] ?? "Unknown")"
        weightLabel.text = "Weight: \(hero?.appearance.weight[1] ?? "Unknown")"
        alterEgosLabel.text = "Alter Egos: \(hero?.biography.alterEgos ?? "Unknown")"
        workLabel.text = "Occupation: \(hero?.work.occupation ?? "Unknown")"
    }
}
