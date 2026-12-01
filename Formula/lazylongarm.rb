class Lazylongarm < Formula
  desc "Set up and operate a Longarm hub and workers over SSH"
  homepage "https://github.com/daviddwlee84/lazylongarm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.8.1/lazylongarm_0.8.1_darwin_arm64.tar.gz"
      sha256 "aa593de356c68fd5b9acdfc4eb4988d461d39cc917d2636a639dba8a9108c89d"
    end
    on_intel do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.8.1/lazylongarm_0.8.1_darwin_amd64.tar.gz"
      sha256 "5084bdebd59bd3ed1b5ab7d084b8631b62750d652ef44eb03f399830d54f88ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.8.1/lazylongarm_0.8.1_linux_arm64.tar.gz"
      sha256 "0033431b4a3586f23af97e9d606eea2348d1d46b896cefa33177987340a88853"
    end
    on_intel do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.8.1/lazylongarm_0.8.1_linux_amd64.tar.gz"
      sha256 "1fb3632a18d0b1648f33495b28b4c5058df5fe54becb1990b81ef39790ed4f48"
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
