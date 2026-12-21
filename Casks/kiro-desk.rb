cask "kiro-desk" do
  version "1.3.1"
  sha256 "78bc4408e3a3a0cbfc3f3dd591800dc06bfdb95e42701d00920c4a73518efa01"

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
