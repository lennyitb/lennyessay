# lennyessay

My LaTeX style for essays. It has the same look as my lab report class, [lennylab](https://github.com/lennyitb/lennylab), on a plain single-column page: Minion Pro text set ragged right, a big Myriad Pro Bold title, beige accents and a full-width footer.

[![Page 1 of the template: author and date on the top line, a large two-line bold title, ragged-right body text and a small footer](showcase/page-1.png)](template/essay.pdf)

## Inside

- `lennyessay.cls`: the document class. The comments at the top list its commands (`\subtitle`, `\course`, `\recipient`, `\footertext`, `\titlebreak`).
- `template/`: a blank essay to start from.

It builds with LuaLaTeX (`latexmk -lualatex essay.tex`) and needs Minion Pro and Myriad Pro installed.

## Install

Clone the repo and link the class into your personal texmf tree, so edits to the repo take effect right away:

```sh
mkdir -p "$(kpsewhich -var-value TEXMFHOME)/tex/latex/lennyessay"
ln -s "$PWD/lennyessay.cls" "$(kpsewhich -var-value TEXMFHOME)/tex/latex/lennyessay/"
```

## License

[MIT](LICENSE)
