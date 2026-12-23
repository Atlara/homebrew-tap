cask "atlara-code" do
  version "0.1.17"
  sha256 "b91e9f83cb5eb3b908ca26c991489395cf122ab8d8bf31b27cc9fde6087ff7af"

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
  depends_on macos: :ventura

  app "Atlara Code.app"
  binary "#{appdir}/Atlara Code.app/Contents/Resources/opencode-cli", target: "atlara-code"

  zap trash: [
    "~/Library/Caches/ai.atlara.code",
    "~/Library/Preferences/ai.atlara.code.plist",
    "~/Library/Saved Application State/ai.atlara.code.savedState",
  ]
end
