cask "bloodcast" do
  version "0.1.2"
  sha256 "52147924b1b74b25df7f82451df3757f569d2dd4d32a7c43cf5e8c5c271205c6"

  url "https://github.com/ChloeVPin/Bloodcast/releases/download/v#{version}/Bloodcast-#{version}.zip"
  name "Bloodcast"
  desc "Launcher with a calculator, clipboard history and snippets"
  homepage "https://github.com/ChloeVPin/Bloodcast"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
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
