cask "gitsnail" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.3"
  sha256 arm:   "ef02b133bbbe72215ba06b35cdd30f3b187ffe716b9ebdf64b17f44d23b10156",
         intel: "e22121a8f4245f666eb2ab7776c87c5fb6d393726d30b5d68691d057ea3ebecb"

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
