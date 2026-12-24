class Opus < Formula
  desc "Keyboard-driven terminal client for Opus project management"
  homepage "https://forge.facile.studio/FacileStudio/Opus"
  version "2.44.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://forge.facile.studio/FacileStudio/Opus/releases/download/v2.44.0/opus_2.44.0_darwin_arm64.tar.gz"
      sha256 "1139692bd3b159c4c7db0d039b0fa4f52e9de0e9c5b726c2b04c202ea9ab7536"
    else
      url "https://forge.facile.studio/FacileStudio/Opus/releases/download/v2.44.0/opus_2.44.0_darwin_amd64.tar.gz"
      sha256 "ab3ce5bf974e75003547138b854701fed67934d3038928b6864953579af69104"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://forge.facile.studio/FacileStudio/Opus/releases/download/v2.44.0/opus_2.44.0_linux_amd64.tar.gz"
      sha256 "3f78923c06218389fdbc9bf8478485d72446c57f08f41aa812d03f2362a103a6"
    else
      url "https://forge.facile.studio/FacileStudio/Opus/releases/download/v2.44.0/opus_2.44.0_linux_arm64.tar.gz"
      sha256 "0a99527d03ab3242a823fa64df621049649bde9c735f6e582519885ad7065ae1"
    end
  end

  def install
    bin.install "opus"
  end

  test do
    system "#{bin}/opus", "--version"
  end
end
