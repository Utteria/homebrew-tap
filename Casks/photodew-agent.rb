cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.3"
  sha256 arm:   "c6049ff875db3f2bf9627835e929d39734b1f1547886cb738b49865a2f997134",
         intel: "2d3bcad621e64d5f112b75cdf5154eba609f1f5a1e2d69c326ac154c0cbef897"

  url "https://github.com/Utteria/photodew-agent/releases/download/v#{version}/PhotoDew-Agent-macos-#{arch}.dmg"
  name "PhotoDew Agent"
  desc "Open-source local companion app bridging system and custom fonts to photodew.com"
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
