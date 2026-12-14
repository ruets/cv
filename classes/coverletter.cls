% =====================================================================
%  coverletter.cls — cover letter matching the CV
%  \documentclass[<style>,<language>]{coverletter}
%     style   : modern (default) | minimal | resume | <any folder in styles/>
%     language: fr (default) | en
%     photo   : shows the photo (hidden by default)
% =====================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{coverletter}

\newcommand\cv@style{modern}
\newcommand\cv@lang{fr}
\newif\ifcv@withphoto
\DeclareOption{fr}{\renewcommand\cv@lang{fr}}
\DeclareOption{en}{\renewcommand\cv@lang{en}}
\DeclareOption{photo}{\cv@withphototrue}
% any other option = name of a folder in styles/
\DeclareOption*{\edef\cv@style{\CurrentOption}}
\ProcessOptions\relax

\LoadClass[10pt]{article}
\RequirePackage{cvcommon}
\ifcv@withphoto\else\cv@photofalse\fi

\cv@usestyle{base}
\cv@usestyle{letter}

\input{data/identity.tex}

% Default salutations, depending on the language
\cvset{
  opening   = \tr{Madame, Monsieur,}{Dear Sir or Madam,},
  closing   = \tr{Je vous prie d'agréer, Madame, Monsieur, l'expression de
                  mes salutations distinguées.}{Yours faithfully,},
  signature = \cv@firstname\ \cv@lastname,
}

% ---------------------------------------------------------------------
%  Blocks shared by all styles. Each style defines the letter
%  environment (its layout) and calls:
%    \cv@letterhead : recipient, place and date, subject, opening
%    \cv@letterfoot : closing, signature
% ---------------------------------------------------------------------
\newlength\cvrecipientwidth \setlength\cvrecipientwidth{72mm}
\newcommand\cv@letterhead{%
  \ifdefempty{\cv@recipient}{}{%
    \hfill\begin{minipage}[t]{\cvrecipientwidth}\raggedright
      \cv@recipient\end{minipage}\par\vspace{8mm}}%
  {\hfill\ifdefempty{\cv@place}{}{\cv@place, }\tr{le }{}\cv@date\par}%
  \vspace{8mm}%
  \ifdefempty{\cv@subject}{}{%
    {\bfseries\tr{Objet : }{Subject: }\cv@subject\par}}%
  \ifdefempty{\cv@reference}{}{%
    {\tr{Référence : }{Reference: }\cv@reference\par}}%
  \vspace{6mm}%
  \cv@opening\par\vspace{3mm}%
  \begingroup\setlength\parskip{2.6mm}\justifying@}
\newcommand\cv@letterfoot{%
  \par\endgroup\vspace{2.6mm}%
  \cv@closing\par\vspace{10mm}%
  \hfill\begin{minipage}[t]{\cvrecipientwidth}\raggedright
    \cv@signature\end{minipage}\par}
\newcommand\justifying@{\rightskip=0pt\relax\parfillskip=0pt plus 1fil\relax}
\endinput
