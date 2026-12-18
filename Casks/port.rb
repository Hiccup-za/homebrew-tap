cask "port" do
  version "0.2.0"
  sha256 "140ee58960f27deb80d72f55b413f1086f2ab15da7b85a3dee25c0c882892d0a"

  url "https://github.com/Hiccup-za/port-releases/releases/download/v#{version}/Port-#{version}.zip"
  name "Port"
  desc "Menu bar app that lists listening TCP ports and what opened them"
  homepage "https://github.com/Hiccup-za/port-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Port.app"

  uninstall quit: "com.port.menubar"

  zap trash: "~/Library/Preferences/com.port.menubar.plist"
end
