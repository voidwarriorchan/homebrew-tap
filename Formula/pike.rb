# Generated for each release; edits here are overwritten by the next.
class Pike < Formula
  desc "Pi coding agent with a set of extensions built in, as one executable"
  homepage "https://github.com/voidwarriorchan/pike"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.2.1/pike-darwin-arm64.tar.gz"
      sha256 "171f0a2d55276b54256aa35a84907a2d4f994da4919f9bcf27ed9bf813f5b0ef"
    end
    on_intel do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.2.1/pike-darwin-x64.tar.gz"
      sha256 "68460ec62e0af78731a639ab39b9175b32b5f4ce603aeafb1c3922dfe2183b0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.2.1/pike-linux-arm64.tar.gz"
      sha256 "4dba768b0c6848518690a32ea649495220218bf4f759a3a3bb694b1ca7658eb5"
    end
    on_intel do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.2.1/pike-linux-x64.tar.gz"
      sha256 "cc1adf772ee1c4f941a7d63fd495d4d26898d4ba6a25d3b514d1e899ea8f2b8a"
    end
  end

  def install
    (libexec/"pike").install Dir["*"]
    (libexec/"pike/update-command").write "brew upgrade #{full_name}\n"
    bin.install_symlink libexec/"pike/pike"
  end

  test do
    assert_match "pike #{version}", shell_output("#{bin}/pike --version")
  end
end
