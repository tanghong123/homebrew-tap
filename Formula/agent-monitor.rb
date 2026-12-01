class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.593.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.593.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "4dfdbdc97017bbcca03ab2ddc856c26451b2a783ac705eac6abbf1e7ff29034a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.593.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "b9a0524fb04d1b5f6afeab8fca0142e9e0891c60c3713fa8a7982df156543696"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.593.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a972786e2f6bc6f1fd74585bcdf2baf6fe73f8e509775397f5a1e9d7bf7d73cf"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.593.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d666f32cec37a65845eb05da6b7e5589fc98080e69d72ed589116c9b922f829c"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
