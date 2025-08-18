\ProvidesClass{phdoutline}[2025-08-18 v0.1 wrapper to scrartcl for PhD project outlines TU Dortmund]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{scrartcl}}
\PassOptionsToPackage{bibliography=totoc}{biblatex}
\ProcessOptions\relax

\LoadClass[
  headsepline,
  bibliography=totoc,                               % bibliography as unnumbered section in toc
  captions=tableheading,                            % correct spacing of table headings
  titlepage=firstiscover,                           % title page is cover page
  numbers=noenddot,                                 % no dot after section numbers
  parskip=half
]{scrartcl}

\RequirePackage{expl3}
\RequirePackage{tabularray}


\KOMAoption{fontsize}{12pt}
\setkomafont{section}{\normalfont\sffamily\Huge}
\setkomafont{subsection}{\normalfont\sffamily\large}


\ExplSyntaxOn
\tl_new:N \g_supervisor_tl
\NewDocumentCommand \supervisor { m } {%
  \tl_gset:Nn \g_supervisor_tl {#1}
}

\NewDocumentCommand \thesupervisor {} {%
  \tl_use:N \g_supervisor_tl
}

\tl_new:N \g_researchfield_tl
\NewDocumentCommand \researchfield { m } {%
  \tl_gset:Nn \g_researchfield_tl {#1}
}

\NewDocumentCommand \theresearchfield {} {%
  \tl_use:N \g_researchfield_tl
}
\ExplSyntaxOff


\NewDocumentCommand \projectinfo {} {%
  \section*{Project Outline}

  \begin{tblr}{%
    colspec={l X[r]},
    column{1}={font=\bfseries}
  }
  Name of the doctoral student: & \@author          \\
  Supervisor:                   & \thesupervisor    \\
  Research Field:               & \theresearchfield \\
  Working Title/Topic           & \@title           \\
  \end{tblr}
}%

