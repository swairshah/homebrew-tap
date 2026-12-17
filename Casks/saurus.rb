cask "saurus" do
  version "0.4.0"
  sha256 "2db2f3be92282b17dbb837bc8d002095061261d5e3d151b76edc5e18ed4f011c"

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
