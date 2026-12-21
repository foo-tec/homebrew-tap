cask "monoflick-companion" do
  version "1.4.1"
  sha256 "35788f61ea5bf73875cbbd4b47aa0fa21ef9d5fac72e2ec15e49bb8d8f1b1178"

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
