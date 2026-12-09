class Crit < Formula
  desc "Browser-based markdown review tool with inline commenting"
  homepage "https://github.com/tomasz-tomczyk/crit"
  version "0.25.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.25.1/crit-darwin-arm64"
      sha256 "0711777745b5b5e689d2d58e30c97c9e93fd7511d2e0dab9b498eeeba791198b"
    end
    on_intel do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.25.1/crit-darwin-amd64"
      sha256 "3aa79621b80ea58e3014663484b3cd751a15801f68f10e1dc2063c11fbfe9cb5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.25.1/crit-linux-arm64"
      sha256 "99a3f4a675bbf9627a046a63c680e6cda2b4eda535be6f1f30646c986923d5d4"
    end
    on_intel do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.25.1/crit-linux-amd64"
      sha256 "6dd709c99ede6d832b0f554649aa6f6643530f4d3f36755f14a7ec2e75bc41b0"
    end
  end

  def install
    binary = Dir["crit-*"].first || "crit"
    bin.install binary => "crit"
  end

  test do
    assert_match "0.25.1", shell_output("#{bin}/crit --version").strip
  end
end
