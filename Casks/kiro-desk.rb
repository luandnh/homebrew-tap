cask "kiro-desk" do
  version "1.5.1"
  sha256 "8b1b9a3aa5f85c0c51562191941a288ca9b2ea521c4af730ac4cfca3b5bf32eb"

  url "https://github.com/luandnh/kiro-desk/releases/download/v#{version}/Kiro.Desk_#{version}_aarch64.dmg",
      verified: "github.com/luandnh/kiro-desk/"
  name "Kiro Desk"
  desc "Native Tauri v2 desktop workspace for kiro-cli over ACP"
  homepage "https://github.com/luandnh/kiro-desk"

  depends_on macos: ">= :ventura"

  app "Kiro Desk.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Kiro Desk.app"],
                   sudo: false
  end

  zap trash: [
    "~/.config/kiro-desk",
    "~/.kiro-desk",
  ]
end
