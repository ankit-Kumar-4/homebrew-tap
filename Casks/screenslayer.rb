cask "screenslayer" do
  version "1.0.0"
  sha256 "27aff469eb39773dc8915c75e94211d2cee873270ddfd7ae68e596ad774db131"

  url "https://github.com/ankit-Kumar-4/homebrew-screenslayer/releases/download/v#{version}/ScreenSlayer-#{version}.zip"
  name "ScreenSlayer"
  desc "Native macOS desktop companion featuring Tanjiro Kamado with Water Breathing FX and app/UI climbing"
  homepage "https://github.com/ankit-Kumar-4/homebrew-screenslayer"

  depends_on macos: ">= :sonoma"

  app "ScreenSlayer.app"

  zap trash: [
    "~/Library/Application Support/ScreenSlayer",
    "~/Library/Preferences/com.screenslayer.app.plist",
  ]

  caveats <<~EOS
    ScreenSlayer is distributed as a free app without Apple notarization.
    To avoid macOS Gatekeeper prompts on install and updates, use:
      brew install --cask --no-quarantine ankit-Kumar-4/screenslayer/screenslayer
      brew upgrade --cask --no-quarantine screenslayer

    For Gravity Mode climbing on side panels, chat boxes, menus, and notifications,
    grant Accessibility permission once in:
      System Settings → Privacy & Security → Accessibility → ScreenSlayer
    Future signed updates keep this permission automatically.
  EOS
end
