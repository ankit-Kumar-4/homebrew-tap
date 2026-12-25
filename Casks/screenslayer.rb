cask "screenslayer" do
  version "1.1.5"
  sha256 "a9eec854e21f67f68840a7b7cf2758da587cee919896c96299837529345bddf2"

  url "https://github.com/ankit-Kumar-4/homebrew-tap/releases/download/v#{version}/ScreenSlayer-#{version}.zip"
  name "ScreenSlayer"
  desc "Native macOS desktop companion featuring Tanjiro Kamado with Water Breathing FX and app/UI climbing"
  homepage "https://github.com/ankit-Kumar-4/homebrew-tap"

  depends_on macos: ">= :sonoma"

  app "ScreenSlayer.app"

  zap trash: [
    "~/Library/Application Support/ScreenSlayer",
    "~/Library/Preferences/com.screenslayer.app.plist",
  ]

  caveats <<~EOS
    ScreenSlayer is distributed as a free app without Apple notarization.
    On first launch (if macOS displays an unverified-developer warning), open:
      System Settings → Privacy & Security → Open Anyway

    For Gravity Mode UI climbing across every clear human-visible boundary:
      • Visual Boundary Detection (recommended, in-memory only — never recorded):
        System Settings → Privacy & Security → Screen Recording → ScreenSlayer
      • Accessibility (optional — OS menus, notifications & semantic labels):
        System Settings → Privacy & Security → Accessibility → ScreenSlayer
    Future signed updates keep these permissions automatically.
  EOS
end
