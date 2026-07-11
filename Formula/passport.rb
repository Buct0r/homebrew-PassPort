class Passport < Formula
  desc "A secure password manager for macOS and Linux (GUI + CLI)"
  homepage "https://github.com/Buct0r/PassPort"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Buct0r/PassPort/releases/download/v0.4.0/PassPort-gui-0.4.0-darwin-arm64.tar.gz"
      sha256 "da128dc1eac83b0553d322c11b3bd65effb03daf5461fe177d431c395ccc72f9"

      resource "cli" do
        url "https://github.com/Buct0r/PassPort/releases/download/v0.4.0/PassPort-cli-0.4.0-darwin-arm64.tar.gz"
        sha256 "cab7f362c209d993ba542c3a2ff768c1572f4b30057298d32b6e2462a9cfb7a8"
      end
    else
      url "https://github.com/Buct0r/PassPort/releases/download/v0.4.0/PassPort-gui-0.4.0-darwin-amd64.tar.gz"
      sha256 "3b7cf04a77240c2dceda855d98f471a67288fd3edd291429859e6b27e7d7b5f1"

      resource "cli" do
        url "https://github.com/Buct0r/PassPort/releases/download/v0.4.0/PassPort-cli-0.4.0-darwin-amd64.tar.gz"
        sha256 "cab7f362c209d993ba542c3a2ff768c1572f4b30057298d32b6e2462a9cfb7a8"
      end
    end
  end

  on_linux do
    url "https://github.com/Buct0r/PassPort/releases/download/v0.4.0/PassPort-gui-0.4.0-linux-amd64.tar.gz"
    sha256 "fc26b2db0f4776b45b6d55f76c1847a9cc7e0bced413596bcdb80a44749627e9"

    resource "cli" do
      url "https://github.com/Buct0r/PassPort/releases/download/v0.4.0/PassPort-cli-0.4.0-linux-amd64.tar.gz"
      sha256 "cab7f362c209d993ba542c3a2ff768c1572f4b30057298d32b6e2462a9cfb7a8"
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
