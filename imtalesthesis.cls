\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{imtalesthesis}[2026-03-04 v1.0 Typesetting PhD thesis for IMT Mines Ales]

\RequirePackage[utf8]{inputenc}
\RequirePackage[english]{babel}
\RequirePackage[outline]{contour}
\RequirePackage[T1]{fontenc}
\RequirePackage{graphicx}
\RequirePackage{lmodern}
\RequirePackage{pifont}
\RequirePackage{setspace}
\RequirePackage{tikz}
\RequirePackage{xcolor}
\definecolor{imtrose}{RGB}{242 73 98}
\definecolor{imtbleu}{RGB}{0 184 222}
\RequirePackage{booktabs}
\RequirePackage{amsmath}

\LoadClass[twoside,12pt,a4paper]{report}

\RequirePackage{hyperref}
\hypersetup{colorlinks=true, citecolor=black, filecolor=black, linkcolor=black, urlcolor=black}
\RequirePackage{csquotes}

\makeatletter

\def\@directorA{\textless{}Directeur\textgreater}
\newcommand{\directorA}[1]{\gdef\@directorA{#1}}
%direction-2% \def\@directorB{\textless{}Directeur\textgreater} \newcommand{\directorB}[1]{\gdef\@directorB{#1}}


\def\@university{\textless{}Universit\'e\textgreater}
\newcommand{\universityA}[1]{\gdef\@universityA{#1}}

\def\@university{\textless{}Universit\'e\textgreater}
\newcommand{\universityB}[1]{\gdef\@universityB{#1}}

\def\@researchunit{\textless{}Unit\'e de recherche\textgreater}
\newcommand{\researchunit}[1]{\gdef\@researchunit{#1}}

\def\@specialisation{\textless{}Sp\'ecialit\'e\textgreater}
\newcommand{\specialisation}[1]{\gdef\@specialisation{#1}}

\def\@universite{\textless{}Sp\'ecialit\'e\textgreater}
\newcommand{\universite}[1]{\gdef\@universite{#1}}

\def\@doctoral{\textless{} \'Ecole doctorale\textgreater}
\newcommand{\doctoral}[1]{\gdef\@doctoral{#1}}

\newcommand{\titletimestamp}{\gdef\@titletimestamp}
\def\@myquote{\textless{} \MBOX{}.}
\newcommand{\myquote}[1]{\gdef\@myquote{#1}}

\def\@xshiftlogos{}
\newcommand{\xshiftlogos}[1]{\gdef\@xshiftlogos{#1}}

\def\@yshiftlogos{}
\newcommand{\yshiftlogos}[1]{\gdef\@yshiftlogos{#1}}

\def\@jury{}
\newcommand{\jury}[4]{\expandafter\def\expandafter\@jury\expandafter{\@jury{} #1, #2, #3 & #4 \\ }}
\def\@titlefootnote{}
\newcommand{\titlefootnote}[1]{\gdef\@titlefootnote{#1}}

\contourlength{0.1pt}

\makeatletter
\def\maketitle{
  \begin{titlepage}
  \onehalfspacing
  \begin{tikzpicture}[remember picture, overlay]

	\coordinate[xshift=0cm] (vcenter) at (current page.north) {};
	\coordinate[xshift=6cm] (shadewidth) at (current page.north west) {};
	\coordinate[xshift=6cm] (shadecorner) at (current page.south west) {};

	\node[yshift=-\@yshiftlogos,xshift=-\@xshiftlogos] at (current page.north) {\includegraphics[height=2cm]{class/logo-college-doctoral.png}};
	\node[yshift=-\@yshiftlogos,xshift=\@xshiftlogos] at (current page.north) {\includegraphics[height=2cm]{class/logo-ales.pdf}};

	\node[yshift=-2.6cm] at (vcenter) {{\bf{\fontfamily{qag}\fontsize{14}{14}\selectfont\color{imtrose}{TH\`ESE POUR OBTENIR LE GRADE DE DOCTEUR}}}};
	\node[yshift=-3.5cm] at (vcenter) {{\bf{\fontfamily{qag}\fontsize{14}{14}\selectfont\color{imtrose}{DE L'\@universityA}}}};
	\node[yshift=-4.4cm] at (vcenter) { {\bf{\fontfamily{qag}\fontsize{14}{14}\selectfont\color{imtrose}{\@universityB}}}};

	\node[yshift=-5.9cm] at (vcenter) {\fontsize{12}{12} {\bf En \@specialisation}};
	\node[yshift=-6.9cm] at (vcenter) {\fontsize{12}{12} {\bf \'Ecole doctorale \@doctoral}};
	\node[yshift=-7.4cm] at (vcenter) {\fontsize{12}{12} {\bf Portée par \@universite}};
	\node[yshift=-8.4cm] at (vcenter) {\fontsize{12}{12} {\bf Unit\'e de recherche  \@researchunit}};

	\node[yshift=-10.5cm,inner sep=20pt,text width=20cm] at (vcenter) { {\bf {\fontfamily{qag}\fontsize{16}{16}\selectfont\color{imtbleu}{\@title}}}};

	\node[yshift=-12.8cm] at (vcenter) {\fontsize{14}{14} {\bf Pr\'esent\'ee par \@author}};
	\node[yshift=-13.5cm] at (vcenter) {\fontsize{14}{14} {\bf Le \@date{}}};

	\node[yshift=-14.7cm] at (vcenter) {\fontsize{13}{13} {\bf Sous la direction de \@directorA}};

	\node[yshift=-17cm] at (vcenter) {\fontsize{12}{12} {\bf Devant le jury compos\'e de}};
	\node[anchor=north,yshift=-17.6cm] at (vcenter) {{\fontsize{10}{10}\selectfont {\bf
		  \begin{tabular}{@{}p{0.5\linewidth}p{0.5\linewidth}@{}}
			\@jury
		  \end{tabular}
		}}};
	\node[yshift=-27.2cm,xshift=-4.29cm] at (vcenter) {\small %
	};

  \end{tikzpicture}
  \singlespacing
\end{titlepage}
}

% Boxes
\definecolor{fondtitre}{RGB}{85,85,85}
\definecolor{fonddeboite}{RGB}{232,232,232}
\definecolor{shadecolor}{RGB}{232,232,232}

\ProcessOptions

\newcommand*{\magicbox}[2]{
\begin{center}
\begin{tikzpicture}
% la boite
\node[rectangle,draw=fondtitre!100,fill=fonddeboite!100,inner sep=10pt, inner ysep=20pt] (mabox)
{
\begin{minipage}{12cm}
#2
\end{minipage}
};
% le titre de la boite
\node[fill=fondtitre!100, text=white, rectangle] at (mabox.north) {\sffamily\textbf{#1}};
\end{tikzpicture}
\end{center}
}

\newcommand*{\simplebox}[1]{%
\begin{center}
\begin{minipage}{12cm}
\begin{shaded}
	#1
\end{shaded}
\end{minipage}
\end{center}
}
