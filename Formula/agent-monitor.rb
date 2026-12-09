class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.633.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.633.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "20bc863fa83484617a10b16e0383bb50ba3fcbc95c7a4b6c26c65687320c55bc"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.633.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "bdd75796deb84cc70ee273e841706aa8b13650b8a6ade62933d7849c14971e86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.633.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7d713784a0ada6d7b513bee478ad2a2e87fd8df48774bfc2c5efc415e953ad04"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.633.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "69217008a23e130dd94bcb144db2c376a3864fa72165f0fabddd4755d14d2f0c"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
