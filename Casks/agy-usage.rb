cask "agy-usage" do
  version "0.2.5"
  sha256 "3f9b179beb3403b8fbea1a931adc5b19700532f9afb28cd02e34c1c1f1cefe4c"

  url "https://github.com/KimseungMoo/agy-usage/releases/download/v#{version}/AgyUsage-macos-universal.dmg"
  name "AgyUsage"
  desc "Menu bar app for checking Antigravity and Codex quota usage on demand"
  homepage "https://github.com/KimseungMoo/agy-usage"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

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
