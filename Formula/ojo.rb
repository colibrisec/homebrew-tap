class Ojo < Formula
  desc "Security scanner for dependencies, secrets, misconfiguration, and code"
  homepage "https://github.com/colibrisec/ojo"
  version "0.4.0"
  license "GPL-2.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/colibrisec/ojo/releases/download/v0.4.0/ojo_v0.4.0_darwin_arm64"
      sha256 "da94fe5308a5e493885f481335c81c74e117755bf1a32ee7aadb112f2abb0819"
    else
      url "https://github.com/colibrisec/ojo/releases/download/v0.4.0/ojo_v0.4.0_darwin_amd64"
      sha256 "1d9ab0e5e9d7fdd3b0cfef2ec7e08a27616a17d5414d97e3573969cadd01a129"
    end
  end

  def install
    bin.install Dir["ojo_*"].first => "ojo"
  end

  test do
    system "#{bin}/ojo", "--version"
  end
end
