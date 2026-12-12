# Generated for each release; edits here are overwritten by the next.
class Pike < Formula
  desc "Pi coding agent with a set of extensions built in, as one executable"
  homepage "https://github.com/voidwarriorchan/pike"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.4.1/pike-darwin-arm64.tar.gz"
      sha256 "ba6a5ad9325eedfe8f84a76e7246ee7c4623007ea70cf49b50aa412c7346debb"
    end
    on_intel do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.4.1/pike-darwin-x64.tar.gz"
      sha256 "90b0c35af4abf2d6c2bee6ca683685234b730f9ce81fd8e598ee564cb6d42b51"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.4.1/pike-linux-arm64.tar.gz"
      sha256 "9366a8aadb280f3e2c11a2ce19107cd79b30cb543147117cc59a52b20dc9281c"
    end
    on_intel do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.4.1/pike-linux-x64.tar.gz"
      sha256 "17c273e2c953e42f31cd44552d1895844bf55d388f6f91ab02714082e2212871"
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
