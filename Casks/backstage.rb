cask "backstage" do
  version "1.5.1"
  sha256 "8ece6e2a30b1c32e919d35d1c68199678b8a7257bab58f020cadc8e48e72894b"

  url "https://github.com/andrewfitz/backstage/releases/download/v#{version}/Backstage-#{version}.dmg"
  name "Backstage"
  desc "Hidden display where coding agents test apps and where you send yours"
  homepage "https://github.com/andrewfitz/backstage"

  livecheck do
    url "https://github.com/andrewfitz/backstage/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Backstage.app"
  binary "#{appdir}/Backstage.app/Contents/MacOS/backstage"

  uninstall quit: "dev.backstage.app"

  zap trash: [
    "~/.backstage",
    "~/Library/Caches/dev.backstage.app",
    "~/Library/HTTPStorages/dev.backstage.app",
    "~/Library/Preferences/dev.backstage.app.plist",
  ]

  caveats <<~EOS
    Open Backstage (it lives in the menu bar), then grant it Accessibility, Screen & System
    Audio Recording and System Audio Recording Only in System Settings › Privacy & Security:
      backstage doctor
    Add the skill (and hook) to your coding agents:
      backstage install --hooks
  EOS
end
