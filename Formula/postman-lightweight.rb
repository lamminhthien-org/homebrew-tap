class PostmanLightweight < Formula
  desc "Lightweight Tauri wrapper for Postman Web with a native Rust localhost/CORS proxy bridge"
  homepage "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri"
  version "1.0.6"

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v1.0.6/Postman.Lightweight_1.1.0_aarch64.AppImage"
      sha256 "62dd0c5e9655201bd1f6706bba0871afbf3ca47f18a3181ffab3a73cd405fce5"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v1.0.6/Postman.Lightweight_1.1.0_amd64.AppImage"
      sha256 "dc29ffc5bc269a4f47924a30af7a78c3183796defb5dacd9cc8b8eeda7ffe0e9"
    end
  end

  def install
    appimage = Dir["*.AppImage"].first
    chmod 0755, appimage
    bin.install appimage => "postman-lightweight"
  end

  def caveats
    <<~EOS
      On macOS, install the desktop app via Cask instead:
        brew install --cask lamminhthien-org/tap/postman-lightweight
    EOS
  end

  test do
    assert_predicate bin/"postman-lightweight", :executable?
  end
end
