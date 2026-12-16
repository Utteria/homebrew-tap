cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.2"
  sha256 arm:   "99e7644ba073c9df12cd4317186aa80394e2011c731f41ee5a7681ca783855c1",
         intel: "12937bc8033ddafc98e6a7f00a593c5d1645212a6f8ca5a73de567d521abb90d"

  url "https://github.com/Utteria/photodew-agent/releases/download/v#{version}/PhotoDew-Agent-macos-#{arch}.dmg"
  name "PhotoDew Agent"
  desc "Open-source local companion bridging fonts, ICC profiles, creative assets & direct-save workspaces to photodew.com"
  homepage "https://photodew.com/agent"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "PhotoDew Agent.app"

  zap trash: [
    "~/Library/Application Support/photodew-agent",
  ]
end
