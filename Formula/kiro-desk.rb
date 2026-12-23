class KiroDesk < Formula
  desc "Native Rust web workspace and ACP server for kiro-cli"
  homepage "https://github.com/luandnh/kiro-desk"
  version "1.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/luandnh/kiro-desk/releases/download/v#{version}/kiro-desk-macos-arm64.tar.gz"
      sha256 "f2281c0b733e494559230b682f25d5a958af6901aac4c95756cdad3b307fb17b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/luandnh/kiro-desk/releases/download/v#{version}/kiro-desk-linux-x64.tar.gz"
      sha256 "7d0956c6db88fdad901453a086b8b62dc443065f2be3d3221a7f411907ca3d28"
    end
  end

  def install
    bin.install "kiro-desk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kiro-desk --version")
  end
end
