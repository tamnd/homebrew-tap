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
      url "https://github.com/tamnd/zan/releases/download/v0.1.0/zan-aarch64-apple-darwin.tar.gz"
      sha256 "d3aff825bd675231ede7952385efa33059060ea5a06645532f914734c2290a29"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.1.0/zan-x86_64-apple-darwin.tar.gz"
      sha256 "fdfe226eb5db84d2be027fd01a8c0aaa102c8311fa86002abf5b262c2c764f2f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.1.0/zan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9c6c5b6d50490d9a48584bd917f5092fb10db0a7040052c691091177d25807e7"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.1.0/zan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "08531219f20adc8418686fb7455389663faff34180cc3f482a14287d23b80637"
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
