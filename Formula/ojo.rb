class Ojo < Formula
  desc "Security scanner for dependencies, secrets, misconfiguration, and code"
  homepage "https://github.com/colibrisec/ojo"
  version "0.5.3"
  license "GPL-2.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/colibrisec/ojo/releases/download/v0.5.3/ojo_v0.5.3_darwin_arm64"
      sha256 "6a5b9662c3aeb06136efc26a5233facd3506301ec5b053e786c562e642054df6"
    else
      url "https://github.com/colibrisec/ojo/releases/download/v0.5.3/ojo_v0.5.3_darwin_amd64"
      sha256 "3317f7cbaf06be9cd0080bcaf4eda1dcc32eedcf8c2df19f933300641c2baa11"
    end
  end

  def install
    bin.install Dir["ojo_*"].first => "ojo"
  end

  test do
    system "#{bin}/ojo", "--version"
  end
end
