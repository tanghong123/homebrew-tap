class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.743.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.743.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "402745405f1b6e4e57c551741eb1210195db1c92236a7b6936e7c5276390f796"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.743.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "04ec9e233afdcc3a6eb309af680dfe5835b554b6402e8d0b9c8096f224d90f43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.743.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e98af8baca26fb981ba265afd25cfafaed8e22ba970756d67d147cf7d6decb82"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.743.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c325d8a55ec7cfa2e248ef1339d3ffcd5b3b9c658d16040e0e6fb1a7c49f4fd8"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
