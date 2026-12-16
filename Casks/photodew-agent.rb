cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.6.0"
  sha256 arm:   "9025d9bf42f4217d1df4e7f97003fc6546df7ff5dd2763fecbf5ce6df63e48e4",
         intel: "cf5e7fc70c366a53f49bee72c915ba678ba3e6e4727133d1ca51de105325ec6b"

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
