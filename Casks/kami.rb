cask "kami" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.1"
  sha256 arm:   "8cd0ea0ec0c7160a8713036f81b3f8f2bf254cecc434ff65191bc09d356f1e7b",
         intel: "73732b4446c91bf4a083841dc7a10ad4154d22ed9a936172e07497ab7dbe0c4d"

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
