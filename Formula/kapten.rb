# Written by each release of kapten-io/cli (scripts/release-formula).
class Kapten < Formula
  desc "Manage Kapten resources from the command-line"
  homepage "https://github.com/kapten-io/cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kapten-io/cli/releases/download/v0.7.0/kapten_0.7.0_darwin_arm64.tar.gz"
      sha256 "713f3239707ca20a885de729ee45132f748c9906ac7d292bbf3ca4d09326918f"
    end
    on_intel do
      url "https://github.com/kapten-io/cli/releases/download/v0.7.0/kapten_0.7.0_darwin_amd64.tar.gz"
      sha256 "143eba00607bf8a754e57336b880e8026ca487bbcb86a3439eac33b9c0fab3cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kapten-io/cli/releases/download/v0.7.0/kapten_0.7.0_linux_arm64.tar.gz"
      sha256 "f4764e12ca5947e31db94ced1c4f2aa2e051385975e85e2cd787a1abea7eeb92"
    end
    on_intel do
      url "https://github.com/kapten-io/cli/releases/download/v0.7.0/kapten_0.7.0_linux_amd64.tar.gz"
      sha256 "ec632781069aed5f5870ca5bdd3d1453c370f786c94b2cff24b5c65456955275"
    end
  end

  def install
    bin.install "kapten", "restish-mcp"
    generate_completions_from_executable(bin/"kapten", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kapten --version")
  end
end
