cask "macintize" do
  version "3.1.3"
  sha256 "13c401e4a84f3a24705ec530937d3e1a9d796135d736e8554b70932a983e03db"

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
