cask "gitsnail" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.4"
  sha256 arm:   "5ad5e94499132b67be036043c672baa3946b6073bfcf85ad5956fa6001633099",
         intel: "f1576f1d1e14e607178f1de61b00aa61e3ab818add1d8e61de991efb62ee6929"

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
