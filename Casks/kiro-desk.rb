cask "kiro-desk" do
  version "1.4.2"
  sha256 "70ae2888d6e17443bb00868ff4bbfb1b9caf519131d0f2fbe5aa02bff0852bad"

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
