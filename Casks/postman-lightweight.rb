cask "postman-lightweight" do
  arch arm: "aarch64", intel: "x64"

  version "1.3.0"
  sha256 arm:   "dab4fb05ea93a9ded1f688b64c1bd365fefed317afac110cce837d9d28341af3",
         intel: "b01be73c038e9bcdedb89664dac8541af5e02c0a86b9384fc633ed614751d94a"

  url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v1.3.0/Postman.Lightweight_#{version}_#{arch}.dmg"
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
