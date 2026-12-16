cask "saurus" do
  version "0.2.0"
  sha256 "75adcb322b700ce5a65e39a82b71ae3ded49830ccf1e91c79f6d9335c503defe"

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
