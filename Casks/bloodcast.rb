cask "bloodcast" do
  version "0.1.3"
  sha256 "4075cf606b930db74cc4dfcf7bf5c9d304516edaf4039d5369675324c5de506d"

  url "https://github.com/ChloeVPin/Bloodcast/releases/download/v#{version}/Bloodcast-#{version}.zip"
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
