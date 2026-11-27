import UIKit

class HeroesViewController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!
    private var heroes: [Hero] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        print("1. viewDidLoad")
        tableView.dataSource = self
        tableView.delegate = self
        loadHeroes()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if let selected = tableView.indexPathForSelectedRow {
            tableView.deselectRow(at: selected, animated: true)
        }
    }
    
    private func loadHeroes() {
        activityIndicator.startAnimating()
        Network.shared.getHeroes {
            [weak self] result in DispatchQueue.main.async {
                guard let self else {
                    return
                }
                self.activityIndicator.stopAnimating()
                switch result {
                case .success(let heroes):
                    self.heroes = heroes
                    self.tableView.reloadData()
                case .failure(let error):
                    let alert = UIAlertController(title: "Error", message: error.localizedDescription, preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: "Retry", style: .default) { _ in
                        self.loadHeroes()
                    })
                    alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
                    self.present(alert, animated: true)
                    
                }
            }
        }
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showDetail",
           let vc = segue.destination as? HeroDetailViewController,
           let indexPath = tableView.indexPathForSelectedRow {
            vc.hero = heroes[indexPath.row]
        }
    }
}

extension HeroesViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        heroes.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "HeroCell", for: indexPath) as! HeroCell
        cell.configure(with: heroes[indexPath.row])
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
}
