cask "saurus" do
  version "0.1.0"
  sha256 "c7f7347fc69aafa487c72b1773b4403f6df90278eb3f3d3986a9c7ee669e6abd"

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
