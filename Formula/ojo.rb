class Ojo < Formula
  desc "Security scanner for dependencies, secrets, misconfiguration, and code"
  homepage "https://github.com/colibrisec/ojo"
  version "0.3.0"
  license "GPL-2.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/colibrisec/ojo/releases/download/v0.3.0/ojo_v0.3.0_darwin_arm64"
      sha256 "9d2999fcc3d65110ec6d5a21aa8b12613983e67d088d06775e8e4d617172c942"
    else
      url "https://github.com/colibrisec/ojo/releases/download/v0.3.0/ojo_v0.3.0_darwin_amd64"
      sha256 "ec38a4eecb08fb925642eed84de8cc744628b7de90ee3efff0ed537634e9f7eb"
    end
  end

  def install
    bin.install Dir["ojo_*"].first => "ojo"
  end

  test do
    system "#{bin}/ojo", "--version"
  end
end
