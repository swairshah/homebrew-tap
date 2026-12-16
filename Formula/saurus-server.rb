class SaurusServer < Formula
  desc "Persistent terminal server and command-line client for Saurus"
  homepage "https://github.com/swairshah/Saurus"
  version "0.2.0"

  on_macos do
    url "https://github.com/swairshah/Saurus/releases/download/v#{version}/SaurusServer-#{version}-macos.zip",
        using: :nounzip
    sha256 "3158d21c8bb885abe2e93c45f52815c46a3eda7c15ac44cbb665843454392343"

    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/swairshah/Saurus/releases/download/v#{version}/SaurusServer-#{version}-linux-arm64.tar.gz"
      sha256 "294e18d44b35e7b962deac0c9033a53dea5efb9a85f77418124a296743504856"
    end
    on_intel do
      url "https://github.com/swairshah/Saurus/releases/download/v#{version}/SaurusServer-#{version}-linux-amd64.tar.gz"
      sha256 "a14f43e4e91432bc8772657cd51fd4e3338cc49132b0d210465a1de6a5832564"
    end
  end

  def install
    if OS.mac?
      # Unzip leaves extra AppleDouble files that invalidate the app signature.
      system "/usr/bin/ditto", "-x", "-k", cached_download, buildpath
      libexec.install "SaurusServer-#{version}/SaurusServer.app"
      helpers = libexec/"SaurusServer.app/Contents/MacOS"
    else
      libexec.install "Helpers", "Resources"
      helpers = libexec/"Helpers"
    end
    bin.install_symlink helpers/"saurus", helpers/"saurus-open"
  end

  def caveats
    <<~EOS
      The saurus CLI and Mac app share one local server by default.
      Start the service before opening the app or starting sessions.
      If a server is already running, wait until its sessions can end
      before switching to the service.
    EOS
  end

  service do
    run [opt_bin/"saurus", "server", "run"]
    keep_alive crashed: true
    environment_variables PATH: std_service_path_env
  end

  test do
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", libexec/"SaurusServer.app" if OS.mac?
    assert_equal version.to_s, JSON.parse(shell_output("#{bin}/saurus --autostart=false version --json"))["rex_version"]
    assert_predicate bin/"saurus-open", :executable?
  end
end
