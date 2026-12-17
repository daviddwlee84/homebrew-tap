class Lazylongarm < Formula
  desc "Set up and operate a Longarm hub and workers over SSH"
  homepage "https://github.com/daviddwlee84/lazylongarm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.11.1/lazylongarm_0.11.1_darwin_arm64.tar.gz"
      sha256 "11013ab9f5f843c9786f75267e6f5cadc633dca5ae351b67679652581a969ada"
    end
    on_intel do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.11.1/lazylongarm_0.11.1_darwin_amd64.tar.gz"
      sha256 "298835d1533ae0f31374417883eaf6f78b6c3c1c449a1b5a42739c7ebcd9367e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.11.1/lazylongarm_0.11.1_linux_arm64.tar.gz"
      sha256 "2c4dd58124f197351a356467e2b689621f1ea50e9be9c7ce392dd62b4e314d0d"
    end
    on_intel do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.11.1/lazylongarm_0.11.1_linux_amd64.tar.gz"
      sha256 "0d26d5fe368dd42fc0549863ed6fda66685cec663a3234deb625a1b77356a816"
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
