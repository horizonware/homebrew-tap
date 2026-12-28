class Irkless < Formula
  desc "Desktop-class GTD task manager for the terminal: a fullscreen TUI todo list, action list and project manager"
  homepage "https://www.irkless.com/family/cli/"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/horizonware/irkless-cli/releases/download/0.3.0/irkless-aarch64-apple-darwin.tar.xz"
      sha256 "c333e4ac794b8f9e65ff12aa34034e20baa06df65e9d8050ccd80a46b6e04d42"
    end
    if Hardware::CPU.intel?
      url "https://github.com/horizonware/irkless-cli/releases/download/0.3.0/irkless-x86_64-apple-darwin.tar.xz"
      sha256 "842cb5d94d4889b4da19d0ed813f82569ac73947ca96337a79b4b5ea9ae589af"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/horizonware/irkless-cli/releases/download/0.3.0/irkless-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "191ce406013d9d01d4b6799b3ad14cf275e51213a41f6b359efe4642b34e27e7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/horizonware/irkless-cli/releases/download/0.3.0/irkless-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c4726489b6b6454625c15797cce268481116d4eb39938a03f36b619752932a3f"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "irkless"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "irkless"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "irkless"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "irkless"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
