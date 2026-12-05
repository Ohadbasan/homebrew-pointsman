cask "pointsman" do
  version "0.2.0"
  sha256 "ca5b711b18a830ead3f2a7d3cd3628fc2e55140f6816cae4ee2d9bfb0d88677c"

  url "https://github.com/Ohadbasan/pointsman/releases/download/v#{version}/Pointsman-#{version}.zip"
  name "Pointsman"
  desc "Link router and browser picker"
  homepage "https://github.com/Ohadbasan/pointsman"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Pointsman.app"

  # The app is ad-hoc signed, not notarized. Without this, Gatekeeper blocks the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Pointsman.app"]
  end

  uninstall quit: "dev.pointsman.Pointsman"

  zap trash: [
    "~/Library/Application Support/BraveSoftware/Brave-Browser/NativeMessagingHosts/dev.pointsman.pointsman.json",
    "~/Library/Application Support/Chromium/NativeMessagingHosts/dev.pointsman.pointsman.json",
    "~/Library/Application Support/Google/Chrome Beta/NativeMessagingHosts/dev.pointsman.pointsman.json",
    "~/Library/Application Support/Google/Chrome Canary/NativeMessagingHosts/dev.pointsman.pointsman.json",
    "~/Library/Application Support/Google/Chrome for Testing/NativeMessagingHosts/dev.pointsman.pointsman.json",
    "~/Library/Application Support/Google/Chrome/NativeMessagingHosts/dev.pointsman.pointsman.json",
    "~/Library/Application Support/Microsoft Edge/NativeMessagingHosts/dev.pointsman.pointsman.json",
    "~/Library/Application Support/Pointsman",
    "~/Library/Application Support/Vivaldi/NativeMessagingHosts/dev.pointsman.pointsman.json",
    "~/Library/Logs/Pointsman",
    "~/Library/Preferences/dev.pointsman.Pointsman.plist",
  ]

  caveats <<~EOS
    Finish setup (macOS only lets you do these):
      1. Open Pointsman and click "Make Default…" in Settings, then "Use “Pointsman”".
      2. Menu bar icon › "Grant Access to Browser Profiles…" › Grant Access in each panel.
      3. Optional, Option+click links inside Chrome: chrome://extensions › Developer mode ›
         Load unpacked › #{appdir}/Pointsman.app/Contents/Resources/ChromeExtension
  EOS
end
