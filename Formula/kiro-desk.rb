class KiroDesk < Formula
  desc "Native Rust web workspace and ACP server for kiro-cli"
  homepage "https://github.com/luandnh/kiro-desk"
  version "1.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/luandnh/kiro-desk/releases/download/v#{version}/kiro-desk-macos-arm64.tar.gz"
      sha256 "2be7a28d09068a6783e787d90193260a8811f17e247e139acaff4e7f0051cdd0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/luandnh/kiro-desk/releases/download/v#{version}/kiro-desk-linux-x64.tar.gz"
      sha256 "f5c12d21f345858668f2be014e2e2a071fa66cb9b32a75a72e897a306a1870d5"
    end
  end

  def install
    bin.install "kiro-desk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kiro-desk --version")
  end
end
