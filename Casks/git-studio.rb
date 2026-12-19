cask "git-studio" do
  arch arm: "arm64", intel: "amd64"

  version "1.1.11"
  sha256 arm:   "5625729a6a74a592a7e3183228374179bf2b52486dc21119b4a6b224bf61e61c",
         intel: "d05a5b3cd9d707f5376a27f9682e445e9192c8f6e4f857074d13abf01262eaf6"

  url "https://github.com/lamminhthien-org/git_studio_rust_tauri/releases/download/v#{version}/Git-Studio_#{version}_macos_#{arch}.dmg"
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
