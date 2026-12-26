cask "bloodcast" do
  version "0.1.1"
  sha256 "55eb3e9451007b7f8a6240ef0e565f091cc7032df1a76808fa4e1fc79fdc9326"

  url "https://github.com/ChloeVPin/Bloodcast/releases/download/v#{version}/Bloodcast-#{version}.zip"
  name "Bloodcast"
  desc "Launcher with a calculator, clipboard history and snippets"
  homepage "https://github.com/ChloeVPin/Bloodcast"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Bloodcast.app"

  uninstall quit: "io.github.chloevpin.bloodcast"

  zap trash: [
    "~/.bloodcast",
    "~/Library/Preferences/io.github.chloevpin.bloodcast.plist",
  ]

  caveats <<~EOS
    Bloodcast is not notarized by Apple, so macOS blocks each new version
    until you allow it. Try to open it once, then choose Open Anyway in
    System Settings, Privacy & Security.
  EOS
end
