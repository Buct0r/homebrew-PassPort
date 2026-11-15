class Passport < Formula
  desc "A secure password manager for macOS and Linux (GUI + CLI)"
  homepage "https://github.com/Buct0r/PassPort"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Buct0r/PassPort/releases/download/v1.0.0/PassPort-gui-1.0.0-darwin-arm64.tar.gz"
      sha256 "89072012b6d66fff312e15519470f51ed4c6da792885d9b7acaae94de926c167"

      resource "cli" do
        url "https://github.com/Buct0r/PassPort/releases/download/v1.0.0/PassPort-cli-1.0.0-darwin-arm64.tar.gz"
        sha256 "7910015f240cc110cdc6bd956b954451795b83cc212a8ce12daf99374384266a"
      end
    else
      url "https://github.com/Buct0r/PassPort/releases/download/v1.0.0/PassPort-gui-1.0.0-darwin-amd64.tar.gz"
      sha256 "1f2fccf1415c7fcb886e3a4a320e6850a81a99f2c9a791edadd8b7e7e78d5fbe"

      resource "cli" do
        url "https://github.com/Buct0r/PassPort/releases/download/v1.0.0/PassPort-cli-1.0.0-darwin-amd64.tar.gz"
        sha256 "7910015f240cc110cdc6bd956b954451795b83cc212a8ce12daf99374384266a"
      end
    end
  end

  on_linux do
    url "https://github.com/Buct0r/PassPort/releases/download/v1.0.0/PassPort-gui-1.0.0-linux-amd64.tar.gz"
    sha256 "cec8b58475a3241412da19b0bb934c8f77ef8d637f187ee20521bbba548cf190"

    resource "cli" do
      url "https://github.com/Buct0r/PassPort/releases/download/v1.0.0/PassPort-cli-1.0.0-linux-amd64.tar.gz"
      sha256 "7910015f240cc110cdc6bd956b954451795b83cc212a8ce12daf99374384266a"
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
