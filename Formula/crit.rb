class Crit < Formula
  desc "Browser-based markdown review tool with inline commenting"
  homepage "https://github.com/tomasz-tomczyk/crit"
  version "0.24.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.24.0/crit-darwin-arm64"
      sha256 "5670f79f2f06c4e15b7c64dd11423357208917d4b25f18ba4c904a5c725b138a"
    end
    on_intel do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.24.0/crit-darwin-amd64"
      sha256 "4213fa2d09a1771d35042e6c68796fd758694c9aacc92224010be53d9d577e2f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.24.0/crit-linux-arm64"
      sha256 "abe4ce73ca9ced0603781429132ec82e5d1b40684254443f25f71299e5ed5b8f"
    end
    on_intel do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.24.0/crit-linux-amd64"
      sha256 "f58dbcc865a0c310845faeb88bde11f8d90b5ca811ac7d9f5384c9e51e3b0499"
    end
  end

  def install
    binary = Dir["crit-*"].first || "crit"
    bin.install binary => "crit"
  end

  test do
    assert_match "0.24.0", shell_output("#{bin}/crit --version").strip
  end
end
