class PassportCli < Formula
  desc "A secure password manager CLI for macOS and Linux"
  homepage "https://github.com/Buct0r/PassPort"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Buct0r/PassPort/releases/download/v0.3.1/PassPort-cli-0.3.1-darwin-arm64.tar.gz"
      sha256 "5b8645854c0294dff36181a4a6a0d21d4dd03e91b5dda5dc0b50fff0b233a036"
    else
      url "https://github.com/Buct0r/PassPort/releases/download/v0.3.1/PassPort-cli-0.3.1-darwin-amd64.tar.gz"
      sha256 "5b8645854c0294dff36181a4a6a0d21d4dd03e91b5dda5dc0b50fff0b233a036"
    end
  end

  on_linux do
    url "https://github.com/Buct0r/PassPort/releases/download/v0.3.1/PassPort-cli-0.3.1-linux-amd64.tar.gz"
    sha256 "5b8645854c0294dff36181a4a6a0d21d4dd03e91b5dda5dc0b50fff0b233a036"
  end

  def install
    bin.install "passport-cli"
  end

  test do
    system "#{bin}/passport-cli", "--version"
  end
end
