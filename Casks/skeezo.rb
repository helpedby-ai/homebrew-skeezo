cask "skeezo" do
  version "0.1.10"
  sha256 "9d1601af07dfb0f512bf7aa9c9e4063b218e8ff854bc95a79358144179d74e83"

  url "https://dl.skeezo.dev/releases/#{version}/Skeezo.dmg",
      verified: "dl.skeezo.dev/"
  name "Skeezo"
  desc "Agent-native IDE that drives your installed Claude Code CLI"
  homepage "https://skeezo.dev/"

  livecheck do
    url "https://api.skeezo.dev/v1/updates/latest?target=darwin&arch=aarch64&current=0.0.0&channel=stable"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  # Bare symbol is cask's minimum-version form (tauri.conf.json pins 11.0).
  depends_on macos: :big_sur
  depends_on arch: :arm64

  app "Skeezo.app"

  # Settings → About can install a /usr/local/bin/skeezo shim with an admin
  # prompt; it's left alone here since removing it needs the same privileges.
  zap trash: [
    "~/Library/Application Support/dev.skeezo",
    "~/Library/Caches/dev.skeezo",
    "~/Library/Saved Application State/dev.skeezo.savedState",
    "~/Library/WebKit/dev.skeezo",
  ]
end
