cask "bloodcast" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.1.4"
  sha256 arm:   "52ddbebc5030001cd16d3ef140d08615d577efb3d2fb02323d1d87ea9cebb82b",
         intel: "6533126a06c28a87b174e58456dfcb6a9095a5c5210c61f3a0a196b017112771"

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
