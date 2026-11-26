# Homebrew formula for Rhei (`brew install Sophanos/tap/rhei`).
# Installs prebuilt native `rhei` and `rheid` binaries from https://rhei.team/releases/.
class Rhei < Formula
  desc "Local-first context and Dream engine for coding agents"
  homepage "https://rhei.team"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://rhei.team/releases/v0.1.0/rhei-aarch64-apple-darwin.tar.gz"
      sha256 "924ce47059f0b1d8d711eaa2ecb288eaedc778a7ca47e46b4dcfc590054dc686"
    end
    on_intel do
      url "https://rhei.team/releases/v0.1.0/rhei-x86_64-apple-darwin.tar.gz"
      sha256 "59b2b849316c2bf7538067bb30023696b4f1e9ec3399a09277ee27237adf83b0"
    end
  end

  def install
    bin.install "rhei", "rheid"
  end

  def caveats
    <<~EOS
      Wire Rhei MCP + passive hooks for your coding agents:
        rhei setup

      Start the local background daemon:
        brew services start rhei
    EOS
  end

  service do
    run [opt_bin/"rheid"]
    keep_alive true
    process_type :background
    log_path var/"log/rheid.log"
    error_log_path var/"log/rheid.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rhei --version")
    assert_path_exists bin/"rheid"
  end
end
