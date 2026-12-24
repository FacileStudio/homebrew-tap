class Casier < Formula
  desc "Terminal client for Casier, the self-hosted secrets manager"
  homepage "https://forge.facile.studio/FacileStudio/Casier"
  version "0.11.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://forge.facile.studio/FacileStudio/Casier/releases/download/v0.11.0/casier_0.11.0_darwin_arm64.tar.gz"
      sha256 "c996ebb5eae6add576d91b7283ac48367df3acb5a50aa589ad2f1c0b11f6ca91"
    else
      url "https://forge.facile.studio/FacileStudio/Casier/releases/download/v0.11.0/casier_0.11.0_darwin_amd64.tar.gz"
      sha256 "7859b58464b0a92a4f741da4372cd817b74ee08261ebce0cd0088f60b85808dd"
    end
  end

  on_linux do
    url "https://forge.facile.studio/FacileStudio/Casier/releases/download/v0.11.0/casier_0.11.0_linux_amd64.tar.gz"
    sha256 "d1c8ff3d572618a49f43c93f75309ab96cf5a6dc0f2821eb39b7354e20672c39"
  end

  def install
    bin.install "casier"
  end

  test do
    system "#{bin}/casier", "--version"
  end
end
