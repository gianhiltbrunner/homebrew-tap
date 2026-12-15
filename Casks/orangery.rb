cask "orangery" do
  version "0.3.0"
  sha256 "b5df5a79cee15354072ddd2cc85d02c62847ec421c6245c721f8e23f693520d7"

  url "https://github.com/gianhiltbrunner/orangery/releases/download/v#{version}/Orangery-#{version}-macos.zip"
  name "Orangery"
  desc "Snappy workbench for running coding agents next to a file tree and live preview"
  homepage "https://github.com/gianhiltbrunner/orangery"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Orangery.app"

  # Not notarized: drop the quarantine flag so Gatekeeper doesn't block the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Orangery.app"], must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/ch.hiltbrunner.orangery",
    "~/Library/Application Support/ch.hiltbrunner.pitwall",
    "~/Library/Caches/ch.hiltbrunner.orangery",
    "~/Library/Preferences/ch.hiltbrunner.orangery.plist",
    "~/Library/Saved Application State/ch.hiltbrunner.orangery.savedState",
    "~/Library/WebKit/ch.hiltbrunner.orangery",
  ]
end
