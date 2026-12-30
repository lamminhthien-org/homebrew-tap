cask "local-dev-services" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.1"
  sha256 arm:   "67e0b1bf1c3c805d1374d101f93359c545bda6aed27600fb1dd9e21be89498a1",
         intel: "ea4f5554c1b5be0a9cf7b66c2c7893d99305e7d8207dac7eee1507274a3be758"

  url "https://github.com/lamminhthien-org/local-dev-services/releases/download/v#{version}/Local-Dev-Services_0.1.0_macos_#{arch}.dmg"
  name "Local Dev Services"
  desc "Cross-platform local development service manager without Docker or root privileges"
  homepage "https://github.com/lamminhthien-org/local-dev-services"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Local Dev Services.app"

  zap trash: [
    "~/Library/Application Support/dev.localdevservices.app",
    "~/Library/Caches/dev.localdevservices.app",
    "~/Library/Preferences/dev.localdevservices.app.plist",
    "~/Library/Saved Application State/dev.localdevservices.app.savedState",
  ]
end
