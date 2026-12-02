class Lazylongarm < Formula
  desc "Set up and operate a Longarm hub and workers over SSH"
  homepage "https://github.com/daviddwlee84/lazylongarm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.8.2/lazylongarm_0.8.2_darwin_arm64.tar.gz"
      sha256 "545f22ea958bc32b033de6aa0ab02fa518c4b7590618e379202b9040e9f2da86"
    end
    on_intel do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.8.2/lazylongarm_0.8.2_darwin_amd64.tar.gz"
      sha256 "94f3e01a1a59ad4a1c26ec7c233a92eed2936fa67f1185eb25e34787185f5e61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.8.2/lazylongarm_0.8.2_linux_arm64.tar.gz"
      sha256 "250972b86eaa5c17f15376aeb679c0dce3e9c079b3d2a8ce2048aad03c2d48c9"
    end
    on_intel do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.8.2/lazylongarm_0.8.2_linux_amd64.tar.gz"
      sha256 "c3a9905a962fc2bcd3bcd946ccc4c7cc8d267d0c93fa4553bc523eb9efd08db8"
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
