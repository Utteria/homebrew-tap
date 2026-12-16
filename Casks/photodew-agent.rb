cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.6.1"
  sha256 arm:   "de9c6ac0518e23904a9a5b6b0b01380ca9ce70252b6829174609351578d9b235",
         intel: "2b7bd932e0d0f4c660b13611567862e1a8ad464eb2bb877242a7161c6141a5e0"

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
