cask "monoflick-companion" do
  version "1.5.0"
  sha256 "4042149f4e9203a1a1d96c0fbbaa28ae93c8874bd88c577e7068a80d5b292826"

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
