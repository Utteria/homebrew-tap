cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.6.3"
  sha256 arm:   "bd8271179f46282b1ca1932049d6102ce793ac56c7c938d65063a1575016e830",
         intel: "0bc4f3585f42c2574615ce5bf3e79656c06546f6579bee240634cae6aea34416"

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
