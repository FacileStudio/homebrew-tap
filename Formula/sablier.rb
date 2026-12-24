class Sablier < Formula
  desc "Terminal client for Sablier time tracking"
  homepage "https://forge.facile.studio/FacileStudio/Sablier"
  version "1.30.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://forge.facile.studio/FacileStudio/Sablier/releases/download/v1.30.0/sablier_1.30.0_darwin_arm64.tar.gz"
      sha256 "ccb51090b167172fa393608401cf787cab8d9f92aafb0affaf0ed9817fd1c3f6"
    else
      url "https://forge.facile.studio/FacileStudio/Sablier/releases/download/v1.30.0/sablier_1.30.0_darwin_amd64.tar.gz"
      sha256 "5fadca178ff8fca258cfbdb1890030d1570dd90231a75a2cfd1a5bc693472aca"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://forge.facile.studio/FacileStudio/Sablier/releases/download/v1.30.0/sablier_1.30.0_linux_amd64.tar.gz"
      sha256 "1842d572556e08544381ce52feb862108f9063123e17756a09868a9fe382a167"
    else
      url "https://forge.facile.studio/FacileStudio/Sablier/releases/download/v1.30.0/sablier_1.30.0_linux_arm64.tar.gz"
      sha256 "82c2db80a70a1b08d3bc12cd6ad6ac0f2f856e70ad37de592de25fad86150dd5"
    end
  end

  def install
    bin.install "sablier"
  end

  test do
    system "#{bin}/sablier", "--version"
  end
end
