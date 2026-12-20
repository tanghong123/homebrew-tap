class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.689.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.689.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "20fb11f69b75218b3cee7e529c690fc30643aaa6c360c494c6b994f5b085fa49"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.689.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "1614f9b2d1e8dbef35a99aa671247a3bb5fc29ff8998ecc264cb7950ed003080"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.689.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a86a089f956059f03ef68de18e3d7ea26a0ca17e864d0282a133e8cc867bb4d5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.689.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c1b9d5aec44f50a2ea7c99973a5bbc4d1b8e894c0f764f18bf69b1b1cc184785"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
