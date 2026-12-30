class GitStudio < Formula
  desc "Fast, cross-platform Git client built with Rust & Tauri v2"
  homepage "https://github.com/lamminhthien-org/git_studio_rust_tauri"
  version "1.1.16"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/lamminhthien-org/git_studio_rust_tauri/releases/download/v#{version}/Git-Studio_#{version}_linux_amd64.AppImage"
      sha256 "4747d177a3a67454e25132771850b3ad63e00199c8be9d3cd73a4a4d73facf68"
    end

    on_arm do
      url "https://github.com/lamminhthien-org/git_studio_rust_tauri/releases/download/v#{version}/Git-Studio_#{version}_linux_arm64.AppImage"
      sha256 "65733e2efebb36de96f11a65fd8493f9dc4597e38abff21ea9a8f839a62cfd99"
    end
  end

  def install
    appimage = Dir["Git-Studio_*.AppImage"].first
    chmod 0755, appimage
    libexec.install appimage => "git-studio.AppImage"
    (bin/"git-studio").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/git-studio.AppImage" "$@"
    EOS
  end

  test do
    assert_predicate libexec/"git-studio.AppImage", :exist?
    assert_predicate bin/"git-studio", :executable?
  end
end
