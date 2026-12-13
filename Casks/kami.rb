cask "kami" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.0"
  sha256 arm:   "fe6605b7f7a7d063bb2be30a21c2a545e4303e47251fc01c7c41a7012e065dda",
         intel: "72c7c8a5b76c639b9b6dd2c99b82f5a1afd3b60d802858691e9b0470cb93a346"

  url "https://github.com/Umupa/Kami/releases/download/v#{version}/Kami.#{version}.#{arch}.dmg"
  name "Kami"
  desc "常驻菜单栏的桌面 AI 工具箱"
  homepage "https://github.com/Umupa/Kami"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  preflight do
    odie "Kami 需要 macOS 15.2 或更新版本" if MacOS.version == :sequoia && MacOS.full_version < "15.2"
  end

  app "Kami.app"

  uninstall quit: "dev.umupa.kami"

  zap trash: [
        "~/Library/Application Support/Kami/config.json",
        "~/Library/Application Support/Kami/config.schema.json",
        "~/Library/Logs/Kami",
        "~/Library/Preferences/dev.umupa.kami.plist",
      ],
      rmdir: "~/Library/Application Support/Kami"

  caveats <<~EOS
    Kami 用自签名证书签名。第一次打开时 macOS 会提示无法验证开发者：
    在「系统设置 → 隐私与安全性」里点「仍要打开」。
  EOS
end
