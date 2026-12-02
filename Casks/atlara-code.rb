cask "atlara-code" do
  version "0.1.3"
  sha256 "0fd4dd981b885d85b9befe63eb2e52d1375875ef1e74baee3e3553d493b68513"

  url "https://github.com/Atlara/atlara-code/releases/download/v#{version}/atlara-code-desktop-mac-arm64.dmg",
      verified: "github.com/Atlara/atlara-code/"
  name "Atlara Code"
  desc "Open-source AI coding agent that plans each change and runs local models"
  homepage "https://atlara.ai/tools/atlara-code"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "Atlara Code.app"
  binary "#{appdir}/Atlara Code.app/Contents/Resources/opencode-cli", target: "atlara-code"

  zap trash: [
    "~/Library/Caches/ai.atlara.code",
    "~/Library/Preferences/ai.atlara.code.plist",
    "~/Library/Saved Application State/ai.atlara.code.savedState",
  ]
end
