% lennyessay.cls -- Lenny Phelan's essay style
%
% The lennylab look on a plain single-column page: Minion Pro text, a big
% Myriad Pro Bold title, beige accents, a full-width footer.
% Compile with LuaLaTeX:  latexmk -lualatex essay.tex
%
% Usage:
%   \documentclass{lennyessay}
%   \title{Out of Excuses}       % \titlebreak forces a line break in the title
%   \subtitle{...}             % optional, Minion italic under the title
%   \author{Leonard H Phelan IV}
%   \date{2026-12-05}
%   \course{...}               % optional, under the author (left)
%   \recipient{...}            % optional, under the date (right)
%   \footertext{...}           % optional, bottom left (default: author · title)
%   \begin{document}\maketitle ...
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{lennyessay}[2026/12/05 Lenny Phelan essay]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[11pt,letterpaper]{article}

\RequirePackage{iftex}
\ifPDFTeX
  \ClassError{lennyessay}{This class needs LuaLaTeX}{%
    It uses the Minion Pro and Myriad Pro system fonts.\MessageBreak
    Build with: latexmk -lualatex yourfile.tex}
\fi

% ---------- Page ----------
\RequirePackage[letterpaper, textwidth=5.75in, hmarginratio=1:1,
  top=1in, bottom=1.1in, footskip=0.5in]{geometry}

% ---------- Colors (shared with lennylab) ----------
\RequirePackage{xcolor}
\definecolor{labAccent}{HTML}{9E8256}
\definecolor{labRule}{HTML}{C8B796}
\definecolor{labMuted}{HTML}{5C5347}

% ---------- Fonts ----------
\RequirePackage{fontspec}
\setmainfont{Minion Pro}[Numbers=OldStyle]
\setsansfont{MYRIADPRO}[
  Extension = .OTF,
  UprightFont = *-REGULAR,
  BoldFont = *-BOLD,
  BoldItalicFont = *-BOLDIT]
\RequirePackage{microtype}
\RequirePackage{ragged2e}

% Body: 12 pt on a 17 pt line for the 5.75 in column; block paragraphs.
\renewcommand\normalsize{\@setfontsize\normalsize{12}{17}}
\normalsize
\setlength\parindent{0pt}
\setlength\parskip{8pt plus 2pt minus 1pt}
% Ragged right, with hyphenation (ragged2e).
\AtBeginDocument{\RaggedRight}
\newcommand\essayfontsize[1]{\fontsize{#1}{1.2\dimexpr#1pt\relax}\selectfont}

% ---------- Headings (if any) ----------
\RequirePackage{titlesec}
\titleformat{\section}{\sffamily\bfseries\essayfontsize{15}\RaggedRight}{}{0pt}{}
\titlespacing*{\section}{0pt}{18pt}{6pt}
\setcounter{secnumdepth}{0}

% ---------- Title block ----------
% \titlebreak: a line break in the title block, a space in the footer and PDF info.
\DeclareRobustCommand\titlebreak{ }
\def\@subtitle{}\newcommand\subtitle[1]{\def\@subtitle{#1}}
\def\@course{}\newcommand\course[1]{\def\@course{#1}}
\def\@recipient{}\newcommand\recipient[1]{\def\@recipient{#1}}
\renewcommand\maketitle{%
  \thispagestyle{plain}%
  \begingroup
    \setlength\parindent{0pt}\setlength\parskip{0pt}%
    {\essayfontsize{11}\addfontfeature{Numbers=Lining}%
     \@author\hfill\@date\par
     \ifx\@course\@empty\ifx\@recipient\@empty\else\leavevmode\fi
     \else\@course\fi
     \ifx\@recipient\@empty\else\hfill\@recipient\fi
     \ifx\@course\@empty\ifx\@recipient\@empty\else\par\fi\else\par\fi}
    \vspace{18pt}%
    {\sffamily\bfseries\fontsize{40}{44}\selectfont\RaggedRight
     \let\titlebreak\\\@title\par}%
    \ifx\@subtitle\@empty\else
      \vspace{8pt}%
      {\itshape\essayfontsize{16}\color{labMuted}\RaggedRight\@subtitle\par}%
    \fi
    \vspace{18pt}%
  \endgroup
  \@afterindentfalse\@afterheading
  \hypersetup{pdftitle={\@title}, pdfauthor={\@author}}}

% ---------- Footer ----------
\def\@footsep{\enspace\textperiodcentered\enspace}
\def\@footertext{\@author\@footsep\@title}
\newcommand\footertext[1]{\def\@footertext{#1}}
\RequirePackage{fancyhdr}
\fancypagestyle{plain}{%
  \fancyhf{}%
  \fancyfoot[L]{\essayfontsize{10}\color{labMuted}\@footertext}%
  \fancyfoot[R]{\essayfontsize{10}\color{labAccent}\addfontfeature{Numbers=Lining}\thepage}%
  \renewcommand\headrulewidth{0pt}%
  \renewcommand\footrulewidth{0pt}}
\pagestyle{plain}

\RequirePackage[hidelinks]{hyperref}
\pdfstringdefDisableCommands{\def\titlebreak{ }}
\endinput
