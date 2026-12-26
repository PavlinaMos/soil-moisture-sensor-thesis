\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ihu-thesis}[2026/07/28 IHU thesis class]

\LoadClass[11pt,a4paper,twoside,openany]{book}

% Keep the Arabic page sequence used by the current Word draft:
% the cover is unnumbered and the declaration starts at page 1.
\renewcommand\frontmatter{%
  \clearpage
  \@mainmatterfalse
  \pagenumbering{arabic}}
\renewcommand\mainmatter{%
  \clearpage
  \@mainmattertrue}
\renewcommand\backmatter{%
  \clearpage
  \@mainmatterfalse}

\RequirePackage[no-math]{fontspec}
% Keep NewTX's matching operator font for the existing equations.
\renewcommand{\rmdefault}{minntx}
\RequirePackage{newtxmath}
\setmainfont{Times New Roman}
\renewcommand{\ttdefault}{\rmdefault}
\AtBeginDocument{\language=\l@monogreek}

% Use 11 PDF points with the standard book baseline before stretching.
\NewCommandCopy{\ihu@normalsize}{\normalsize}
\renewcommand{\normalsize}{\ihu@normalsize\fontsize{11bp}{13.6pt}\selectfont}

% XeTeX reads the adjacent Greek word as part of the command in Chapter 5.
\newcommand{\parΓια}{\par Για}

\RequirePackage[
  a4paper,
  top=2.5cm,
  bottom=2.5cm,
  inner=2.5cm,
  outer=2.5cm,
  headheight=15pt,
  headsep=\dimexpr1.25cm-15pt\relax,
  footskip=1.25cm
]{geometry}
\RequirePackage{setspace}
\setstretch{1.20}
\setlength{\parindent}{0pt}
\setlength{\parskip}{0.5\baselineskip}
\emergencystretch=3em
\raggedbottom

\RequirePackage{graphicx}
\graphicspath{{figures/}{assets/}}
\RequirePackage{float}
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{tabularx}
\RequirePackage{amsmath}
\RequirePackage{caption}
\captionsetup{
  font=small,
  labelfont=bf,
  justification=centering,
  singlelinecheck=false,
  skip=6pt
}
\captionsetup[table]{position=top}
\RequirePackage{cite}
\renewcommand{\citepunct}{],\penalty\citepunctpenalty\ [}
\renewcommand{\citedash}{]--[}
\RequirePackage{xurl}
% Keep sources with their figures, out of the list of figures.
\newcommand{\sourcecaption}[2]{\caption[#1.]{#1~\cite{#2}.}}
\RequirePackage[unicode,hidelinks,bookmarks=false,pdfpagelabels=false,pageanchor=false]{hyperref}
\newcommand{\figref}[1]{\hyperref[#1]{\figurename~\ref*{#1}}}
\newcommand{\tabref}[1]{\hyperref[#1]{\tablename~\ref*{#1}}}
\newcommand{\eqnref}[1]{\hyperref[#1]{εξίσωση~(\ref*{#1})}}

\RequirePackage{titlesec}
\titleformat{\chapter}[hang]
  {\normalfont\bfseries\fontsize{16}{19}\selectfont}
  {Κεφάλαιο \thechapter ο:}
  {0.85em}
  {}
\titleformat{name=\chapter,numberless}[block]
  {\normalfont\bfseries\fontsize{16}{19}\selectfont}
  {}
  {0pt}
  {}
\titlespacing*{\chapter}{0pt}{0pt}{0.75\baselineskip}

\titleformat{\section}
  {\normalfont\bfseries\fontsize{12}{14.4}\selectfont}
  {\thesection}
  {1em}
  {}
\titlespacing*{\section}{0pt}{1.15\baselineskip}{0.25\baselineskip}

\titleformat{\subsection}
  {\normalfont\bfseries\fontsize{11}{13.2}\selectfont}
  {\thesubsection}
  {1em}
  {}
\titlespacing*{\subsection}{0pt}{0.9\baselineskip}{0.2\baselineskip}

\titleformat{\subsubsection}
  {\normalfont\bfseries\fontsize{11}{13.2}\selectfont}
  {\thesubsubsection}
  {1em}
  {}
\titlespacing*{\subsubsection}{0pt}{0.75\baselineskip}{0.1\baselineskip}

\titleformat{\paragraph}[block]
  {\normalfont\bfseries\fontsize{11}{13.2}\selectfont}
  {}
  {0pt}
  {}
\titlespacing*{\paragraph}{0pt}{0.65\baselineskip}{0.1\baselineskip}

\setcounter{secnumdepth}{3}
\setcounter{tocdepth}{2}

\RequirePackage{tocloft}
\renewcommand{\cftchappresnum}{Κεφάλαιο~}
\renewcommand{\cftchapaftersnum}{ο:\enspace}
\setlength{\cftchapnumwidth}{7.8em}
\renewcommand{\cftchapfont}{\normalfont}
\renewcommand{\cftchappagefont}{\normalfont}
\setlength{\cftbeforechapskip}{0pt}
\setlength{\cftbeforesecskip}{0pt}
\renewcommand{\cftfigpresnum}{Σχήμα~}
\setlength{\cftfignumwidth}{5.6em}
\renewcommand{\cfttabpresnum}{Πίνακας~}
\setlength{\cfttabnumwidth}{5.8em}

\renewcommand{\contentsname}{Περιεχόμενα}
\renewcommand{\listfigurename}{Κατάλογος Σχημάτων}
\renewcommand{\listtablename}{Κατάλογος Πινάκων}
\renewcommand{\figurename}{Σχήμα}
\renewcommand{\tablename}{Πίνακας}
\renewcommand{\appendixname}{Παράρτημα}
\renewcommand{\bibname}{ΒΙΒΛΙΟΓΡΑΦΙΑ}

\RequirePackage{fancyhdr}
\renewcommand{\chaptermark}[1]{\markboth{Κεφάλαιο \thechapter}{#1}}
\renewcommand{\sectionmark}[1]{}
% Restore the chapter headers when switching back from the front matter.
\fancypagestyle{fancy}{%
  \fancyhf{}
  \fancyhead[LE]{\small\nouppercase{\leftmark}}
  \fancyhead[RO]{\small\nouppercase{\rightmark}}
  \fancyfoot[C]{\thepage}
  \renewcommand{\headrulewidth}{0pt}
  \renewcommand{\footrulewidth}{0pt}
}
\fancypagestyle{plain}[fancy]{}
\fancypagestyle{frontmatter}{%
  \fancyhf{}
  \fancyfoot[C]{\thepage}
  \renewcommand{\headrulewidth}{0pt}
  \renewcommand{\footrulewidth}{0pt}
}

% Backward-compatible no-op retained for source fragments from earlier iterations.
\DeclareRobustCommand{\latin}[1]{#1}
\providecommand{\tightlist}{\setlength{\itemsep}{0pt}\setlength{\parskip}{0pt}}
\endinput
