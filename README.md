# Résumé in Typst

Two one-page résumés, each targeted at a different role. They share the same
layout, so they look identical:

- **`resume-backend.typ`**: backend / distributed systems engineer (Elixir/OTP in production).
- **`resume-system-programmer.typ`**: systems programming (C, compilers, QEMU).
- **`resume-layout.typ`**: shared page setup and the `section`, `entry` and
  `contact` helpers. Edit content in the two résumé files, layout here.

Section order (after the Yale technical résumé template, education last):
Summary, Technical Skills, Experience, Projects, Education.

```sh
./setup-icons.sh                              # once: download/verify the five SVG icons
typst compile resume-backend.typ              # creates resume-backend.pdf
typst compile resume-system-programmer.typ    # creates resume-system-programmer.pdf
typst watch resume-backend.typ                # rebuilds while editing
```

Requires [Typst](https://typst.app/) (tested with 0.15.1). It uses bundled fonts,
with no package downloads. Each résumé targets one page (the tests allow at most
two); individual entries stay together. See `CLAUDE.md` for content and layout
rules.

## Icons

`resume-icon-in-use.typ` reads five SVGs from `fontawesome/`; no inline SVGs.
Setup requires Bash, curl, unzip, and GNU coreutils. It verifies the Font Awesome
Free 7.2.0 archive and extracted assets by SHA-256, keeps `LICENSE.txt`, and never
repairs or replaces an existing directory silently. No font installation is needed.

## Tests

Requires Python 3 and Poppler (`pdftotext`, `pdfinfo`), plus the setup above:

```sh
python3 -m unittest discover -s tests -v
```

Checks run against both résumés and cover rendered content, links, page
length, entry integrity, clipping, source order, and safe icon reuse—not pixel
matching.

## Legacy implementation and license

The **`tex-implementation`** branch contains the separate Org/Emacs/Docker/TeX
workflow. None of those tools are needed on `main`.

Original contributions use the [Unlicense](LICENSE). Font Awesome icons are
[CC BY 4.0](https://fontawesome.com/license/free).
