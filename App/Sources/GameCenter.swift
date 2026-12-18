import GameKit
import UIKit

@MainActor
enum GameCenter {
    /// Signs the player in (leaderboards, achievements). Shows Apple's sign-in sheet when needed.
    static func authenticate() {
        GKLocalPlayer.local.authenticateHandler = { viewController, error in
            if let viewController {
                let root = UIApplication.shared.connectedScenes
                    .compactMap { ($0 as? UIWindowScene)?.keyWindow }
                    .first?.rootViewController
                root?.present(viewController, animated: true)
            } else if let error {
                print("[GameCenter] \(error.localizedDescription)")
            }
        }
    }
}
