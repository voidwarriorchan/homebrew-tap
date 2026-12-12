# Generated for each release; edits here are overwritten by the next.
class Pike < Formula
  desc "Pi coding agent with a set of extensions built in, as one executable"
  homepage "https://github.com/voidwarriorchan/pike"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.5.0/pike-darwin-arm64.tar.gz"
      sha256 "0b43baa91006098e96562e9416ef07754335743ed4e46ff362de7268743f7c35"
    end
    on_intel do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.5.0/pike-darwin-x64.tar.gz"
      sha256 "2a51be3c4cd8ed43c9e86dd313a2f774960d0bb0f2a444b001a50a67b8c9934f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.5.0/pike-linux-arm64.tar.gz"
      sha256 "014bdabbe80e80bf5b28ea9a1fc956e1a27d6bf8365bd37fd9b1a243939acd6e"
    end
    on_intel do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.5.0/pike-linux-x64.tar.gz"
      sha256 "9f2a8d69bd1b55a629fe0a677b2e0f58ced420d1d291dfa241b584486624aa3e"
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
