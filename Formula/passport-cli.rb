class PassportCli < Formula
  desc "A secure password manager CLI for macOS and Linux"
  homepage "https://github.com/Buct0r/PassPort"
  version "1.0.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Buct0r/PassPort/releases/download/v1.0.2/PassPort-cli-1.0.2-darwin-arm64.tar.gz"
      sha256 "f6a955fa319c8a822cb840430bda457291ac32208295f25af3ed76961d333f67"
    else
      url "https://github.com/Buct0r/PassPort/releases/download/v1.0.2/PassPort-cli-1.0.2-darwin-amd64.tar.gz"
      sha256 "f6a955fa319c8a822cb840430bda457291ac32208295f25af3ed76961d333f67"
    end
  end

  on_linux do
    url "https://github.com/Buct0r/PassPort/releases/download/v1.0.2/PassPort-cli-1.0.2-linux-amd64.tar.gz"
    sha256 "f6a955fa319c8a822cb840430bda457291ac32208295f25af3ed76961d333f67"
  end

  def install
    bin.install "passport-cli"
  end

  test do
    system "#{bin}/passport-cli", "--version"
  end
end
