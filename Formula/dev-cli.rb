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
      url "https://github.com/daviddwlee84/dev-cli/releases/download/v0.3.9/dev-cli_v0.3.9_darwin_arm64.tar.gz"
      sha256 "a0b1e714d40b13611900e5b4eb57acadcf31c60d5974d655bfabafc9e793c0cf"
    end
    on_intel do
      url "https://github.com/daviddwlee84/dev-cli/releases/download/v0.3.9/dev-cli_v0.3.9_darwin_amd64.tar.gz"
      sha256 "2ca412ed83e61b7fd7cab9d13cad3ee90915d71540c897176bd0b5802ee906d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/daviddwlee84/dev-cli/releases/download/v0.3.9/dev-cli_v0.3.9_linux_arm64.tar.gz"
      sha256 "260b8458670980303a382a762eb0dc75791a3a3dcbd3f34ead3990d004ceb517"
    end
    on_intel do
      url "https://github.com/daviddwlee84/dev-cli/releases/download/v0.3.9/dev-cli_v0.3.9_linux_amd64.tar.gz"
      sha256 "e535b6ad67881d8fc06096b9e330c4641a2601997beff177ff650e4228873b0f"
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
