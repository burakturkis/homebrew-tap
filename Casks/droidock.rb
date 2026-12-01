cask "droidock" do
  version "0.1.61"
  sha256 "b50720fcb6a6c8b497be85810b2e04fe9e5109b103bd29dd674f14f3537be534"

  url "https://cdn.neisterse.com/droidock/releases/#{version}/Droidock_#{version}_aarch64.dmg"
  name "Droidock"
  desc "Control panel for local LLM servers"
  homepage "https://droidock.neisterse.com/"

  livecheck do
    url "https://cdn.neisterse.com/droidock/releases/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Droidock.app"

  uninstall quit: "com.burakturkis.droidock"

  zap trash: [
    "~/Library/Application Support/droidock",
    "~/Library/Caches/com.burakturkis.droidock",
    "~/Library/Caches/droidock",
    "~/Library/HTTPStorages/droidock.binarycookies",
    "~/Library/Preferences/com.burakturkis.droidock.plist",
    "~/Library/WebKit/com.burakturkis.droidock",
    "~/Library/WebKit/droidock",
  ]
end
