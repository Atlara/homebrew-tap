cask "atlara" do
  version "26.11.3002"
  sha256 "166035c1345b9e5866448dfcc4c7b382e61bf9c8f3cac34d57b12080e717982d"

  url "https://cloud.atlara.ai/downloads/Atlara_#{version}_aarch64.pkg"
  name "Atlara"
  desc "Local-first AI assistant that runs open models on your own computer"
  homepage "https://atlara.ai/"

  livecheck do
    url "https://cloud.atlara.ai/downloads/latest-darwin-aarch64.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :big_sur

  pkg "Atlara_#{version}_aarch64.pkg"

  uninstall launchctl: "ai.atlara.installer",
            quit:      "ai.atlara.installer",
            pkgutil:   "ai.atlara.installer",
            delete:    "/usr/local/bin/atlara"

  zap trash: [
    "~/Library/Application Support/ai.atlara.installer",
    "~/Library/Application Support/Atlara",
    "~/Library/Caches/ai.atlara.installer",
    "~/Library/Logs/Atlara.launchagent*.log",
    "~/Library/Preferences/ai.atlara.installer.plist",
    "~/Library/Saved Application State/ai.atlara.installer.savedState",
    "~/Library/WebKit/ai.atlara.installer",
  ]
end
