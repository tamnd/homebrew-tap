class Zan < Formula
  desc "Install Lean 4, manage its versions and get Mathlib ready to use"
  homepage "https://zan.tamnd.com"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.0.5/zan-aarch64-apple-darwin.tar.gz"
      sha256 "325d2ffdfe89729a93d366a2997986a0c460847ba43cb367c38279d9077c1220"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.5/zan-x86_64-apple-darwin.tar.gz"
      sha256 "ef977cc9e29b3df88b9c879286ba4ea30dcb95770c2096b01bd1c24bbf3783e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.0.5/zan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "935121f9f1b816f5fecd480c472b0768b34b4209fec4cd50c9f23c366240771b"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.5/zan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8f76e46498ada5476e28873b6b65c6ac6c8f80bd48c1f1f94df679d18f44de29"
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
