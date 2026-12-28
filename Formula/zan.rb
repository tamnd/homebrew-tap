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
      url "https://github.com/tamnd/zan/releases/download/v0.5.0/zan-aarch64-apple-darwin.tar.gz"
      sha256 "e72f2dddee451fc18fd780fc546dd8089dc0e7395b5a6f3eeecd94be9e985fdf"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.5.0/zan-x86_64-apple-darwin.tar.gz"
      sha256 "1f65eadc73a20f59ab457910fba2407501240387b250ad6fddc9c5e5d7498aad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.5.0/zan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e78fab8da82efde60890e3ca4a219d95ba8743d53fc6ca05a5e0c75581532c3d"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.5.0/zan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bc5654a6f42e467c70928ea3d7331548d7084b6befdf57334e9d1c5de4439b35"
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
