class Lazylongarm < Formula
  desc "Set up and operate a Longarm hub and workers over SSH"
  homepage "https://github.com/daviddwlee84/lazylongarm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.8.0/lazylongarm_0.8.0_darwin_arm64.tar.gz"
      sha256 "4fa9b5f1a0cb6ad233329d3255bdb97d54eeacc3794b234dd540400c3b063db1"
    end
    on_intel do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.8.0/lazylongarm_0.8.0_darwin_amd64.tar.gz"
      sha256 "bab6f867bb59bb15f10bd635c32c6f80ad9f45caaedee953f24b1a792b0c6a4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.8.0/lazylongarm_0.8.0_linux_arm64.tar.gz"
      sha256 "f0f1683b476b6a37e29bfd888312909b7ff40e8f75f37502a174792628478671"
    end
    on_intel do
      url "https://github.com/daviddwlee84/lazylongarm/releases/download/v0.8.0/lazylongarm_0.8.0_linux_amd64.tar.gz"
      sha256 "2b9de3509ed4f5b530406ff62a86ef6b5480160465e7a4905a5b30c10c8dbde7"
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
