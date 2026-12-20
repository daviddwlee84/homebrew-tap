class Lazylongarm < Formula
  desc "Set up and operate a Longarm hub and workers over SSH"
  homepage "https://github.com/daviddwlee84/lazylongarm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.13.0/lazylongarm_0.13.0_darwin_arm64.tar.gz"
      sha256 "a8932071da36ed4779166830c92e1bf4c54dedf5d455a709d5651bbd27be394d"
    end
    on_intel do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.13.0/lazylongarm_0.13.0_darwin_amd64.tar.gz"
      sha256 "e401c0b18ecb93c025ccffb3d02ba8ea60c87e3d769603016b2449564a436c0e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.13.0/lazylongarm_0.13.0_linux_arm64.tar.gz"
      sha256 "e7d55d6a0cc62e6ba67c45514e089f0515ef019d40919f91d56086cb785c84a8"
    end
    on_intel do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.13.0/lazylongarm_0.13.0_linux_amd64.tar.gz"
      sha256 "7afe37be31b38c0fdf67e0e7fd5dd51eb58bf9039a6d74ce844dcd7260e3acd2"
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
