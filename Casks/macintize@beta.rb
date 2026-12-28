cask "macintize@beta" do
  version "3.2.0-beta.3"
  sha256 "dc32b1fee802481418d08e01d4f90f621f9343b8a6efc4b3e877af2138445a1d"

  url "https://github.com/marinegundoctor/macintize/releases/download/v#{version}/macintize-#{version}-arm64.dmg"
  name "macintize (Beta)"
  desc "Open-source macOS app cleaner, uninstaller, and system maintenance utility (beta channel)"
  homepage "https://github.com/marinegundoctor/macintize"

  conflicts_with cask: "macintize"
  depends_on macos: :tahoe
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
    This is the macintize beta pre-release channel (v#{version}).
    It is currently ad-hoc signed while Apple Developer Program verification is pending.
    If macOS Gatekeeper blocks the first launch, clear the quarantine attribute once:

      xattr -cr #{appdir}/macintize.app
  EOS
end
