cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.4"
  sha256 arm:   "dc532ec8e91bf6797cd1a05986162e3037192761aa1aef7581cb1f010df4d445",
         intel: "c02d975953a7dac20ae3f45b8b97cd81f7f5f65821a8a464cd3e4b87ef25a37d"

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
