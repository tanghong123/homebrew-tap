class Steward < Formula
  desc "Check a dev box against a plan's step headers"
  homepage "https://github.com/tanghong123/homebrew-tap"
  version "0.6.0"

  # Binary-only distribution: the source repository is private; prebuilt binaries ship as release assets on this
  # tap itself.
  on_macos do
    on_arm do
      url "https://github.com/tanghong123/homebrew-tap/releases/download/steward-0.6.0/steward-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "c4902b0e73758911068dda52571879117225ef84bcb79eccb3dbc938f9499866"
    end
    on_intel do
      url "https://github.com/tanghong123/homebrew-tap/releases/download/steward-0.6.0/steward-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "90bbca3d09dd92f70a1be3d451d68bb2fad70237c0ef620162fbff80d8078398"
    end
  end

  def install
    bin.install "steward"
  end

  test do
    assert_match "steward #{version}", shell_output("#{bin}/steward --version")
  end
end
