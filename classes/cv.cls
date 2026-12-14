% =====================================================================
%  cv.cls — CV
%  \documentclass[<style>,<language>]{cv}
%     style   : modern (default) | minimal | resume | <any folder in styles/>
%     language: fr (default) | en
%     nophoto : hides the photo
% =====================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{cv}

\newcommand\cv@style{modern}
\newcommand\cv@lang{fr}
\newif\ifcv@nophoto
\DeclareOption{fr}{\renewcommand\cv@lang{fr}}
\DeclareOption{en}{\renewcommand\cv@lang{en}}
\DeclareOption{nophoto}{\cv@nophototrue}
% any other option = name of a folder in styles/
\DeclareOption*{\edef\cv@style{\CurrentOption}}
\ProcessOptions\relax

\LoadClass[10pt]{article}
\RequirePackage{cvcommon}
\ifcv@nophoto\cv@photofalse\fi

% Graphic style: colours and fonts, then the CV layout
\cv@usestyle{base}
\cv@usestyle{cv}

% Shared content
\input{data/identity.tex}
\input{data/background.tex}
\input{data/skills.tex}
\endinput
