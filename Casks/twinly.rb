cask "twinly" do
  version "1.2.4"
  sha256 "a4039044adb7d453d21a77e20bda5ed9944e321d36405a5bb97fc4456598ab76"

  url "https://github.com/onlymasumrana/Twinly/releases/download/v#{version}/Twinly.dmg"
  name "Twinly"
  desc "Run multiple isolated instances of any app and CLI tools side by side"
  homepage "https://github.com/onlymasumrana/Twinly"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Twinly.app"

  zap trash: [
    "~/Library/Application Support/Twinly",
    "~/Library/Preferences/io.twinly.Twinly.plist",
  ]

  caveats <<~EOS
    Twinly is an open-source, ad-hoc signed app. If macOS Gatekeeper blocks the first launch, run:
      xattr -dr com.apple.quarantine "/Applications/Twinly.app"
    or right-click Twinly.app in /Applications and choose Open.
  EOS
end
