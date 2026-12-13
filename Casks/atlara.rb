cask "atlara" do
  version "26.12.1202"
  sha256 "c5455fa9ccb84e30dcab60c1087fc3c2f3fbc96a7e8a45fccb42505e193b5ca5"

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
  depends_on :macos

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
