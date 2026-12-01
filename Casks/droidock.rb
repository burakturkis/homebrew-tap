cask "droidock" do
  version "0.1.60"
  sha256 "d51ad4eb1b1ac53e05fc50c656945e7cb0e146c62fc472c3d0f140565a7a861d"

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
