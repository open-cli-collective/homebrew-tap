cask "retune" do
  version "0.4.166"
  sha256 "2f814cf7f80785f9a2d8e4377f008c8ce360cbedabdf9bed7bf7e49620ef92c6"

  url "https://github.com/open-cli-collective/Retune/releases/download/v#{version}/Retune-#{version}-aarch64.zip"
  name "Retune"
  desc "Album-first music library for local audio and Spotify"
  homepage "https://github.com/open-cli-collective/Retune"

  depends_on macos: :sequoia

  app "Retune.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Retune.app"]
  end

  caveats <<~EOS
    Retune uses the Open CLI Collective's self-signed certificate and is not Apple-notarized.
    Homebrew removes quarantine from Retune after verifying the cask checksum on install and upgrade.
  EOS
end
