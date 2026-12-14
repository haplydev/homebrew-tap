cask "hagos-app" do
  version "0.3.0"
  sha256 "00b7ecc259168ef180fa4b928c2460f280e696fccf0362c27eafc2faf37e651c"

  url "https://github.com/haplydev/hagos-releases/releases/download/v#{version}/hagos-app_#{version}.zip"
  name "Hagos"
  desc "Menu bar app for Hagos: new work, replies and status"
  homepage "https://hagos.dev/"

  livecheck do
    skip "Written on each release"
  end

  depends_on cask: "haplydev/tap/hagos"
  depends_on macos: :tahoe

  app "Hagos.app"

  uninstall quit: "dev.hagos.mac"

  caveats <<~EOS
    Open Hagos once from Applications. "Open at login" in its menu
    starts it with the Mac. It talks to the watch service:
      hagos watch --install
  EOS
end
