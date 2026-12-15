cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.7"
  sha256 arm:   "dea318e9d8837d5f268981cdcc57b924f8114b56eb34c30886cc73e945470e7",
         intel: "3559bf0273f382659d7d02e8cf0e0276488bdaaeb1fa4bc4038ad450b44d220b"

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
