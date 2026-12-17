cask "diffscope" do
  version "0.6.6"
  sha256 "202e33b793b27a60a7707c74aeb5bfae3c4597e1a4af8a0a0d567faf63ed593e"

  url "https://github.com/hdby99/diffscope/releases/download/v#{version}/Diffscope-#{version}-macOS-universal.zip"
  name "Diffscope"
  desc "Read-only code and diff viewer"
  homepage "https://github.com/hdby99/diffscope"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Diffscope.app"

  # Diffscope isn't notarized yet, so remove the quarantine flag that would
  # make macOS block the first launch.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Diffscope.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Diffscope",
    "~/.config/diffscope",
  ]
end
