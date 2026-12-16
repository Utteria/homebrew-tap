cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.7.2"
  sha256 arm:   "bce31004069156aedde4d14717a3d272cb47aaeb77008177666a22aa15567378",
         intel: "c27421386127e8c079251acbb53c7d11c196635fb79c7b7be796769ce9258003"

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
