class Liteclient < Formula
  desc "Unofficial lightweight desktop GUI wrapper for Postman CLI built with Tauri v2 and Rust"
  homepage "https://github.com/lamminhthien-org/liteclient"
  version "1.7.1"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/lamminhthien-org/liteclient/releases/download/v#{version}/LiteClient_#{version}_amd64.AppImage"
      sha256 "1c6786c3c8b61a0ab813e15da84b7eb0a11001ab5b60148d274e6b53021cec91"
    end

    on_arm do
      url "https://github.com/lamminhthien-org/liteclient/releases/download/v#{version}/LiteClient_#{version}_aarch64.AppImage"
      sha256 "32407f2d727d5e7ec51cc496573b448d58dd3b649e8023b1f68164adb0875737"
    end
  end

  def install
    appimage = Dir["*.AppImage"].first
    chmod 0755, appimage
    libexec.install appimage => "liteclient.AppImage"
    (bin/"liteclient").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/liteclient.AppImage" "$@"
    EOS
  end

  def caveats
    <<~EOS
      On macOS, install the desktop app via Cask instead:
        brew install --cask lamminhthien-org/tap/liteclient
    EOS
  end

  test do
    assert_predicate libexec/"liteclient.AppImage", :exist?
    assert_predicate bin/"liteclient", :executable?
  end
end
