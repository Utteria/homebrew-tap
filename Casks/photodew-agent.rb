cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.3"
  sha256 arm:   "ebc4ade1aec8d75983b729484d4f5c57bbe1a8c29399b9235139f844dcfe0cb9",
         intel: "f718cfc96f1dbb9266206bee3c5475d5dc543ca5f77028672d3f4be7c0e033a7"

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
