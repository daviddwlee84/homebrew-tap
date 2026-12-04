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
      url "https://github.com/daviddwlee84/dev-cli/releases/download/v0.3.10/dev-cli_v0.3.10_darwin_arm64.tar.gz"
      sha256 "fb746ca6129b70d17f7ef0002088f7fa8031668844449a98c5bd89e4ecf35b00"
    end
    on_intel do
      url "https://github.com/daviddwlee84/dev-cli/releases/download/v0.3.10/dev-cli_v0.3.10_darwin_amd64.tar.gz"
      sha256 "9f32c3c62f65bcd6880804baebeb80c230cc34c0acb3f60e8dc83c990d71ad94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/daviddwlee84/dev-cli/releases/download/v0.3.10/dev-cli_v0.3.10_linux_arm64.tar.gz"
      sha256 "a7290d4367388e57b0aabf1e639298acaefbd385241179cdf9f9d7cb1c2eb150"
    end
    on_intel do
      url "https://github.com/daviddwlee84/dev-cli/releases/download/v0.3.10/dev-cli_v0.3.10_linux_amd64.tar.gz"
      sha256 "16fbc343c0d44a9e39109ed4cb5964fc42ebeb2a9f8a3ebc53410252a24e57e0"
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
