cask "crispyshot" do
  version "1.3.4"
  sha256 "6bb1fe0fbcc5059d0cd05ee8b9533ecfb76e1a4a6cf340f89a26f7ac47617eec"

  url "https://cdn.neisterse.com/crispyshot/releases/#{version}/CrispyShot_#{version}.dmg"
  name "CrispyShot"
  desc "Menu bar screenshot tool with annotation and pixelation"
  homepage "https://crispyshot.neisterse.com/"

  livecheck do
    url "https://cdn.neisterse.com/crispyshot/releases/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "CrispyShot.app"

  uninstall quit: "com.bturkis.crispyshot.macos"

  zap trash: [
    "~/Library/Application Support/CrispyShot",
    "~/Library/Caches/com.bturkis.crispyshot.macos",
    "~/Library/HTTPStorages/com.bturkis.crispyshot.macos",
    "~/Library/Logs/CrispyShot",
    "~/Library/Preferences/com.bturkis.crispyshot.macos.plist",
  ]
end
