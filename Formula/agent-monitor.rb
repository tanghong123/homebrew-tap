class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.623.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.623.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "a9612d896d5a8271d91289d3fcebcd081f6ea2cb72b24fd194f2053fda254aa6"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.623.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "dd0004795b65da3ce37640e114754801def98622a09d353cbfd112bed92abb02"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.623.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dcda9b1129c712ddaae6f25a73e3977c5d20c222ac492d8b30d93a93be5818c8"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.623.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "912552eed8411bbf96a13d08656c8a741cd5198b773b9ed76560fac4e66584cc"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
