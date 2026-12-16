cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.4"
  sha256 arm:   "8be586d9625b9740d2c2e0e74d423d1b93ee313afc6ed13506a944e365e6aa73",
         intel: "69e82e7c61cdcb8c568552e9daf1a70efda045b697af541e34b4a1bb90c3a0cf"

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
