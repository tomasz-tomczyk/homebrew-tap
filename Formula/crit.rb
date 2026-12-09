class Crit < Formula
  desc "Browser-based markdown review tool with inline commenting"
  homepage "https://github.com/tomasz-tomczyk/crit"
  version "0.25.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.25.0/crit-darwin-arm64"
      sha256 "f0c276ddd3313148dfee330f840cd27198f4600c722a75a3dccf4d602b0a9977"
    end
    on_intel do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.25.0/crit-darwin-amd64"
      sha256 "ae92242b2a5b5fb346e7bc896ad9ddc5623c5c99cc1ff3ea545a709a577c3d03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.25.0/crit-linux-arm64"
      sha256 "abc80edc03dd1c0847179bffe659c34f5f25e0249284bd448a6e5ccef223852f"
    end
    on_intel do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.25.0/crit-linux-amd64"
      sha256 "a562f20b0a7a7ac08fea8623b8491d84c52f5f00128b7e2c0c7c57868f5560f8"
    end
  end

  def install
    binary = Dir["crit-*"].first || "crit"
    bin.install binary => "crit"
  end

  test do
    assert_match "0.25.0", shell_output("#{bin}/crit --version").strip
  end
end
