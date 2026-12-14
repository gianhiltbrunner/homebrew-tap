cask "pitwall" do
  version "0.1.0"
  sha256 "b89cad52197a5b7feece25a91f320f07d4e6a3d7f8d1b06a48f74351f0e31f28"

  url "https://github.com/gianhiltbrunner/pitwall/releases/download/v#{version}/Pitwall-#{version}-macos.zip"
  name "Pitwall"
  desc "Snappy workbench for running coding agents next to a file tree and live preview"
  homepage "https://github.com/gianhiltbrunner/pitwall"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :catalina

  app "Pitwall.app"

  # Not notarized: drop the quarantine flag so Gatekeeper doesn't block the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Pitwall.app"], must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/ch.hiltbrunner.pitwall",
    "~/Library/Caches/ch.hiltbrunner.pitwall",
    "~/Library/WebKit/ch.hiltbrunner.pitwall",
    "~/Library/Preferences/ch.hiltbrunner.pitwall.plist",
    "~/Library/Saved Application State/ch.hiltbrunner.pitwall.savedState",
  ]
end
