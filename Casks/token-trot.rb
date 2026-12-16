cask "token-trot" do
  version "0.1.0"
  sha256 "6eaa23011fb101bce2c3c0e95d1909456cc7a89d75e2aefa5d427be3043cf132"

  url "https://github.com/KimseungMoo/TokenTrot/releases/download/v#{version}/TokenTrot-macos-universal.zip"
  name "TokenTrot"
  desc "Menu bar app for tracking local AI token usage"
  homepage "https://github.com/KimseungMoo/TokenTrot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "TokenTrot.app"

  zap trash: "~/Library/Preferences/local.sunmoo.TokenTrot.plist"

  caveats <<~EOS
    TokenTrot is ad-hoc signed and not notarized. If macOS blocks its first
    launch, allow it in System Settings > Privacy & Security.
    Remove any older copy in ~/Applications to avoid duplicate app bundles.
  EOS
end
