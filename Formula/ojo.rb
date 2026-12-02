class Ojo < Formula
  desc "Security scanner for dependencies, secrets, misconfiguration, and code"
  homepage "https://github.com/colibrisec/ojo"
  version "0.5.0"
  license "GPL-2.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/colibrisec/ojo/releases/download/v0.5.0/ojo_v0.5.0_darwin_arm64"
      sha256 "411e382e78ac7436b9562d1f61d795e64e96655b050d08d28fbf2446b9eedf86"
    else
      url "https://github.com/colibrisec/ojo/releases/download/v0.5.0/ojo_v0.5.0_darwin_amd64"
      sha256 "704441381f5c60de46d726d84e49b051451c509a9c570410a8570b4c01ffae0b"
    end
  end

  def install
    bin.install Dir["ojo_*"].first => "ojo"
  end

  test do
    system "#{bin}/ojo", "--version"
  end
end
