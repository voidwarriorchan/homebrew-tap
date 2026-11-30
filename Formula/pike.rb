# Generated for each release; edits here are overwritten by the next.
class Pike < Formula
  desc "Pi coding agent with a set of extensions built in, as one executable"
  homepage "https://github.com/voidwarriorchan/pike"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.1.4/pike-darwin-arm64.tar.gz"
      sha256 "b35d38d0e401c662ad06cd0fff02eda6d42fc773b69ec473d6436bd4fd577034"
    end
    on_intel do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.1.4/pike-darwin-x64.tar.gz"
      sha256 "1f7502ea8fbde5811f4b4b9c2fd1172ea6bf00894c7976cee31601147a0974c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.1.4/pike-linux-arm64.tar.gz"
      sha256 "d52e7a33c789146d84b017e081a157c84a41ecbd70d8990de95db73aa95749f9"
    end
    on_intel do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.1.4/pike-linux-x64.tar.gz"
      sha256 "d58123507c860f10ade0c37fa4897d3ff0ce16a905289280486ccd79eb9a9751"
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
