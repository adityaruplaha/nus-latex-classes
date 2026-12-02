\ProvidesClass{nus-report-short}[2026/12/03 v1.0 Shortened university report format, NUS defaults]
%%
%% Copyright (c) 2026, Adityarup Laha
%% All rights reserved.
%%
%% Licensed under the BSD 3-Clause License. See the LICENSE file in the project
%% root for the full text.
%%
%% The university logo referenced by \uniimg is NOT part of this work and is
%% not distributed with it. See README.md.
%%

\LoadClass[10pt]{article}
\RequirePackage[utf8]{inputenc}
\RequirePackage{csquotes}
\RequirePackage[english]{babel}
\RequirePackage{geometry,graphicx,wrapfig,indentfirst,setspace}
% Need python Pygments and --shell-escape flag
\RequirePackage[dvipsnames]{xcolor}
\RequirePackage{booktabs}
\RequirePackage{fancyhdr,lastpage}
\RequirePackage{hyperref}
% Loaded here, as nus-report.cls does, even though this class does not use
% titling's \thetitle. titling appends a one-argument wrapper to \title, which
% would clobber the optional short-title argument defined below. Requiring it
% now makes a document's own \usepackage{titling} a no-op, so the definitions
% below stay in force whatever the document loads.
\RequirePackage{titling}
\RequirePackage{titlesec}
\RequirePackage{caption,subcaption}
\RequirePackage{multirow}
\RequirePackage{lastpage}

\newcommand{\Month}{
  \ifcase \THEMONTH
  \or January
  \or February
  \or March
  \or April
  \or May
  \or June
  \or July
  \or August
  \or September
  \or October
  \or November
  \or December
  \fi
}

\RequirePackage[nodayofweek]{datetime}
\newdateformat{mydate}{\twodigit{\THEDAY}{}\Month\THEYEAR}

% Allow setting >max< width of figure
% Remove if unneeded
\RequirePackage[export]{adjustbox} % 'export' allows adjustbox keys in \includegraphics

% Sub-preambles
% https://github.com/MartinScharrer/standalone

% Encodings
\RequirePackage{amsmath,amssymb,amsfonts,amsthm,gensymb,textcomp}

% Better tables
% Wide tables go to https://tex.stackexchange.com/q/332902
\RequirePackage{array,multicol,multirow,siunitx,tabularx}

% Better enum
\RequirePackage{enumitem}

% Graphics
\RequirePackage{caption,float}
% SVG
\RequirePackage{svg}

\newcommand{\uniname}{National University of Singapore}
\newcommand{\setuniname}[1]{\renewcommand{\uniname}{#1}}

\newcommand{\uniimg}{common-assets/nus_logo.png}
\newcommand{\setuniimg}[1]{\renewcommand{\uniimg}{#1}}

% \nusr@setshort{<macro>}{<short>}{<full>}
% Stores the short form of a field, falling back to the full form when the
% optional argument was omitted. Shared by \title, \author, \setdeptname and
% \setcoursename so that a document that supplies no short form behaves exactly
% as before.
\newcommand{\nusr@setshort}[3]{%
  \def\nusr@tmp{#2}%
  \ifx\nusr@tmp\@empty
    \gdef#1{#3}%
  \else
    \gdef#1{#2}%
  \fi
}

% \setdeptname[<short>]{<full>}
% The full name appears in the first-page title block. The short one goes in the
% running header, where it shares a line with the course name and the logo.
\newcommand{\deptname}{DSDS}
\newcommand{\shortdeptname}{DSDS}
\newcommand{\setdeptname}[2][]{%
  \gdef\deptname{#2}%
  \nusr@setshort{\shortdeptname}{#1}{#2}%
}

% \setcoursename[<short>]{<full>}
% As above: full name in the title block, short name in the running header.
\newcommand{\coursename}{Course name}
\newcommand{\shortcoursename}{Course name}
\newcommand{\setcoursename}[2][]{%
  \gdef\coursename{#2}%
  \nusr@setshort{\shortcoursename}{#1}{#2}%
}

\newcommand{\reporttype}{Assignment Report}
\newcommand{\setreporttype}[1]{\renewcommand{\reporttype}{#1}}

\newcommand{\advisor}{Advisor}
\newcommand{\setadvisor}[1]{\renewcommand{\advisor}{#1}}

\newcommand{\advisordesg}{Advisor Designation}
\newcommand{\setadvisordesg}[1]{\renewcommand{\advisordesg}{#1}}

\newcommand\frontmatter{%
  \clearpage
  \pagenumbering{roman}
}

\newcommand\mainmatter{%
  \clearpage
  \pagenumbering{arabic}
}

\newcommand\backmatter{%
  \clearpage
}
\hypersetup{
  colorlinks = true,
  urlcolor = blue,
  citecolor = magenta,
  linkcolor = orange
}

% Section-level entries in the PDF bookmarks and any table of contents for the
% two headings a document usually sets unnumbered. A biblatex bibliography is
% headed as with heading=bibintoc unless the document asks for another heading.
% \appendix sets an anchor, so that an unnumbered appendix heading followed by
% \addcontentsline is bookmarked where it stands rather than at the previous
% numbered section.
\AtBeginDocument{%
  \@ifpackageloaded{biblatex}{%
    \defbibheading{bibliography}[\refname]{%
      \phantomsection\printbibheading[heading=bibintoc,title={#1}]}%
  }{}%
  \g@addto@macro\appendix{\phantomsection}%
}

\geometry{
  a4paper,
  hmargin=0.85in,
  vmargin=0.65in,
  head=3em,
  includeheadfoot
}

\setlength{\parindent}{0pt}
\setlength{\parskip}{4pt}
\setlength{\headheight}{40pt}
\setlength{\tabcolsep}{4pt}
\renewcommand{\headrulewidth}{0.5pt}
\renewcommand{\footrulewidth}{0.5pt}

\titlespacing*{\section}{0pt}{0.8\baselineskip}{0.5\baselineskip}
\titlespacing*{\subsection}{0pt}{0.5\baselineskip}{0.35\baselineskip}

% \author[<short>]{<full>}
% The full form appears in the first-page title block. The optional short form
% is used wherever a single short line is needed, currently the page footer, and
% defaults to the full form when omitted, so existing single-author documents
% are unaffected.
%
% Separate authors with \and, as in standard LaTeX. This class does not build
% the tabular that article's \@maketitle uses -- it suppresses \maketitle
% entirely -- so article's own \and would break the title block; it is given the
% meaning appropriate to each place the author list is typeset. Both places here
% are single lines, so \and is a comma in each.
% The optional argument is layered on top of the existing \title and \author
% rather than replacing them, so whatever titling has already wrapped around
% them still runs and \thetitle and \theauthor keep being set for documents that
% use them -- several assignments name \theauthor in their declaration block.
\gdef\@shortauthor{}
\let\nusr@origauthor\author
\renewcommand{\author}[2][]{%
  \nusr@origauthor{#2}%
  \nusr@setshort{\@shortauthor}{#1}{#2}%
}

% \title[<short>]{<full>}
% The full title heads the first page. The short one goes in the running header,
% whose left box is only 0.4\textwidth wide and sits beside the university
% block, so a long title wraps into it.
\gdef\@shorttitle{}
\let\nusr@origtitle\title
\renewcommand{\title}[2][]{%
  \nusr@origtitle{#2}%
  \nusr@setshort{\@shorttitle}{#1}{#2}%
}

% The running header's logo sits in a two-row \multirow cell, 2 rows of
% \@arstrutbox tall. multirow pads the cell with struts, whose depth pushed the
% logo 1.6pt past the cell and overfilled every page. Without the struts, and
% with the logo's box made exactly the cell's height (its depth taking up the
% rest), it fits; the logo is set where it was before.
\def\nusr@nostrut{\let\strut\relax}
\newcommand{\nusr@fitlogo}[1]{%
  \raisebox{0pt}[\height][\dimexpr 2\ht\@arstrutbox+2\dp\@arstrutbox-\height\relax]{#1}}

% ---------- Checks on the running header and footer ----------
% A field too long for its place in the running header or footer runs into its
% neighbour or off the page, and LaTeX says only that some box is overfull. Each
% place is measured on every page against the room it has, and at the end of
% the run a warning names each place that overflowed, with its largest
% overshoot and the command that sets it.
\newsavebox{\nusr@fieldbox}
\newcommand*{\nusr@checks}{}
% \nusr@newcheck{<name>}{<the place, and what sets it>}
\newcommand*{\nusr@newcheck}[2]{%
  \expandafter\newlength\csname nusr@over@#1\endcsname
  \g@addto@macro\nusr@checks{\nusr@warncheck{#1}{#2}}}
\newcommand*{\nusr@warncheck}[2]{%
  \ifdim\csname nusr@over@#1\endcsname>\z@
    \ClassWarningNoLine{nus-report-short}{#2\MessageBreak is \the\csname nusr@over@#1\endcsname\space too long for its place}%
  \fi}
% \nusr@measure{<name>}{<content>}{<room>} keeps the largest overshoot.
\newcommand{\nusr@measure}[3]{%
  \sbox{\nusr@fieldbox}{#2}%
  \ifdim\dimexpr\wd\nusr@fieldbox-(#3)\relax>\csname nusr@over@#1\endcsname
    \global\csname nusr@over@#1\endcsname=\dimexpr\wd\nusr@fieldbox-(#3)\relax
  \fi}
\AtEndDocument{\clearpage\nusr@checks}

% The pieces of the running header and footer, shared by the page style and the
% checks. The header's left box is 0.4\textwidth wide, with the report type on
% one line and the short title on the next; the right block must fit beside it.
\newcommand*{\nusr@headtype}{\textbf{\reporttype} ---}
\newcommand*{\nusr@headright}{%
  {\renewcommand{\arraystretch}{1}%
  \begin{tabular}{rr}
    \textbf{\uniname} & {\nusr@nostrut\multirow{2}{*}{\nusr@fitlogo{\includegraphics[height=2.2em]{\uniimg}}}} \\
    {\shortdeptname} | {\shortcoursename} &
  \end{tabular}}}
\newcommand*{\nusr@footpage}{\scriptsize {\thepage} / \pageref*{LastPage}}
\newcommand*{\nusr@footdate}{\scriptsize {\mydate\@date}}
\newcommand*{\nusr@footauthor}{\scriptsize {\renewcommand{\and}{\unskip, }\@shortauthor}}
\nusr@newcheck{headleft}{The report type or the short title\MessageBreak in the running header (\protect\setreporttype,\MessageBreak or the optional argument of \protect\title)}
\nusr@newcheck{headright}{The university, department or course\MessageBreak in the running header (\protect\setuniname,\MessageBreak or the optional argument of \protect\setdeptname\MessageBreak or \protect\setcoursename)}
\nusr@newcheck{footdate}{The date in the footer (\protect\date)}
\nusr@newcheck{footauthor}{The authors in the footer\MessageBreak (the optional argument of \protect\author)}
% The right block needs 1em clear of the left box. The date and the authors
% flank the page number, which is centred, and each needs 1em clear of it.
\newcommand*{\nusr@checkhead}{%
  \nusr@measure{headleft}{\nusr@headtype}{0.4\textwidth}%
  \nusr@measure{headleft}{\@shorttitle}{0.4\textwidth}%
  \nusr@measure{headright}{\nusr@headright}{\headwidth-0.4\textwidth-1em}}
\newcommand*{\nusr@checkfoot}{%
  \sbox{\nusr@fieldbox}{\nusr@footpage}%
  \edef\nusr@footroom{\the\dimexpr(\headwidth-\wd\nusr@fieldbox)/2-1em\relax}%
  \nusr@measure{footdate}{\nusr@footdate}{\nusr@footroom}%
  \nusr@measure{footauthor}{\nusr@footauthor}{\nusr@footroom}}

% The first page's header block: the report type and the title over a rule,
% then the authors, advisor and course beside the logo. The title has the full
% width, and if it wraps the block grows into the top margin; the three lines
% beside the logo run into it when too long, and each needs 0.5em clear of it.
\newcommand*{\nusr@firstauthor}{\small \textit{Author(s):} {\renewcommand{\and}{\unskip, }\@author}}
\newcommand*{\nusr@firstadvisor}{\small \textit{Advisor/Instructor:} \advisor, \advisordesg}
\newcommand*{\nusr@firstcourse}{\small {\textit{Course:} \coursename} --- {\deptname} --- {\uniname}}
\newcommand*{\nusr@firstlogo}{\includegraphics[height=4em]{\uniimg}}
\nusr@newcheck{firstauthor}{The authors at the head of the first page\MessageBreak (\protect\author)}
\nusr@newcheck{firstadvisor}{The advisor at the head of the first page\MessageBreak (\protect\setadvisor\space and \protect\setadvisordesg)}
\nusr@newcheck{firstcourse}{The course line at the head of the first page\MessageBreak (\protect\setcoursename, \protect\setdeptname\space and\MessageBreak \protect\setuniname)}
\newcommand*{\nusr@checkfirst}{%
  \sbox{\nusr@fieldbox}{\nusr@firstlogo}%
  \edef\nusr@firstroom{\the\dimexpr\headwidth-\wd\nusr@fieldbox-0.5em\relax}%
  \nusr@measure{firstauthor}{\nusr@firstauthor}{\nusr@firstroom}%
  \nusr@measure{firstadvisor}{\nusr@firstadvisor}{\nusr@firstroom}%
  \nusr@measure{firstcourse}{\nusr@firstcourse}{\nusr@firstroom}}

\fancypagestyle{firstpage}{
  \fancyhead{}
  \fancyhead[L]{
    \nusr@checkfirst\nusr@checkfoot
    \large{\textit{{\reporttype}} \hspace{10pt} \\[0.2\baselineskip]
      \Large{\textbf{\@title}} \\[0.5\baselineskip]
      \headrule
      \vspace{0.7em}
      \nusr@firstauthor \\[0.2\baselineskip]
      \nusr@firstadvisor \\
    \nusr@firstcourse}
    \vspace{0.7em}
  }
  \fancyhead[R]{
    \nusr@firstlogo
    \vspace{0.4em}
  }
  \fancyfoot{}
  \fancyfoot[L]{\nusr@footdate}
  \fancyfoot[C]{\nusr@footpage}
  \fancyfoot[R]{\nusr@footauthor}
}
\fancypagestyle{subsequentpages}{
  \fancyhead[L]{
    \nusr@checkhead\nusr@checkfoot
    \parbox{0.4\textwidth}{\nusr@headtype\\ \@shorttitle}
    \vspace{0.6em}
  }
  \fancyhead[R]{
    \nusr@headright
    \vspace{0.4em}
  }

  \fancyfoot{}
  \fancyfoot[L]{\nusr@footdate}
  \fancyfoot[C]{\nusr@footpage}
  \fancyfoot[R]{\nusr@footauthor}
}
\AtBeginDocument{\thispagestyle{firstpage}\vspace*{2.5em}}
\pagestyle{subsequentpages}

\renewcommand{\maketitle}{}
