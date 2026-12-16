class SaurusServer < Formula
  desc "Persistent terminal server and command-line client for Saurus"
  homepage "https://github.com/swairshah/Saurus"
  version "0.1.0"

  on_macos do
    url "https://github.com/swairshah/Saurus/releases/download/v#{version}/SaurusServer-#{version}-macos.zip",
        using: :nounzip
    sha256 "842421c1aad9a88ba259a319a985feb98638f715d8ce42b9cbb865851be30f4d"

    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/swairshah/Saurus/releases/download/v#{version}/SaurusServer-#{version}-linux-arm64.tar.gz"
      sha256 "f1482bf4a0f924eb22de1492da17f5aedb1e635c8dd7f175ee00205496ef8f5f"
    end
    on_intel do
      url "https://github.com/swairshah/Saurus/releases/download/v#{version}/SaurusServer-#{version}-linux-amd64.tar.gz"
      sha256 "825eaeecce5261b3e9b22f5ef01478fa5feb6b2841ce4893a5c4c562e0ce205d"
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
