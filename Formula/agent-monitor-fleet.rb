class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.635.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.635.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "da75fb9d541b868fe2b56744477f36959e11f4c892921af36b3d1e3075be0e5c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.635.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "aa0c130d293f5f4cb2af9517285d1c957770025090c3082ee41ef2a7787ffe09"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.635.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "14cec906992fc35313aeab56d3232fdd35d018c92eb0c04eccedb0c7e7dd8f24"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.635.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "67dbf11fcb8eabcc0885705a1917500da3e3eb7952a0c78d446360f3668dc6b1"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
