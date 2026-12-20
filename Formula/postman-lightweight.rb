class PostmanLightweight < Formula
  desc "Lightweight Tauri wrapper for Postman Web with a native Rust localhost/CORS proxy bridge"
  homepage "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri"
  version "1.3.0"

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v1.3.0/Postman.Lightweight_1.3.0_aarch64.AppImage"
      sha256 "ad70a2e8b48b6e6132e82f2ad3d82e958e5ebc9207f3420ca3967842118364d9"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v1.3.0/Postman.Lightweight_1.3.0_amd64.AppImage"
      sha256 "ec6c2d1c7681b482a2a7df6369cf9bef01e96640aec15c1c1ce7be8dba8854b6"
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
