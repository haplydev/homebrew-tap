cask "hagos-app" do
  version "0.3.1"
  sha256 "65570773b637aa0b3f9ea47194ebd3fa90e987697f8138790d228ae5415cc966"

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
