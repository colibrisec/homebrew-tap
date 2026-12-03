class Ojo < Formula
  desc "Security scanner for dependencies, secrets, misconfiguration, and code"
  homepage "https://github.com/colibrisec/ojo"
  version "0.5.1"
  license "GPL-2.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/colibrisec/ojo/releases/download/v0.5.1/ojo_v0.5.1_darwin_arm64"
      sha256 "ade0eb2232df4774a3f1231b18835e9d36c2b81647ddb7567340e2550fb5324a"
    else
      url "https://github.com/colibrisec/ojo/releases/download/v0.5.1/ojo_v0.5.1_darwin_amd64"
      sha256 "8f989dbd57c5f917e0dba58e7e0c259d9449bbd5ae72e1ed33d2dcc210ca130a"
    end
  end

  def install
    bin.install Dir["ojo_*"].first => "ojo"
  end

  test do
    system "#{bin}/ojo", "--version"
  end
end
