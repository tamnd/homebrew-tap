class Zan < Formula
  desc "Install Lean 4, manage its versions and get Mathlib ready to use"
  homepage "https://zan.tamnd.com"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.0.11/zan-aarch64-apple-darwin.tar.gz"
      sha256 "88122462f6499e397dd8e9ea57a50d90e22436d7442252408ec2f42955bb73c9"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.11/zan-x86_64-apple-darwin.tar.gz"
      sha256 "4a300aa185015106299f1593c41db5bd2e5efeeba7dced7e171d1aa812bb1b3c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.0.11/zan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9b7c5a075cbeabf8234eb8f6b01b9d04471ba3538f5979db3d37ac3849965dc2"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.11/zan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b4b171208939fb4bb732fb86f898b9acc1da0f279c8cab593fc5adff2fa503a8"
    end
  end

  conflicts_with "elan-init", because: "both install `lean` and `lake` executables"

  # zan picks its role from the name it runs under.
  PROXIES = %w[zanx lean lake leanc leanmake leanchecker lean-beam lean-beam-mcp].freeze

  def install
    bin.install "zan"
    PROXIES.each { |name| (bin/name).make_link(bin/"zan") }
    generate_completions_from_executable(bin/"zan", "generate-shell-completion")
  end

  def caveats
    <<~EOS
      To start: zan new hello
      To update zan: brew upgrade zan
    EOS
  end

  test do
    assert_match "zan #{version}", shell_output("#{bin}/zan --version")
  end
end
