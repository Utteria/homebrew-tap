cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.1"
  sha256 arm:   "7af51007806d3e069353528ade440aa5db53d9e9b54c550279364b26574b99b6",
         intel: "f1e4ec5ffa7e5b7e9fd0dbf5878b218c07e0e9ecab0dbb3a8270a41aa79d1c47"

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
