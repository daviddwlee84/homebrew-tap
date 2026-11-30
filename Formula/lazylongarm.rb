class Lazylongarm < Formula
  desc "Set up and operate a Longarm hub and workers over SSH"
  homepage "https://github.com/daviddwlee84/lazylongarm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.7.2/lazylongarm_0.7.2_darwin_arm64.tar.gz"
      sha256 "1b72a79bd114cc43ab972827818c79a4a4d676a49181f685822886aba2d8df91"
    end
    on_intel do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.7.2/lazylongarm_0.7.2_darwin_amd64.tar.gz"
      sha256 "07cab902acd8f884f25d9548a389610badd09785fbfa9846f1abaf8246c97a79"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.7.2/lazylongarm_0.7.2_linux_arm64.tar.gz"
      sha256 "8cd402e10f934c21d33332bce90b885a18a781b7791320367a120b960d86fdac"
    end
    on_intel do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.7.2/lazylongarm_0.7.2_linux_amd64.tar.gz"
      sha256 "f9d13bf2c620d89f4288f2ea8216c6b1dbddc8331376069d7693d5f16f4331f4"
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
