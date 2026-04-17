%% IronCircleReport.cls
%% Custom LaTeX class for lab/assessment reports
%% Based loosely on report.cls; designed to compile with pdfLaTeX (works with XeLaTeX/LuaLaTeX too)
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{IronCircleReport}[2025/12/06 v1.0 Iron Circle Certification Challenge report class]

% Load base class functionality from report
\LoadClass{report}

% Packages
\RequirePackage{ifxetex,ifluatex}
\RequirePackage{graphicx}
\RequirePackage{geometry}
\RequirePackage{fancyhdr}
\RequirePackage{setspace}
\RequirePackage{caption}
\RequirePackage{sectsty}
\RequirePackage{parskip}
\RequirePackage{enumitem}
\RequirePackage{booktabs}
\RequirePackage{hyperref}
\RequirePackage{xcolor}
\RequirePackage{fontspec}
\RequirePackage{colortbl}
\RequirePackage{longtable}
\RequirePackage[export]{adjustbox}

% IronCircleOrange is the color used for the horizontal line in the
% headers, and for at least some of the section headers.
\definecolor{IronCircleOrange}{HTML}{FF5722}

% Page geometry (tweak these values if you want different margins)
\geometry{letterpaper, left=1in, right=1in, top=1in, bottom=0.5in}

% Line spacing
\onehalfspacing

% Fonts
\setmainfont[
	Ligatures=TeX,
	UprightFont = *-Regular,
	ItalicFont = *-RegularIt,
	BoldFont = *-Bold,
	BoldItalicFont = *-BoldIt
]{ProximaNova}

% Header / footer
% Header spacing is 0.71in, with a height of 0.04in. It's just a
% horizontal orange bar of dimension 6.5in x 0.04in.
% Footer is 0.21in spacing and 0.04in height.
\let\oldheadrule\headrule
\renewcommand{\headrule}{{\color{IronCircleOrange}\oldheadrule}}
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0.04in}

% date format color is (102,102,102)
% Section formatting
\allsectionsfont{\normalfont\bfseries\textcolor{IronCircleOrange}}
\sectionfont{\normalfont\bfseries\fontsize{14pt}{16pt}\color{black}}
\subsectionfont{\normalfont\bfseries\fontsize{14pt}{16pt}\textcolor{IronCircleOrange}}

% Captions
%\captionsetup{font=small,labelfont=bf,labelsep=period}

% Title page fields
\newcommand{\reporttitle}{\@title}
\newcommand{\reportauthor}{\@author}
\newcommand{\reportdate}{\@date}
\newcommand{\reportcase}{}
\newcommand{\logoimage}{IronCircleLogo.png}

% User-level commands to set fields
\newcommand{\case}[1]{\renewcommand{\reportcase}{#1}}
\newcommand{\logo}[1]{\renewcommand{\logoimage}{#1}}
\newcommand{\reportdatefield}[1]{\renewcommand{\reportdate}{#1}}

% Title page implementation
% The logo image is expanded to span the page width.
% Margins must changed to zero to fit the logo properly with that size.
% There is empty space defined before and after the logo to get it
% centered vertically.
% Finally, the previous margin definitions are restored we signal the
% end of this page.
\renewcommand{\maketitle}{%
  \begin{titlepage}
    \ifx\logoimage\empty\else{
      \newgeometry{left=0cm,right=0cm,top=0cm,bottom=0cm} 
      \thispagestyle{empty} 
      \vspace*{\fill} 
      \includegraphics[width=\paperwidth]{\logoimage}
      \vspace*{\fill} 
      \restoregeometry 
      \clearpage 
    }\fi
  \end{titlepage}
}

%\newcommand{\reportintro}{%
%  \begin{reportintro}
%    {\fontsize{14pt}{16pt}\normalfont\bfseries\textcolor{IronCircleOrange}Not me!}
%  \end{reportintro}
%}

% Provide an environment for findings tables used in your PDF
%\newcommand{\startfinding}{%
  %\begin{tabular}{@{}p{0.20\textwidth}p{0.72\textwidth}@{}}\toprule
%}
%\newcommand{\xikbdexhi6}{\\\bottomrule\end{tabular}}

% Numbering & toc depth
\setcounter{secnumdepth}{2}
\setcounter{tocdepth}{2}

% Small tweaks to lists and paragraph spacing
\setlist{nosep}
\setlength{\parskip}{6pt}
\setlength{\parindent}{0pt}

% Provide a small documented interface in comments
% (Users should set \title{}, \author{}, \date{} as usual; use \case{}, \logo{<file>} to add case and logo.)

%\newcommand{\findingtable}[3] {
\NewDocumentCommand{\findingtable}{mmmooo} {
\begin{center}
  \begin{tabular}{ | p{\IfNoValueTF{#4}{1in}{#4}} | p{\IfNoValueTF{#5}{1.2in}{#5}} | p{\IfNoValueTF{#6}{3.7in}{#6}} | }
  \hline
    \cellcolor{lightgray}\bfseries{Finding} & \cellcolor{lightgray}\bfseries{Finding Details} & \cellcolor{lightgray}\bfseries{Description} \\ \hline
      #1 & #2 & #3 \\ \hline
  \end{tabular}
\end{center}
}

\newcommand{\imageref}[3] {
  \begin{figure}[h]
    \centering
    \includegraphics[max width=\linewidth]{#1}
    \caption{#2}
    \label{#3}
  \end{figure}
}

% End of class
\endinput
