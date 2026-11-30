cask "gitsnail" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "f9a8a036dffd491410d1ec25f13990bd8432ad1fd79281fe0b3371cb944626e9",
         intel: "441962b17d9d14171e0a1e58d442d03d4e1bbc89d96cedb3680cbf373cda0cc9"

  url "https://cdn.neisterse.com/gitsnail/releases/GitSnail%20v2_#{version}_#{arch}.dmg",
      verified: "cdn.neisterse.com/gitsnail/"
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
  depends_on macos: :big_sur

  app "GitSnail v2.app"

  zap trash: [
    "~/Library/Application Support/com.gitsnail.v2",
    "~/Library/Caches/com.gitsnail.v2",
    "~/Library/Preferences/com.gitsnail.v2.plist",
    "~/Library/WebKit/com.gitsnail.v2",
  ]
end
