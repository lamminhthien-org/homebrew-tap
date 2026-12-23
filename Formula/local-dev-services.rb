class LocalDevServices < Formula
  desc "Cross-platform local development service manager without Docker or root privileges"
  homepage "https://github.com/lamminhthien-org/local-dev-services"
  version "1.0.0"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/lamminhthien-org/local-dev-services/releases/download/v#{version}/Local-Dev-Services_0.1.0_linux_amd64.AppImage"
      sha256 "8e97d6bfb0181093ec640547208f8bcc79af972a3dc1aee26af9b9c2d7c6241e"
    end

    on_arm do
      url "https://github.com/lamminhthien-org/local-dev-services/releases/download/v#{version}/Local-Dev-Services_0.1.0_linux_arm64.AppImage"
      sha256 "4d4291de8e55cd5410b838e31b64c2b0662c516e65ada7a19529f6765fd467bc"
    end
  end

  def install
    appimage = Dir["Local-Dev-Services_*.AppImage"].first
    chmod 0755, appimage
    libexec.install appimage => "local-dev-services.AppImage"
    (bin/"local-dev-services").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/local-dev-services.AppImage" "$@"
    EOS
  end

  def caveats
    <<~EOS
      On macOS, install the desktop app via Cask instead:
        brew install --cask lamminhthien-org/tap/local-dev-services
    EOS
  end

  test do
    assert_predicate libexec/"local-dev-services.AppImage", :exist?
    assert_predicate bin/"local-dev-services", :executable?
  end
end
