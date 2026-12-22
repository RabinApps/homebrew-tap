# Rendered by packaging/homebrew/render.sh from RabinApps/kinhin; edit the template there, not the tap.
cask "kinhin" do
  version "0.0.1-beta-10"
  sha256 "8a0ef18221fe2cc5df84d0cfd2387e28b8c60d28d5ebde449a3789ff359147f6"

  url "https://github.com/RabinApps/kinhin/releases/download/v#{version}/kinhin-#{version}-arm64.dmg",
      verified: "github.com/RabinApps/kinhin/"
  name "kinhin"
  desc "Self-hosted CI runners in disposable VMs and containers"
  homepage "https://kinhin.dev/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "kinhin.app"
  binary "#{appdir}/kinhin.app/Contents/Resources/bin/kinhin"

  # No `uninstall` stanza: brew also runs it on every upgrade. A `quit:` there would quit an app that runs the fleet
  # itself, deleting its VMs and running jobs.
  zap launchctl: "com.kinhin.daemon",
      quit:      "com.RabinApps.kinhin",
      trash:     [
        "~/Library/Application Support/Kinhin",
        "~/Library/Caches/com.RabinApps.kinhin",
        "~/Library/HTTPStorages/com.RabinApps.kinhin",
        "~/Library/LaunchAgents/com.kinhin.daemon.plist",
        "~/Library/Preferences/com.RabinApps.kinhin.plist",
      ]
end
