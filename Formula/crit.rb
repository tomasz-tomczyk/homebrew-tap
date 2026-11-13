class Crit < Formula
  desc "Browser-based markdown review tool with inline commenting"
  homepage "https://github.com/tomasz-tomczyk/crit"
  version "0.23.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.23.3/crit-darwin-arm64"
      sha256 "c4c53e185cb2d09912a0707c8f15f12a63a18a79e5b1a98c9a466dde143a7295"
    end
    on_intel do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.23.3/crit-darwin-amd64"
      sha256 "21ace5b435b4c1a7b72d175d5cd23ddd5ef9d00669871695487ab66010c99a80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.23.3/crit-linux-arm64"
      sha256 "5c6f80ca647570f6d9a4b20b482f9a2e0869390ebeb9616179b846faf82ed018"
    end
    on_intel do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.23.3/crit-linux-amd64"
      sha256 "5d6ff2c3e01e9c46992b8d99966a1509705858a0328338b7b72fd512defe95ec"
    end
  end

  def install
    binary = Dir["crit-*"].first || "crit"
    bin.install binary => "crit"
  end

  test do
    assert_match "0.23.3", shell_output("#{bin}/crit --version").strip
  end
end
