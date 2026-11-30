cask "crispyshot" do
  version "1.3.3"
  sha256 "08309a3bd64cccbba3e022e9611cb069dfab32f72a75fa53da80d69ff0f8b697"

  url "https://cdn.neisterse.com/crispyshot/releases/#{version}/CrispyShot_#{version}.dmg",
      verified: "cdn.neisterse.com/crispyshot/"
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
