class Liteclient < Formula
  desc "Unofficial lightweight desktop GUI wrapper for Postman CLI built with Tauri v2 and Rust"
  homepage "https://github.com/lamminhthien-org/liteclient"
  version "1.7.4"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/lamminhthien-org/liteclient/releases/download/v#{version}/LiteClient_#{version}_amd64.AppImage"
      sha256 "f80db3988378422fccb348f04b6850041c4239fb527b9e2553bb484938043014"
    end

    on_arm do
      url "https://github.com/lamminhthien-org/liteclient/releases/download/v#{version}/LiteClient_#{version}_aarch64.AppImage"
      sha256 "32a0579778dfb8c3ed09acb4df3a6554fd23ace4abfe650c24252c59b7df6235"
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
