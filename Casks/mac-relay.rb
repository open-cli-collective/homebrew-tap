cask "mac-relay" do
  version "0.1.0"
  sha256 "265925006a9d53bdb9cec607848428677be46d03aab57b80f53bd9481979f9ec"

  url "https://github.com/open-cli-collective/mac-relay/releases/download/v#{version}/Mac-Relay-#{version}-macos-arm64.zip"
  name "Mac Relay"
  desc "Menu bar app for disposable macOS GitHub Actions runners"
  homepage "https://github.com/open-cli-collective/mac-relay"

  depends_on arch: :arm64
  depends_on macos: :ventura
  depends_on formula: "gh"

  app "Mac Relay.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Mac Relay.app"]
  end

  caveats <<~EOS
    Mac Relay is self-signed and not Apple-notarized. The cask removes quarantine after checksum verification.
    Configure Tart, the mac-relay-base VM and GitHub CLI authentication before enabling the runner.
    See https://github.com/open-cli-collective/mac-relay#run-on-a-mac
  EOS
end
