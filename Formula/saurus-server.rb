class SaurusServer < Formula
  desc "Persistent terminal server and command-line client for Saurus"
  homepage "https://github.com/swairshah/Saurus"
  version "0.4.0"

  on_macos do
    url "https://github.com/swairshah/Saurus/releases/download/v#{version}/SaurusServer-#{version}-macos.zip",
        using: :nounzip
    sha256 "59ffe384070f1e18f61982ad96ec992feac7488bfc895749640857fe2cc61db7"

    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/swairshah/Saurus/releases/download/v#{version}/SaurusServer-#{version}-linux-arm64.tar.gz"
      sha256 "77561c846033c5a3eeaf86bbf94a7dff758fbcc9bd54ed6ec0113f179bec2c8f"
    end
    on_intel do
      url "https://github.com/swairshah/Saurus/releases/download/v#{version}/SaurusServer-#{version}-linux-amd64.tar.gz"
      sha256 "298a73b208034f6c8aacb3d95168ce0a37bf3d9fe0d9b348f5d28eef02c669c6"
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
