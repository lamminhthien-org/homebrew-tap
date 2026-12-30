class LocalDevServices < Formula
  desc "Cross-platform local development service manager without Docker or root privileges"
  homepage "https://github.com/lamminhthien-org/local-dev-services"
  version "1.0.1"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/lamminhthien-org/local-dev-services/releases/download/v#{version}/Local-Dev-Services_0.1.0_linux_amd64.AppImage"
      sha256 "4c6099eb47d3a96ddc0e7355d8015be60addbb438f8e3fdc7d361b78c25eb407"
    end

    on_arm do
      url "https://github.com/lamminhthien-org/local-dev-services/releases/download/v#{version}/Local-Dev-Services_0.1.0_linux_arm64.AppImage"
      sha256 "8d601f11c530436dfaa7dca2735c8741ac66f7c98e91ef15943c48a7e717310c"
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
