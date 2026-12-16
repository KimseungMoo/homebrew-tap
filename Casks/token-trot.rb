cask "token-trot" do
  version "0.2.0"
  sha256 "48b3edfb8c7902e91eb19ccf54ab69719a0e3531b30575ffbfe7f908a647853e"

  url "https://github.com/KimseungMoo/TokenTrot/releases/download/v#{version}/TokenTrot-macos-universal.zip"
  name "TokenTrot"
  desc "Menu bar app for tracking local AI token usage, history, and alerts"
  homepage "https://github.com/KimseungMoo/TokenTrot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "TokenTrot.app"

  zap trash: [
    "~/Library/Application Support/TokenTrot",
    "~/Library/Preferences/dev.sunmoo.TokenTrot.plist",
    "~/Library/Preferences/local.sunmoo.TokenTrot.plist",
  ]

  caveats <<~EOS
    TokenTrot is ad-hoc signed and not notarized. If macOS blocks its first
    launch, allow it in System Settings > Privacy & Security.
    Remove any older copy in ~/Applications to avoid duplicate app bundles.
  EOS
end
