class SaurusServer < Formula
  desc "Persistent terminal server and command-line client for Saurus"
  homepage "https://github.com/swairshah/Saurus"
  version "0.5.0"

  on_macos do
    url "https://github.com/swairshah/Saurus/releases/download/v#{version}/SaurusServer-#{version}-macos.zip",
        using: :nounzip
    sha256 "1a3e3ea93ea086d2d83763bff1421c6a163d4bd23706367df778133a714d25a1"

    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/swairshah/Saurus/releases/download/v#{version}/SaurusServer-#{version}-linux-arm64.tar.gz"
      sha256 "548a6ded99c745d35daf7ee3890880bf515ed8d6b82cf93e264c38949f56900a"
    end
    on_intel do
      url "https://github.com/swairshah/Saurus/releases/download/v#{version}/SaurusServer-#{version}-linux-amd64.tar.gz"
      sha256 "6b07324b57a6cf23fffc000a0e6d34578e77a5bd8432a67923b4572de8f3e6ca"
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
