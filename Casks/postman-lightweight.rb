cask "postman-lightweight" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.3"
  sha256 arm:   "ef3100e04ebece177f66c01652c6fe7c1c5b8ffdefdf3efe175db24ca0e5f310",
         intel: "61c763c34ca8affccc273c605d53cfff0d26baeafc3b68ea7464a9ca60c37878"

  url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v1.0.3/Postman.Lightweight_#{version}_#{arch}.dmg"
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
