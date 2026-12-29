cask "gitsnail" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.5"
  sha256 arm:   "404b589480f43d8ce623c93c6508745f1780536bbc10e6b4560d24432e52cc11",
         intel: "df51a8978e85245c9d54372d42e7f3d3002a79d61b324438527afdd03f6c098e"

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
