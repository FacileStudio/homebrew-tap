class Nuage < Formula
  desc "Sync daemon and terminal client for Nuage, the self-hosted cloud storage"
  homepage "https://forge.facile.studio/FacileStudio/Nuage"
  version "0.24.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://forge.facile.studio/FacileStudio/Nuage/releases/download/v0.24.0/nuage_0.24.0_darwin_arm64.tar.gz"
      sha256 "fa2b9d8940a3cdd6608a7c12580f3c349e64e7c1b878fb5b104e18c8160e1914"
    else
      url "https://forge.facile.studio/FacileStudio/Nuage/releases/download/v0.24.0/nuage_0.24.0_darwin_amd64.tar.gz"
      sha256 "a30f15cabeb639ae414909f6aad33e9636844ff4805698d8ca6b1912e849b6df"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://forge.facile.studio/FacileStudio/Nuage/releases/download/v0.24.0/nuage_0.24.0_linux_amd64.tar.gz"
      sha256 "0e7537b254f9e96821244e5e76d9d368e980cf05340e59d2f400518938788382"
    else
      url "https://forge.facile.studio/FacileStudio/Nuage/releases/download/v0.24.0/nuage_0.24.0_linux_arm64.tar.gz"
      sha256 "b3ddc222ba660dc11b82f3cb32bb77aeb239d9f4390b2f88f3706ee5cc9d69c4"
    end
  end

  def install
    bin.install "nuage"
  end

  test do
    system "#{bin}/nuage", "--version"
  end
end
