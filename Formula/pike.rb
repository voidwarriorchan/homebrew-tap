# Generated for each release; edits here are overwritten by the next.
class Pike < Formula
  desc "Pi coding agent with a set of extensions built in, as one executable"
  homepage "https://github.com/voidwarriorchan/pike"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.6.0/pike-darwin-arm64.tar.gz"
      sha256 "cb6236b916815257e9f4748b3056a499a84889cb3c6a68118bbd59453089cd0f"
    end
    on_intel do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.6.0/pike-darwin-x64.tar.gz"
      sha256 "0c7bada46ae48f2c099fb568d4ef0f4f630032c66571f7feae6cd905a61dedf4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.6.0/pike-linux-arm64.tar.gz"
      sha256 "f9c041925925ea9b7dcedcbd6bf8065ac43d246c746700e774a2679aacac0464"
    end
    on_intel do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.6.0/pike-linux-x64.tar.gz"
      sha256 "1b619f30f1cdad76ac376288265786224580ffea86e60edfb480a276001bf410"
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
