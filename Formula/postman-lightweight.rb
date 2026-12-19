class PostmanLightweight < Formula
  desc "Lightweight Tauri wrapper for Postman Web with a native Rust localhost/CORS proxy bridge"
  homepage "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri"
  version "1.0.5"

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v1.0.5/Postman.Lightweight_1.0.5_aarch64.AppImage"
      sha256 "adb09ce1869768cc81b8159b7465a531305c5fc9b4c7e2f47c07df25b3713a5d"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v1.0.5/Postman.Lightweight_1.0.5_amd64.AppImage"
      sha256 "feb0f477022fa2d7516bb4b3d135e0b699e871ad0432f9c7b99b9bdd886d310c"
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
