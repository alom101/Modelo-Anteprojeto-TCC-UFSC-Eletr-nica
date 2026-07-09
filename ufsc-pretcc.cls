% ======================================================================
% Template LaTeX público
% Autor:       Arthur Osorio
% Data:        8 de julho de 2026
% Repositório: https://github.com/alom101/Modelo-Anteprojeto-TCC-UFSC-Eletronica
% Licença:     MIT (Livre para uso, modificação e distribuição)
% ======================================================================
%
% Contribuições são sempre bem-vindas! =D
%
% ----------------------------------------------------------------------
% ISENÇÃO DE RESPONSABILIDADE:
% Este template é fornecido "COMO ESTÁ", sem garantia de qualquer tipo,
% expressa ou implícita. Em nenhum caso o autor ou detentores de direitos
% autorais serão responsáveis por qualquer reclamação, danos ou outra
% responsabilidade decorrente do uso ou operação deste código.
% ----------------------------------------------------------------------



\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ufsc-pretcc}[2026/07/08 Template Pre-TCC Engenharia Eletronica UFSC]

\LoadClass[12pt, a4paper]{article}

\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage[brazil]{babel}
\RequirePackage{geometry}
\RequirePackage{graphicx}
\RequirePackage{setspace}
\RequirePackage{titlesec}

\geometry{left=3cm, top=3cm, right=2cm, bottom=2cm}

\setstretch{1.5}

% Variáveis customizadas
\def\@orientador{}
\def\@coorientador{}
\def\@cidade{Florianópolis}
\def\@subtitulo{}
\def\@nota{NOTA}

% Comandos para preencher as variáveis
\newcommand{\orientador}[1]{\def\@orientador{#1}}
\newcommand{\coorientador}[1]{\def\@coorientador{#1}}
\newcommand{\cidade}[1]{\def\@cidade{#1}}
\newcommand{\subtitulo}[1]{\def\@subtitulo{#1}}
\newcommand{\nota}[1]{\def\@nota{#1}}

\titleformat{\section}{\normalfont\Large\bfseries}{\thesection}{1em}{\MakeUppercase}

\newcommand{\imprimircapa}{
    \begin{titlepage}
    
    \begin{flushright}
        \begin{minipage}{8cm}
            
            \begin{tabular}{c}
            \@nota \\ \hline
            \centering \small ASSINATURA E CARIMBO DO ORIENTADOR
            \end{tabular}
        \end{minipage}
    \end{flushright}
    
    \vspace*{2cm}
    
    \begin{center}
        \MakeUppercase{\@author} \\[5cm]
        \Large\textbf{\MakeUppercase{\@title}} \\
        \ifx\@subtitulo\empty\else
            \large{\textbf{\MakeUppercase{\@subtitulo}}}
        \fi
    \end{center}
    
    \vfill
    
    \begin{center}
        \@cidade \\
        \the\year
    \end{center}
    
    \end{titlepage}
}

% Comando para gerar a Folha de Aprovação (Página 2 do PDF)
\newcommand{\imprimirfolhadeaprovacao}{
    \clearpage
    \thispagestyle{empty}

    \vspace*{4cm}
    \begin{center}
        \Large\textbf{\MakeUppercase{\@title}} \\
        \ifx\@subtitulo\empty\else
            \large{\textbf{\MakeUppercase{\@subtitulo}}}
        \fi
        \\[2cm]
        
        \@cidade, \today.
        
        \vspace*{2cm}
        
        \singlespacing\underline{\@author} \\ 
        Nome do Aluno \\ [2cm]
        
        \singlespacing\underline{\@orientador} \\
        Nome do Orientador \\[2cm]
        
        \ifx\@coorientador\empty\else
            \singlespacing\underline{\@coorientador} \\
            Nome do Coorientador
        \fi
    \end{center}
    \clearpage
}
