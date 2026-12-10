cask "gitsnail" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.2"
  sha256 arm:   "a1d385c1c711a3f1c7fcc429683c842a8459e7568ddc2daad19632e2f1182133",
         intel: "b513b7ba236de074149f7907157c9e9cb17ab5fddd68415dddad6452df4f52be"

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
