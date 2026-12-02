cask "agy-usage" do
  version "0.2.4"
  sha256 "a0e5c4242294aa5c537928da3c09913f18401b7911398613f77f93ef30059169"

  url "https://github.com/KimseungMoo/agy-usage/releases/download/v#{version}/AgyUsage-macos-universal.dmg"
  name "AgyUsage"
  desc "Menu bar app for checking Antigravity and Codex quota usage on demand"
  homepage "https://github.com/KimseungMoo/agy-usage"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "AgyUsage.app"

  uninstall launchctl: "io.github.kimseungmoo.agy-usage",
            quit:      "io.github.kimseungmoo.agy-usage"

  zap trash: [
    "~/Library/Application Support/AgyUsage",
    "~/Library/LaunchAgents/io.github.kimseungmoo.agy-usage.plist",
    "~/Library/Preferences/io.github.kimseungmoo.agy-usage.plist",
  ]

  caveats <<~EOS
    AgyUsage is ad-hoc signed and not notarized with an Apple Developer ID.
    If macOS blocks the first launch, allow it in System Settings -> Privacy & Security
    or run:
      xattr -dr com.apple.quarantine /Applications/AgyUsage.app
  EOS
end
