class Claudit < Formula
  desc "Terminal UI that shows Claude Code's agents at work in a make-believe IDE"
  homepage "https://github.com/pixelbender/claudit"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pixelbender/claudit/releases/download/v0.7.0/claudit-0.7.0-darwin-arm64.tar.gz"
      sha256 "5b547da8302f377af148c3c5f599aa73e1566d093ab5763f0e36593c93873dc2"
    end
    on_intel do
      url "https://github.com/pixelbender/claudit/releases/download/v0.7.0/claudit-0.7.0-darwin-amd64.tar.gz"
      sha256 "73b2e68b88c78fb13185b89581deb0e57717a34bd063ed877fd2beda42e506da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pixelbender/claudit/releases/download/v0.7.0/claudit-0.7.0-linux-arm64.tar.gz"
      sha256 "11eae239d7d91f7b23d715fed02ac466b0c2e9a84bcd05b050b50d412990e925"
    end
    on_intel do
      url "https://github.com/pixelbender/claudit/releases/download/v0.7.0/claudit-0.7.0-linux-amd64.tar.gz"
      sha256 "8a8aa07fe4920aaf9bb9f75055f6cee23842abcb622468a62c8d6ac94b6a596a"
    end
  end

  def install
    bin.install "claudit"
  end

  def caveats
    <<~EOS
      claudit runs Claude Code, which must be on the PATH and logged in:
        brew install --cask claude-code
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claudit --version")
  end
end
