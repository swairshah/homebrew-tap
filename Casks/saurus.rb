cask "saurus" do
  version "0.3.0"
  sha256 "aeca49eec6d3d2052182d5120601ad8914e66ee383e6a4f8f1cfbc118c35959c"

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
