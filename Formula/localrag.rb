# typed: strict
# frozen_string_literal: true

# Builds LocalRAG from the tagged source archive. Python packages come from uv.lock, and uv checks every wheel hash.
class Localrag < Formula
  desc "Private, offline document chat (local RAG) for Apple Silicon Macs"
  homepage "https://github.com/nisarg96/LocalRAG"
  url "https://github.com/nisarg96/LocalRAG/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "dc2b60152d9d2cfeb45d0965d8fa0648278964dbb127e03dbe0448f3183c86a9"
  license "MIT"
  head "https://github.com/nisarg96/LocalRAG.git", branch: "main"

  depends_on "uv" => :build
  depends_on arch: :arm64
  depends_on macos: :sonoma
  depends_on "python@3.12"

  # Wheels from PyPI ship @rpath install names without header padding, so Homebrew must not rewrite them.
  preserve_rpath

  def install
    # The package finds web/ and config.yaml next to its own folder, so the whole tree goes into libexec.
    libexec.install Dir["*", ".python-version"]

    ENV["UV_PYTHON"] = formula_opt_bin("python@3.12")/"python3.12"
    ENV["UV_PYTHON_DOWNLOADS"] = "never"
    ENV["UV_PROJECT_ENVIRONMENT"] = (libexec/"venv").to_s
    ENV["UV_CACHE_DIR"] = (buildpath/"uv-cache").to_s
    ENV["UV_LINK_MODE"] = "copy"

    # Installs the project in editable mode, so the localrag package stays in libexec next to web/.
    cd libexec do
      system "uv", "sync", "--frozen", "--no-dev"
    end

    bin.write_exec_script libexec/"venv/bin/localrag"
  end

  def caveats
    <<~EOS
      LocalRAG runs on Apple Silicon Macs only.

      Your data is kept in:
        ~/Library/Application Support/LocalRAG
      To use another folder, set LOCALRAG_DATA_DIR.

      Start the app with:
        localrag start
      Or without opening the browser:
        localrag start --no-browser

      The first start downloads the chat model (about 2 GB) and the embedder (about 130 MB).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/localrag --version")
  end
end
