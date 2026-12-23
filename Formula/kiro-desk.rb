class KiroDesk < Formula
  desc "Native Rust web workspace and ACP server for kiro-cli"
  homepage "https://github.com/luandnh/kiro-desk"
  version "1.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/luandnh/kiro-desk/releases/download/v#{version}/kiro-desk-macos-arm64.tar.gz"
      sha256 "29534dd3561b58970de26d35fb9f29cafeaedc5f67d68f4b3148320339936dac"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/luandnh/kiro-desk/releases/download/v#{version}/kiro-desk-linux-x64.tar.gz"
      sha256 "ecbab7468a9a0f6e9d967f049563c9ad366302685b6cd2a4e3d1e09cd9332dfe"
    end
  end

  def install
    bin.install "kiro-desk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kiro-desk --version")
  end
end
