class KiroDesk < Formula
  desc "Native Rust web workspace and ACP server for kiro-cli"
  homepage "https://github.com/luandnh/kiro-desk"
  version "1.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/luandnh/kiro-desk/releases/download/v#{version}/kiro-desk-macos-arm64.tar.gz"
      sha256 "143b39cb42ff1064a7264cec69576587f4c441bf08993a919fb55c763dbb59a1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/luandnh/kiro-desk/releases/download/v#{version}/kiro-desk-linux-x64.tar.gz"
      sha256 "5cb9570dcc8cccacb94882ddcaeab927a3dd8daba94f35541c86c516f83bd9b0"
    end
  end

  def install
    bin.install "kiro-desk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kiro-desk --version")
  end
end
