class Passport < Formula
  desc "A secure password manager for macOS (GUI + CLI)"
  homepage "https://github.com/Buct0r/PassPort"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Buct0r/PassPort/releases/download/v0.3.1/PassPort-gui-0.3.1-darwin-arm64.tar.gz"
      sha256 "26199ced397e72f780152bf380b1e5634ee710036602ca84bed7e45b3b723451"

      resource "cli" do
        url "https://github.com/Buct0r/PassPort/releases/download/v0.3.1/PassPort-cli-0.3.1-darwin-arm64.tar.gz"
        sha256 "5b8645854c0294dff36181a4a6a0d21d4dd03e91b5dda5dc0b50fff0b233a036"
      end
    else
      url "https://github.com/Buct0r/PassPort/releases/download/v0.3.1/PassPort-gui-0.3.1-darwin-amd64.tar.gz"
      sha256 "dcd2c5c5b6cb1c7856159203ed4dae280a3a18fa812f90c881ab5c7f6fc6737a"

      resource "cli" do
        url "https://github.com/Buct0r/PassPort/releases/download/v0.3.1/PassPort-cli-0.3.1-darwin-amd64.tar.gz"
        sha256 "5b8645854c0294dff36181a4a6a0d21d4dd03e91b5dda5dc0b50fff0b233a036"
      end
    end
  end

  def install
    bin.install "passport"
    resource("cli").stage { bin.install "passport-cli" }
  end

  test do
    system "#{bin}/passport", "--version"
  end
end
