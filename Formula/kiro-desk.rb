class KiroDesk < Formula
  desc "Native Rust web workspace and ACP server for kiro-cli"
  homepage "https://github.com/luandnh/kiro-desk"
  version "1.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/luandnh/kiro-desk/releases/download/v#{version}/kiro-desk-macos-arm64.tar.gz"
      sha256 "79df956f23faf87eec33633c5389497f69cbfc7d7d0df6192adfcc84b5ddd70d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/luandnh/kiro-desk/releases/download/v#{version}/kiro-desk-linux-x64.tar.gz"
      sha256 "85abe3fa85de4c2f85b8db930e1983f23726c277a76a7d6dbf292412e99e101a"
    end
  end

  def install
    bin.install "kiro-desk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kiro-desk --version")
  end
end
