cask "hagos-app" do
  version "0.4.0"
  sha256 "d9b7fe9b21885c501e20adfafdeba4bb7319d4e154ed86dd72f8b75f03c48434"

  url "https://github.com/haplydev/hagos-releases/releases/download/v#{version}/hagos-app_#{version}.zip"
  name "Hagos"
  desc "Hagos in the menu bar, and its web app in a window"
  homepage "https://hagos.dev/"

  livecheck do
    skip "Written on each release"
  end

  depends_on cask: "haplydev/tap/hagos"
  depends_on macos: :tahoe

  app "Hagos.app"

  uninstall quit: "dev.hagos.mac"

  zap trash: [
    "~/Library/Preferences/dev.hagos.mac.plist",
    "~/Library/WebKit/dev.hagos.mac",
  ]

  caveats <<~EOS
    Open Hagos once from Applications. "Open at login" in its menu in the
    menu bar starts it with the Mac. It talks to the watch service:
      hagos watch --install
    Its window shows your hub's web app. Paste the address this prints into
    it (needs Tailscale):
      hagos phone
  EOS
end
