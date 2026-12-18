cask "saurus" do
  version "0.5.0"
  sha256 "0b066aa2e497979a6158c9bb659726d671a3dfcf31e2436564f92d3dedbb05ea"

  url "https://github.com/swairshah/Saurus/releases/download/v#{version}/Saurus-#{version}-macos.zip"
  name "Saurus"
  desc "Terminal with persistent sessions, split panes and Lua shortcuts"
  homepage "https://github.com/swairshah/Saurus"

  depends_on macos: :sequoia

  app "Saurus.app"

  caveats <<~EOS
    Saurus includes a local server. For the saurus CLI and a standalone
    Homebrew service, run brew install swairshah/tap/saurus-server.
  EOS
end
