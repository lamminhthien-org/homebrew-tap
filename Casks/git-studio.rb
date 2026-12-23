cask "git-studio" do
  arch arm: "arm64", intel: "amd64"

  version "1.1.12a"
  sha256 arm:   "2c503ffbd7b88036722f7aab3b3a5aca471d127ab333c53fc2e43d8f6a61a484",
         intel: "4612f2e742e71c9d9ca301cc394e7c98b01c2facb891b490eec76d22e9bb25fd"

  url "https://github.com/lamminhthien-org/git_studio_rust_tauri/releases/download/v#{version}/Git-Studio_1.1.12_macos_#{arch}.dmg"
  name "Git Studio"
  desc "Fast, cross-platform Git client built with Rust & Tauri v2"
  homepage "https://github.com/lamminhthien-org/git_studio_rust_tauri"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Git Studio.app"

  zap trash: [
    "~/Library/Application Support/com.gitstudio.mac",
    "~/Library/Caches/com.gitstudio.mac",
    "~/Library/Preferences/com.gitstudio.mac.plist",
    "~/Library/Saved Application State/com.gitstudio.mac.savedState",
  ]
end
