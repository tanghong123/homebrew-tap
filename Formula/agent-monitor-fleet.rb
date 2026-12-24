class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.704.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.704.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "153f1ca9a5df9d690d8c7d55fefdf62a176c2d7681514d9bf01b4a046f61aaf0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.704.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "0ae200fc9430bd1e58d45d1bd9385c9e30d383206c25dafcf6571f046430167b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.704.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "05bb16b371de23fb08f7b56fd57e8da4667ddcfcbc1da025f0703629c09aa26e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.704.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "690c53f8d0c91d9b6a07a1dd98b58fd390891360b94283e1d48510804c9617f4"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
