cask "holdv" do
  version "1.1.2"
  sha256 "a5e9b765475470cdfd988ca9b064e3402713bad8f40d17cb76c3d5b3c802705b"

  url "https://github.com/bug-origin/HoldV/releases/download/v#{version}/HoldV-#{version}-arm64.dmg"
  name "HoldV"
  desc "Minimalist frosted-glass clipboard manager triggered by holding Cmd+V"
  homepage "https://github.com/bug-origin/HoldV"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "HoldV.app"

  uninstall quit: "com.holdv.app"

  zap trash: [
    "~/Library/Application Support/HoldV",
    "~/Library/Preferences/com.holdv.app.plist",
  ]
end
