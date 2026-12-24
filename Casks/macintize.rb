cask "macintize" do
  version "1.0.3"
  sha256 "3e91dd27602a5c4f7855350941b8a802abcc6ae7d7fbf1579371a59f70777330"

  url "https://github.com/marinegundoctor/macintize/releases/download/v#{version}/macintize-#{version}-arm64.dmg"
  name "macintize"
  desc "Open-source macOS app cleaner, uninstaller, and system maintenance utility"
  homepage "https://github.com/marinegundoctor/macintize"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"
  depends_on arch: :arm64

  app "macintize.app"
  binary "#{appdir}/macintize.app/Contents/Helpers/macintize"

  zap trash: [
    "~/Library/Application Support/com.margun.macintize",
    "~/Library/Caches/com.margun.macintize",
    "~/Library/Logs/macintize",
    "~/Library/Preferences/com.margun.macintize.plist",
  ]

  caveats <<~EOS
    macintize is currently ad-hoc signed while Apple Developer Program verification is pending.
    If macOS Gatekeeper blocks the first launch, clear the quarantine attribute once:

      xattr -cr #{appdir}/macintize.app
  EOS
end
