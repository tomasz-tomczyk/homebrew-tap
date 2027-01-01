class Crit < Formula
  desc "Browser-based markdown review tool with inline commenting"
  homepage "https://github.com/tomasz-tomczyk/crit"
  version "0.26.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.26.0/crit-darwin-arm64"
      sha256 "5196efbfff8e2180d1c5286f541396e7819241dd27fa84cce649e5aa21c4d798"
    end
    on_intel do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.26.0/crit-darwin-amd64"
      sha256 "3719660e5d15041872e20d1b440d99da82337a1c59cd4b7d2a9f384d37f76c22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.26.0/crit-linux-arm64"
      sha256 "91d7bee30f2d5a98d0a3707f125ff678767653d4e063da3dce238e0e68863bc8"
    end
    on_intel do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.26.0/crit-linux-amd64"
      sha256 "12b77c470f8dab29e3454f944d7fc5d41e82e4451dd4ddd55d2a745dfbeed481"
    end
  end

  def install
    binary = Dir["crit-*"].first || "crit"
    bin.install binary => "crit"
  end

  test do
    assert_match "0.26.0", shell_output("#{bin}/crit --version").strip
  end
end
