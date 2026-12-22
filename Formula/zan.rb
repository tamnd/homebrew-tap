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
      url "https://github.com/tamnd/zan/releases/download/v0.0.8/zan-aarch64-apple-darwin.tar.gz"
      sha256 "24496c9e0fb1e3cebbce71c582e014716adc3874daeee0600a4b4053ee700a64"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.8/zan-x86_64-apple-darwin.tar.gz"
      sha256 "b2bc108147c78038a6d2732b032a8b6b60de2dc978fd2478014efc364bf60b00"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.0.8/zan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2941b51a55d3df64e9e42b23f24bc35309dc43d51b245681c7f8f37782f8a6e2"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.8/zan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a6ed5992bd9226f58aa66df6ededf665169957c7b10cf7e2af641be401877ff0"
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
