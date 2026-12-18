class Passport < Formula
  desc "A secure password manager for macOS and Linux (GUI + CLI)"
  homepage "https://github.com/Buct0r/PassPort"
  version "1.0.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Buct0r/PassPort/releases/download/v1.0.2/PassPort-gui-1.0.2-darwin-arm64.tar.gz"
      sha256 "f6a955fa319c8a822cb840430bda457291ac32208295f25af3ed76961d333f67"

      resource "cli" do
        url "https://github.com/Buct0r/PassPort/releases/download/v1.0.2/PassPort-cli-1.0.2-darwin-arm64.tar.gz"
        sha256 "f6a955fa319c8a822cb840430bda457291ac32208295f25af3ed76961d333f67"
      end
    else
      url "https://github.com/Buct0r/PassPort/releases/download/v1.0.2/PassPort-gui-1.0.2-darwin-amd64.tar.gz"
      sha256 "f6a955fa319c8a822cb840430bda457291ac32208295f25af3ed76961d333f67"

      resource "cli" do
        url "https://github.com/Buct0r/PassPort/releases/download/v1.0.2/PassPort-cli-1.0.2-darwin-amd64.tar.gz"
        sha256 "f6a955fa319c8a822cb840430bda457291ac32208295f25af3ed76961d333f67"
      end
    end
  end

  on_linux do
    url "https://github.com/Buct0r/PassPort/releases/download/v1.0.2/PassPort-gui-1.0.2-linux-amd64.tar.gz"
    sha256 "a2bbf41b57742b32211a92b6106ed8c30be5d441d8105597424f16e7391e18b2"

    resource "cli" do
      url "https://github.com/Buct0r/PassPort/releases/download/v1.0.2/PassPort-cli-1.0.2-linux-amd64.tar.gz"
      sha256 "f6a955fa319c8a822cb840430bda457291ac32208295f25af3ed76961d333f67"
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
