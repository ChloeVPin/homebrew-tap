cask "bloodcast" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.1.5"
  sha256 arm:   "8bacfce2dc411740986c466e0db3be9b5d15d1507df5e19c557d94465fbc2cc7",
         intel: "27b793d79e619b5c3708ecc765a5789c4b47e2883931d4df8167543c88fdacda"

  url "https://github.com/ChloeVPin/Bloodcast/releases/download/v#{version}/Bloodcast-#{version}-#{arch}.zip"
  name "Bloodcast"
  desc "Launcher with a calculator, clipboard history and snippets"
  homepage "https://github.com/ChloeVPin/Bloodcast"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Bloodcast.app"

  uninstall quit: "io.github.chloevpin.bloodcast"

  zap trash: [
    "~/.bloodcast",
    "~/Library/Caches/io.github.chloevpin.bloodcast",
    "~/Library/Preferences/io.github.chloevpin.bloodcast.plist",
  ]

  caveats <<~EOS
    Bloodcast is not notarized by Apple, so macOS blocks each new version
    until you allow it. Try to open it once, then choose Open Anyway in
    System Settings, Privacy & Security.
  EOS
end
