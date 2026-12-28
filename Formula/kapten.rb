# Written by each release of kapten-io/cli (scripts/release-formula).
class Kapten < Formula
  desc "Manage Kapten resources from the command-line"
  homepage "https://github.com/kapten-io/cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kapten-io/cli/releases/download/v0.8.1/kapten_0.8.1_darwin_arm64.tar.gz"
      sha256 "8611c380ce31d3512e87e850e6022e8916e9e80130fecf4bcb701563cddc2544"
    end
    on_intel do
      url "https://github.com/kapten-io/cli/releases/download/v0.8.1/kapten_0.8.1_darwin_amd64.tar.gz"
      sha256 "1ddce735117ed078a9452b865c26448fc983158ac9a4a9f484e90bd4c3f6efd3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kapten-io/cli/releases/download/v0.8.1/kapten_0.8.1_linux_arm64.tar.gz"
      sha256 "0cf1d70b6a279171d5cffef8b5352ddc3eb25e3ee3bf3931108b39d764b353aa"
    end
    on_intel do
      url "https://github.com/kapten-io/cli/releases/download/v0.8.1/kapten_0.8.1_linux_amd64.tar.gz"
      sha256 "25e4f7dec8e652a21a22047f08ff9b49dd119797709ec528c394d371b30f7e31"
    end
  end

  def install
    bin.install "kapten"
    generate_completions_from_executable(bin/"kapten", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kapten --version")
  end
end
