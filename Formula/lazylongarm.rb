class Lazylongarm < Formula
  desc "Set up and operate a Longarm hub and workers over SSH"
  homepage "https://github.com/daviddwlee84/lazylongarm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.12.0/lazylongarm_0.12.0_darwin_arm64.tar.gz"
      sha256 "f0adbacc17c2a6aa14fad4068c526d315682e08126a3ef2e9faba4fd3243cbf0"
    end
    on_intel do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.12.0/lazylongarm_0.12.0_darwin_amd64.tar.gz"
      sha256 "5129794f421d9d9b4dc975cf11d28f47eadc8bb11f1f27d292ea8d77e2c93a47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.12.0/lazylongarm_0.12.0_linux_arm64.tar.gz"
      sha256 "8d12ba805d3267dfb8e0207e878e31274b9824c67273dd354319f103c7453014"
    end
    on_intel do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.12.0/lazylongarm_0.12.0_linux_amd64.tar.gz"
      sha256 "c7979f4198217b5f0882da5b792b2e36fbb28e540bd5ce8a51b0253add1cd9fd"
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
