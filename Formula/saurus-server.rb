class SaurusServer < Formula
  desc "Persistent terminal server and command-line client for Saurus"
  homepage "https://github.com/swairshah/Saurus"
  version "0.3.0"

  on_macos do
    url "https://github.com/swairshah/Saurus/releases/download/v#{version}/SaurusServer-#{version}-macos.zip",
        using: :nounzip
    sha256 "7b8b0076d02e8177dba951403443e827772f32eafdb31cec6b321f152fd9169b"

    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/swairshah/Saurus/releases/download/v#{version}/SaurusServer-#{version}-linux-arm64.tar.gz"
      sha256 "b27c9db0c80755aa4572591fc5e60026f66076a59621a3244afb049260f3e96c"
    end
    on_intel do
      url "https://github.com/swairshah/Saurus/releases/download/v#{version}/SaurusServer-#{version}-linux-amd64.tar.gz"
      sha256 "c6e41f8948c7761e884ae5519b4ebae80e7498dfa5027315faf66049082b9ff9"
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
