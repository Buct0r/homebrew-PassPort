class Passport < Formula
  desc "A secure password manager for macOS (GUI + CLI)"
  homepage "https://github.com/Buct0r/PassPort"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Buct0r/PassPort/releases/download/v0.3.0/PassPort-gui-0.3.0-darwin-arm64.tar.gz"
      sha256 "257d79c29d0beb6f4b8f541c1637c88654a7fe7c0a981ba48431c7d9c681230f"

      resource "cli" do
        url "https://github.com/Buct0r/PassPort/releases/download/v0.3.0/PassPort-cli-0.3.0-darwin-arm64.tar.gz"
        sha256 "fa2bd878b82db4b2d271f29908c87375930f0cd7e133f20c8b2b84fbdc4f5040"
      end
    else
      url "https://github.com/Buct0r/PassPort/releases/download/v0.3.0/PassPort-gui-0.3.0-darwin-amd64.tar.gz"
      sha256 "d23806c29480258eeab36043cae9ea2b08fc957fce60984c90d32d0d894f3046"

      resource "cli" do
        url "https://github.com/Buct0r/PassPort/releases/download/v0.3.0/PassPort-cli-0.3.0-darwin-amd64.tar.gz"
        sha256 "fa2bd878b82db4b2d271f29908c87375930f0cd7e133f20c8b2b84fbdc4f5040"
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
