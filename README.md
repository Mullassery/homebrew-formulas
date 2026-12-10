# homebrew-formulas

Legacy, deprecated combined Homebrew tap for Georgi Mullassery's open-source
tools. It has been superseded by two maintained partial taps:

- [`Mullassery/homebrew-prismnote`](../homebrew-prismnote) — `prismnote`
- [`Mullassery/homebrew-tinybridge`](../homebrew-tinybridge) — `tinybridge`, `tinybridged`

## Usage

```bash
brew tap Mullassery/homebrew-formulas
brew install <formula>
```

## Formulae

This tap ships the following formulas. They are not all PyPI virtualenvs:

- `pystreamxl` — PyStreamXL streaming XLSX reader (PyPI wheels, arm64 and Intel; was `streamxl`)
- `clusteraudiencekit` — audience segmentation engine (arm64-only PyPI wheel, Python virtualenv)
- `pyvectorhound` — PyVectorHound RAG retrieval diagnostics (PyPI wheel, arm64; was `pyhound`)
- `tinybridge`, `tinybridged`, `tinybridge-vmhost` — TinyBridge CLI, daemon, and VM host (prebuilt release tarballs)

`pystreamxl` and `pyvectorhound` install the current PyPI release and its
dependencies with pip; `brew upgrade` moves `streamxl` and `pyhound` installs to
them (`formula_renames.json`). `clusteraudiencekit` still pins an arm64-only
wheel and refuses to install on Intel Macs. The TinyBridge formulas
(`tinybridge`, `tinybridged`, `tinybridge-vmhost`) are also arm64-only as of
v0.6.1, which is why they carry the same arm guard.

`prismnote` is **not** shipped from this tap: the old `prismnote` formula here
pinned a stale 0.3.1 PyPI wheel that predates the real binary distribution.
Install it from the maintained tap instead:

```bash
brew tap Mullassery/homebrew-prismnote
brew install prismnote
```

## Notes

- Prefer the maintained partial taps above; this combined tap is kept for
  backward compatibility only.

## License

Each formula and tool is licensed under its own project's terms: the TinyBridge
formulas are Apache-2.0; see the individual formula for the rest.
