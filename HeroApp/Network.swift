import Foundation
import UIKit

class Network {
    private let allUrl = URL(string: "https://cdn.jsdelivr.net/gh/akabab/superhero-api@0.3.0/api/all.json")
    private let singleUrl = "https://cdn.jsdelivr.net/gh/akabab/superhero-api@0.3.0/api/id/"
    private let imageCache = NSCache<NSString, UIImage>()
    static let shared: Network = Network()
    
    func downloadImage(from urlString: String?, completion: @escaping (UIImage?) -> Void) {
        guard let urlString, let url = URL(string: urlString) else { completion(nil); return }
        let urlRequest = URLRequest(url: url)
        URLSession.shared.dataTask(with: urlRequest) { data, _, _ in
            guard let data else {
                completion(nil)
                return
            }
            let image = UIImage(data: data)
            DispatchQueue.main.async {
                completion(image)
            }
        }.resume()
    }
    
    func getHero(_ heroId: Int) async {
        let urlString = singleUrl + "\(heroId)/.json"
        guard let url = URL(string: urlString) else { return }
        let urlRequest = URLRequest(url: url)
        
        do {
            let (data, _) = try await URLSession.shared.data(for: urlRequest)
            _ = try JSONDecoder().decode(Hero.self, from: data)
        } catch {
            debugPrint("Error while trying to get Hero \(heroId): \(error)")
        }
    }
    
    func getHeroes(completion: @escaping (Result<[Hero], Error>) -> Void) {
        guard let allUrl else { print("URL for all heroes is nil!"); return }
        let urlRequest = URLRequest(url: allUrl)
        URLSession.shared.dataTask(with: urlRequest) { data, repsonse, error in
            if let error {
                completion(.failure(error))
                return
            }
            guard let data else {
                completion(.failure(URLError(.badServerResponse)))
                return
            }
            do {
                let heroes = try JSONDecoder().decode([Hero].self, from: data)
                completion(.success(heroes))
            } catch {
                print("ошибка: \(error)")
                completion(.failure(error))
            }
            
        }.resume()
    }
}
