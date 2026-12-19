cask "postman-lightweight" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.5"
  sha256 arm:   "afc92b8dc790d7308f241d3cb9bce36f4d79882c3b9124c480fdec0b945ff6ee",
         intel: "a200d440f082b626bac028733990a97cef4a75e2928d4c8660c8c90128e7a8a4"

  url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v1.0.5/Postman.Lightweight_#{version}_#{arch}.dmg"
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
