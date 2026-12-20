cask "postman-lightweight" do
  arch arm: "aarch64", intel: "x64"

  version "1.4.2"
  sha256 arm:   "0a0a2c852bc5d83950336c4de4387dfa421041c49ba3bf34c8ad9d7ccc01eb07",
         intel: "23d8c0e74a36013b360f62ea7d0306f994d36845f2ae5f02979035657b70aeff"

  url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v#{version}/Postman.Lightweight_#{version}_#{arch}.dmg"
  name "Postman Lightweight"
  desc "Lightweight Tauri wrapper for Postman Web with a native Rust localhost/CORS proxy bridge"
  homepage "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Postman Lightweight.app"

  zap trash: [
    "~/Library/Application Support/com.thienlam.postman-lightweight",
    "~/Library/Caches/com.thienlam.postman-lightweight",
    "~/Library/Preferences/com.thienlam.postman-lightweight.plist",
    "~/Library/Saved Application State/com.thienlam.postman-lightweight.savedState",
  ]
end
