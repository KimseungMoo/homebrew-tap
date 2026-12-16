cask "menubar-motto" do
  version "0.1.0"
  sha256 "cf98c40d3bb523815bd071ef80cb0f1a56dde9f5b5067ef900def9230160e059"

  url "https://github.com/KimseungMoo/menubar-motto/releases/download/v#{version}/MenubarMotto-macos-universal.zip"
  name "MenubarMotto"
  desc "Display a motto in the menu bar"
  homepage "https://github.com/KimseungMoo/menubar-motto"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "MenubarMotto.app"

  zap trash: [
    "~/Library/LaunchAgents/com.local.menubar-motto.plist",
    "~/Library/Preferences/com.local.menubar-motto.plist",
  ]

  caveats <<~EOS
    MenubarMotto is ad-hoc signed and not notarized. If macOS blocks its first
    launch, allow it in System Settings > Privacy & Security.
    To enable launch at login, use the app's settings. If you previously installed
    it in ~/Applications, remove that older installation before enabling it.
  EOS
end
