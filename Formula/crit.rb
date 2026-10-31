class Crit < Formula
  desc "Browser-based markdown review tool with inline commenting"
  homepage "https://github.com/tomasz-tomczyk/crit"
  version "0.23.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.23.2/crit-darwin-arm64"
      sha256 "b97dcfb1c54f301cfba4a1b92edaaa6e9f9a3c0ba5230120aa79f6d8253fbd35"
    end
    on_intel do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.23.2/crit-darwin-amd64"
      sha256 "3a3effd5afcd5843feadf1b326deb6271317988089abd027db74addbeb79534e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.23.2/crit-linux-arm64"
      sha256 "fc1cc46624d5573157336e96bc3b93c965cd649eb8168f966b8b93f77c0b4072"
    end
    on_intel do
      url "https://github.com/tomasz-tomczyk/crit/releases/download/v0.23.2/crit-linux-amd64"
      sha256 "10aa756a3146362be3a349cc8223955e23a1cd6daa0abbb13dd500741f793a90"
    end
  end

  def install
    binary = Dir["crit-*"].first || "crit"
    bin.install binary => "crit"
  end

  test do
    assert_match "0.23.2", shell_output("#{bin}/crit --version").strip
  end
end
