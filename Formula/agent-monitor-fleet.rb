class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.582.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.582.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "6e01d1df534e8a185824f5f08778869c500ef8c95eca171371930bc41cee2689"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.582.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "fcfd3d225d4915e588adbf9d08980206f1a9174558c9259321d0ff43cbbcdf42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.582.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d2217453782b987c4efc351dce1ec020d39155b5596caad7e24d2fb18f66348c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.582.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "df3b88e554380168eda1f8eaef9ae7606dd2b8c561e76bcc7449e55038c749d2"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
