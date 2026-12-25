cask "monoflick-companion" do
  version "1.6.0"
  sha256 "9e921190895e3325f72111d882fb485d499e440594984438015ae5488bf0f7f6"

  url "https://github.com/foo-tec/monoflick-releases/releases/download/v#{version}/MonoFlick-Companion-#{version}.dmg"
  name "MonoFlick Companion"
  desc "Companion for the one-handed iPhone keyboard MonoFlick"
  homepage "https://foo-tec.com/monoflick/"

  livecheck do
    skip "Version is managed via direct commits to this tap"
  end

  conflicts_with cask: "monoflick-companion@1.0.0"
  depends_on macos: :sequoia

  app "MonoFlick Companion.app"

  zap trash: [
    "~/Library/Application Support/MonoFlick Companion",
    "~/Library/Preferences/dev.foo.MonoFlick.Companion.plist",
  ]
end
