# homebrew-localrag

Homebrew tap for [LocalRAG](https://github.com/nisarg96/LocalRAG), a private, offline document chat for Apple Silicon Macs.

## Install

```bash
brew tap nisarg96/localrag
brew trust --formula nisarg96/localrag/localrag
brew install nisarg96/localrag/localrag
```

The trust step is needed on Homebrew versions that have `brew trust`. On older versions, skip it.

Then start the app:

```bash
localrag start
```

Install downloads the Python packages pinned in `uv.lock`, so it needs a network connection. The full install notes, requirements and uninstall steps are in [docs/install.md](https://github.com/nisarg96/LocalRAG/blob/main/docs/install.md).

## Uninstall

```bash
brew uninstall localrag
brew untrust --formula nisarg96/localrag/localrag
brew untap nisarg96/localrag
```

Your data in `~/Library/Application Support/LocalRAG` is kept. Remove it yourself if you do not need it.

## License

MIT. See [LICENSE](LICENSE).
