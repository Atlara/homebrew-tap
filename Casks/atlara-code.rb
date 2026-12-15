cask "atlara-code" do
  version "0.1.13"
  sha256 "3d9a1d014b0d0d80c242796e378786fa263a75a81c06631111f4082ec81c9961"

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
