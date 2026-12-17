class Lazylongarm < Formula
  desc "Set up and operate a Longarm hub and workers over SSH"
  homepage "https://github.com/daviddwlee84/lazylongarm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.11.0/lazylongarm_0.11.0_darwin_arm64.tar.gz"
      sha256 "14852e1aba4dc6f5b7fe42a710dcec1eb266aac60b9c0540ed546c45c16ac8bb"
    end
    on_intel do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.11.0/lazylongarm_0.11.0_darwin_amd64.tar.gz"
      sha256 "5f05abf5eedca90ae77e262a4f15e80164ed9305ad47b1229c748f253ad18dba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.11.0/lazylongarm_0.11.0_linux_arm64.tar.gz"
      sha256 "ab809027eaa82262de7986d5aeef5c2190630be05358c94825a77637a078fd15"
    end
    on_intel do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.11.0/lazylongarm_0.11.0_linux_amd64.tar.gz"
      sha256 "a41a1507e3c4d87d70c8744771ae4d963c1b3942adf8d610e4f75155cabd46ea"
    end
  end

  def install
    bin.install "lazylongarm"
    bash_completion.install "completions/lazylongarm.bash" => "lazylongarm"
    zsh_completion.install "completions/lazylongarm.zsh" => "_lazylongarm"
    fish_completion.install "completions/lazylongarm.fish" if File.exist?("completions/lazylongarm.fish")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lazylongarm --version")
    assert_match "Usage:", shell_output("#{bin}/lazylongarm --help")
  end
end
