class DevCli < Formula
  desc "Task and worktree command center for multi-repository development"
  homepage "https://github.com/daviddwlee84/dev-cli"
  license "MIT"

  head do
    url "https://github.com/daviddwlee84/dev-cli.git", branch: "main"
    depends_on "go" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/daviddwlee84/dev-cli/releases/download/v0.3.11/dev-cli_v0.3.11_darwin_arm64.tar.gz"
      sha256 "a450ea3418755930c3eeed6dd0b77bb2ab93cb0c326cea6189a979bdc4717ce6"
    end
    on_intel do
      url "https://github.com/daviddwlee84/dev-cli/releases/download/v0.3.11/dev-cli_v0.3.11_darwin_amd64.tar.gz"
      sha256 "52422a12109e0f68466807f04a8f7f03b17f1fe562dc728adf0686835203a31f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/daviddwlee84/dev-cli/releases/download/v0.3.11/dev-cli_v0.3.11_linux_arm64.tar.gz"
      sha256 "590914b24d6a8fa8edf16c2abed0f1a7d91f62d6c14dcf98742bb0589b1856b2"
    end
    on_intel do
      url "https://github.com/daviddwlee84/dev-cli/releases/download/v0.3.11/dev-cli_v0.3.11_linux_amd64.tar.gz"
      sha256 "6452f41e56b3a1390a40dd2bf2ba0935bdb9efe49c51fe41035b31b85a78da38"
    end
  end

  def install
    if build.head?
      ldflags = "-s -w -X github.com/daviddwlee84/dev-cli/internal/cli.Version=HEAD"
      system "go", "build", *std_go_args(output: bin/"dev", ldflags: ldflags), "./cmd/dev"
    else
      bin.install "dev"
    end
    generate_completions_from_executable(bin/"dev", shell_parameter_format: :cobra)
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dev --version")
    assert_match "Usage:", shell_output("#{bin}/dev --help")
  end
end
