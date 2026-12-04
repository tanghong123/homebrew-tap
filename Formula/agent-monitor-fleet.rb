class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.608.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.608.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "eecca20a5522d61d027dfece5592b7150aa34e7b3d8075bbbb128c49506b6b7e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.608.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "d37e3dfc4a8aa37bb719b218bb7b7c02b7678be6e0cd1993ad09f5ba658b66a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.608.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "deebea303048ee1895a614a22a2945c39b0998bd7c13cbb72abe37a44bda1e15"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.608.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ca5d241a40ba13b3bb1ca6bc4eede99c413ff0c0886bab0eead375feae421df3"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
