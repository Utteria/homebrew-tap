cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.7.5"
  sha256 arm:   "d3f42bcf27f36b7691a67e939d2f129d311f19f2dfee07bf00ebcde3aaa8621a",
         intel: "b8c0abcb13e1b698a6b0a07350745ebfaff7c4cfe22dfdd6cea3914d81ca7062"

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
