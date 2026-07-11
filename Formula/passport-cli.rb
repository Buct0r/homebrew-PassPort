class PassportCli < Formula
  desc "A secure password manager CLI for macOS and Linux"
  homepage "https://github.com/Buct0r/PassPort"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Buct0r/PassPort/releases/download/v0.4.0/PassPort-cli-0.4.0-darwin-arm64.tar.gz"
      sha256 "cab7f362c209d993ba542c3a2ff768c1572f4b30057298d32b6e2462a9cfb7a8"
    else
      url "https://github.com/Buct0r/PassPort/releases/download/v0.4.0/PassPort-cli-0.4.0-darwin-amd64.tar.gz"
      sha256 "cab7f362c209d993ba542c3a2ff768c1572f4b30057298d32b6e2462a9cfb7a8"
    end
  end

  on_linux do
    url "https://github.com/Buct0r/PassPort/releases/download/v0.4.0/PassPort-cli-0.4.0-linux-amd64.tar.gz"
    sha256 "cab7f362c209d993ba542c3a2ff768c1572f4b30057298d32b6e2462a9cfb7a8"
  end

  def install
    bin.install "passport-cli"
  end

  test do
    system "#{bin}/passport-cli", "--version"
  end
end
