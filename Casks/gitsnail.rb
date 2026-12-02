cask "gitsnail" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.1"
  sha256 arm:   "f4f8f9d3eb3e095b9040711599e805a0dc6dfc2683eecc3e25ff9857aaf9d35d",
         intel: "8797aa748dd16e05fb822c534409d8d1a735f5fc8d81bc5ce05d7134cc20aec7"

  url "https://cdn.neisterse.com/gitsnail/releases/GitSnail%20v2_#{version}_#{arch}.dmg"
  name "GitSnail"
  desc "Git client with Jira, Tempo and pull requests built in"
  homepage "https://gitsnail.com/"

  livecheck do
    url "https://cdn.neisterse.com/gitsnail/releases/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on :macos

  app "GitSnail v2.app"

  zap trash: [
    "~/Library/Application Support/com.gitsnail.v2",
    "~/Library/Caches/com.gitsnail.v2",
    "~/Library/Preferences/com.gitsnail.v2.plist",
    "~/Library/WebKit/com.gitsnail.v2",
  ]
end
