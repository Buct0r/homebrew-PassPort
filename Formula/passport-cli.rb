class PassportCli < Formula
  desc "A secure password manager CLI for macOS and Linux"
  homepage "https://github.com/Buct0r/PassPort"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Buct0r/PassPort/releases/download/v1.0.0/PassPort-cli-1.0.0-darwin-arm64.tar.gz"
      sha256 "7910015f240cc110cdc6bd956b954451795b83cc212a8ce12daf99374384266a"
    else
      url "https://github.com/Buct0r/PassPort/releases/download/v1.0.0/PassPort-cli-1.0.0-darwin-amd64.tar.gz"
      sha256 "7910015f240cc110cdc6bd956b954451795b83cc212a8ce12daf99374384266a"
    end
  end

  on_linux do
    url "https://github.com/Buct0r/PassPort/releases/download/v1.0.0/PassPort-cli-1.0.0-linux-amd64.tar.gz"
    sha256 "7910015f240cc110cdc6bd956b954451795b83cc212a8ce12daf99374384266a"
  end

  def install
    bin.install "passport-cli"
  end

  test do
    system "#{bin}/passport-cli", "--version"
  end
end
