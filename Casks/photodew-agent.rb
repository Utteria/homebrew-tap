cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.7.1"
  sha256 arm:   "17ddfa089913b16529f8a50e7b2a0e473e445874885a29d4df3cb57827c3c43d",
         intel: "cc13f7e0f0ae441298cf6c5883baf4a89a37fa416bad796722351f48a2ce481a"

  url "https://downloads.photodew.com/agent/releases/v#{version}/PhotoDew-Agent-macos-#{arch}.dmg"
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
