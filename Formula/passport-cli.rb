class PassportCli < Formula
  desc "A secure password manager CLI for macOS and Linux"
  homepage "https://github.com/Buct0r/PassPort"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Buct0r/PassPort/releases/download/v0.3.0/PassPort-cli-0.3.0-darwin-arm64.tar.gz"
      sha256 "fa2bd878b82db4b2d271f29908c87375930f0cd7e133f20c8b2b84fbdc4f5040"
    else
      url "https://github.com/Buct0r/PassPort/releases/download/v0.3.0/PassPort-cli-0.3.0-darwin-amd64.tar.gz"
      sha256 "fa2bd878b82db4b2d271f29908c87375930f0cd7e133f20c8b2b84fbdc4f5040"
    end
  end

  on_linux do
    url "https://github.com/Buct0r/PassPort/releases/download/v0.3.0/PassPort-cli-0.3.0-linux-amd64.tar.gz"
    sha256 "fa2bd878b82db4b2d271f29908c87375930f0cd7e133f20c8b2b84fbdc4f5040"
  end

  def install
    bin.install "passport-cli"
  end

  test do
    system "#{bin}/passport-cli", "--version"
  end
end
