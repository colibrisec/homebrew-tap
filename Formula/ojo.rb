class Ojo < Formula
  desc "Security scanner for dependencies, secrets, misconfiguration, and code"
  homepage "https://github.com/colibrisec/ojo"
  version "0.5.2"
  license "GPL-2.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/colibrisec/ojo/releases/download/v0.5.2/ojo_v0.5.2_darwin_arm64"
      sha256 "de39d2a5695caaba2f3d135084908be04b64b8d489da446db313da3a6f4da726"
    else
      url "https://github.com/colibrisec/ojo/releases/download/v0.5.2/ojo_v0.5.2_darwin_amd64"
      sha256 "eab6c2a9ab7403c1cd9c4dc7adc977bc201c6cfb14d99f94c504c345f465997f"
    end
  end

  def install
    bin.install Dir["ojo_*"].first => "ojo"
  end

  test do
    system "#{bin}/ojo", "--version"
  end
end
