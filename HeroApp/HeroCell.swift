import UIKit

class HeroCell: UITableViewCell {

    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var genderImageView: UIImageView!
    
    override func prepareForReuse() {
        super.prepareForReuse()
        nameLabel.text = nil
        genderImageView.image = nil
        contentView.transform = .identity
    }
    
    func configure(with hero: Hero) {
        nameLabel.text = hero.name

        let (symbol, color): (String, UIColor)
        switch Gender(hero.appearance.gender) {
        case .male: (symbol, color) = ("figure.stand", .systemBlue)
        case .female:  (symbol, color) = ("figure.stand.dress", .systemPink)
        case .unknown: (symbol, color) = ("questionmark.circle", .systemGray)
        }
        genderImageView.image = UIImage(systemName: symbol)
        genderImageView.tintColor = color
    }
}
