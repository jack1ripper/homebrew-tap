cask "codex-usage" do
  version "0.1.4"
  sha256 :no_check

  url "https://github.com/jack1ripper/Codex-Usage/releases/download/v#{version}/Codex-Usage.app.zip"
  name "Codex-Usage"
  desc "Minimalist menu bar utility for OpenAI Codex usage"
  homepage "https://github.com/jack1ripper/Codex-Usage"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :sonoma

  app "Codex-Usage.app"

  zap trash: [
    "~/Library/Application Support/com.codexusage.Codex-Usage",
    "~/Library/Caches/com.codexusage.Codex-Usage",
    "~/Library/Preferences/com.codexusage.Codex-Usage.plist",
  ]
end
