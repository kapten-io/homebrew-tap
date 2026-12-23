# Written by each release of kapten-io/cli (scripts/release-formula).
class Kapten < Formula
  desc "Manage Kapten resources from the command-line"
  homepage "https://github.com/kapten-io/cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kapten-io/cli/releases/download/v0.6.0/kapten_0.6.0_darwin_arm64.tar.gz"
      sha256 "1b4fc71d44c886fa127dd4009cae80638a262ff43708c9b7e6c416fdea22d3cb"
    end
    on_intel do
      url "https://github.com/kapten-io/cli/releases/download/v0.6.0/kapten_0.6.0_darwin_amd64.tar.gz"
      sha256 "d572d4352e63a5b1e1682b32524688e37106203e7f09cc38c15b82fa24bb3adc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kapten-io/cli/releases/download/v0.6.0/kapten_0.6.0_linux_arm64.tar.gz"
      sha256 "4933dae0682e9ffa5571554fe29cf607eb8d35a9a0483c9bddb3b64e14a1c9fd"
    end
    on_intel do
      url "https://github.com/kapten-io/cli/releases/download/v0.6.0/kapten_0.6.0_linux_amd64.tar.gz"
      sha256 "0ae10fbb24982b9229fa952851e30befd7ff13cdf28d5084283e57598b0916d9"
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
