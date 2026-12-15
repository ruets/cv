# CVs and cover letters in LaTeX

One set of content, two document classes (CV and cover letter), three graphic styles, two languages.
The CVs are built by GitHub Actions and published on GitHub Pages.

You are welcome to reuse this repository for your own CV: see
[Reusing this repository](#reusing-this-repository).

## Layout

```
.
├── classes/            LaTeX classes
│   ├── cv.cls              \documentclass[style,language]{cv}
│   ├── coverletter.cls     \documentclass[style,language]{coverletter}
│   └── cvcommon.sty        shared core: language, variables, icons, contact lines
├── styles/             One folder per graphic style
│   ├── modern/             dark banner, white cards (Roboto)
│   ├── minimal/            grey column on the left (Raleway + Noto Sans)
│   └── resume/             white background, uppercase headings (Source Sans 3)
│       ├── base.tex            colours and fonts
│       ├── cv.tex              CV layout
│       └── letter.tex          cover letter layout
├── data/               All the content, in French and English
│   ├── identity.tex        name, placeholder email/phone/city, contact lines, social networks, interests
│   ├── identity.private.tex  real email, phone and city (not versioned, see below)
│   ├── background.tex      education and experience lists
│   └── skills.tex          technical and soft skills, languages
├── documents/          The documents, grouped by type
│   ├── cv/                 cv, resume (EN), cv-minimal (non-engineering jobs)
│   └── letters/            cover letters
├── assets/
│   ├── fonts/              bundled fonts (nothing to install)
│   └── photos/
├── build/              generated PDFs (not versioned)
├── .github/workflows/  CI: builds the CVs, publishes them on GitHub Pages
├── latexmkrc
└── Makefile
```

## Building (latexmk)

Always run from the **project root**: that is where `latexmkrc` lives. It selects
XeLaTeX, adds `classes/` to the search path and sends the output to `build/`.

```
latexmk documents/cv/resume.tex              # one document -> build/resume.pdf
make                                          # every document
make letters                                  # one folder: cv or letters
make clean                                    # removes temporary files
make open DOC=documents/cv/resume.tex        # builds then opens the PDF
make open DOC=documents/cv                    # every CV (no DOC: every PDF)
```

## Live reload

```
latexmk -pvc documents/cv/resume.tex
# or: make watch DOC=documents/cv/resume.tex
```

latexmk opens the PDF, watches the document **and everything it loads**
(classes, styles, `data/`), and rebuilds on every save. Stop with `Ctrl+C`.
For the PDF to refresh on screen, use a viewer that reloads changed files:
Skim (macOS), SumatraPDF (Windows), Zathura, Evince or Okular (Linux).
Set it in `latexmkrc` (uncomment one of the `$pdf_previewer` lines).

**Overleaf**: select the XeLaTeX compiler and the main document;
the `latexmkrc` at the root is picked up automatically.

## Document variables

**Class, style and language** (first line):

```latex
\documentclass[modern,fr]{cv}            % modern | minimal | resume ; fr | en ; nophoto
\documentclass[resume,en]{coverletter}   % add "photo" to show the photo
```

**Header**, with `\cvset{...}`:

```latex
\cvset{
  title    = Développeur FullStack,
  photo    = photo.jpg,           % from assets/photos/ ; photowidth = 47.5mm
  contacts = {\cMail\cPhone\cWeb\cCity\cLicence},
  summary  = {Short pitch (CV only)},
}
```

Contact lines: `\cMail \cPhone \cWeb \cLicence \cCity`, or
`\contact{\icHome}{Text}` with the icons `\icMail \icPhone \icPhoneSq \icHome \icWeb \icLicence \icGithub \icLinkedin`
(defined in `classes/cvcommon.sty`, where new ones are added).

## CV: picking blocks

Each section of `data/` is a ready-made list: a CV only calls it.

```latex
\cvsection{Expériences professionnelles}
\begin{cvblock}
  \Experiences
\end{cvblock}
\cvsection{Diplômes et Formations}
\begin{cvblock}
  \Education
\end{cvblock}
\cvsidebar                 % switches to the secondary column
```

| File              | Blocks                                                                                                                                                  |
| ----------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `background.tex`  | `\Education` `\Experiences` (IT jobs) `\Experiences[full]` (+ other jobs) `\ExperiencesNonInfo` (other jobs only) `\ExpBenevole` |
| `skills.tex`      | `\Skills` `\SoftSkills` `\SoftSkills[retail]` (customer relations instead of curiosity) `\Langs` |
| `identity.tex`    | `\Socials` `\Interests` (plus the contact lines above) |

Each experience has a single version, used by every CV. Their dates and
durations are computed: each block is written as
`\cvexp{2023/08}{2024/08}{Position}{Organisation}{Place}{details}` (dates as
`YYYY/MM`, end left empty for an ongoing position, counted up to today), which
prints "D'août 2023 à août 2024" and the duration "1 an 1 mois" (shown by the
resume style). Durations are counted in whole months: 2025/03 to 2025/05 is 3 months.
Education uses `\cvexp*{…}`, the same without the duration. A date can also be a
year alone (`\cvexp*{2024}{}{Homelab}…` prints "Since 2024").

Anything used by a single document can be written inline:
`\cventry[duration]{Position}{Dates}{Organisation}{Place}{details}`, `\cvskill{Category}{Items}`, `\cvtag{Text}`.

## Cover letter: variables

```latex
\cvset{
  recipient = {Company\\Address\\Postcode City},
  place     = Bourgoin-Jallieu,          % today's date is added (set date = ... to fix it)
  subject   = Application for ...,
  reference = ...,                       % optional
  opening   = Dear Sir or Madam,         % defaults depend on the language
  closing   = Yours faithfully,          % same
}
\begin{document}
\begin{letter}
The body of the letter, in paragraphs.
\end{letter}
\end{document}
```

## Adding content

In the right file of `data/`, with `\tr{French}{English}`:

```latex
\newcommand\ExpCERN{\cvexp{2027/06}{2027/09}
  {Summer Student}
  {CERN}{\tr{Genève}{Geneva}}
  {\begin{itemize}\item ...\end{itemize}}}
```

For a block that needs two versions, declare it with `\newcvitem` and use
`\ifvariant{name}{text for [name]}{default text}` inside; it is then called as
`\ExpCERN` or `\ExpCERN[name]`.

## Adding a style

Copy a folder of `styles/` (for instance `styles/resume` to `styles/mystyle`),
edit it, then use it straight away: `\documentclass[mystyle,fr]{cv}`.

## Private files

Any file under `documents/` whose name contains `private` is ignored by git
(see `.gitignore`): use it for what must not be public, such as an actual
application (`documents/letters/lettre-cern.private.tex`).

The real email, phone, city and website live in `data/identity.private.tex`, which overrides the
placeholders of `data/identity.tex` and is ignored by git too:

```latex
\renewcommand\Email{you@example.com}
\renewcommand\Phone{\tr{06 12 34 56 78}{+33 6 12 34 56 78}}
\renewcommand\City{\tr{Lyon}{Lyon}}
\renewcommand\Website{example.com}
```

Without this file, the documents compile with the placeholders.

## CI and GitHub Pages

`.github/workflows/cv.yml` builds the CVs (`documents/cv/*.tex`, not the letters)
on every push to `main`, once a month (to keep ongoing durations up to date) and
on demand, then publishes the PDFs on GitHub Pages:
`https://<user>.github.io/<repository>/cv.pdf`.

One-time setup on GitHub:

1. **Settings > Pages > Source**: GitHub Actions.
2. **Settings > Secrets and variables > Actions**: add a repository secret
   `CV_IDENTITY_PRIVATE` containing the whole of `data/identity.private.tex`.
   Without it, the published PDFs use the placeholders.

## Reusing this repository

The code (classes, styles, build, CI) is under the MIT licence: fork it and use
it for your own CV. The content is mine, so replace it:

- `data/`: your identity, experiences, education, skills…
- `data/identity.private.tex` and the `CV_IDENTITY_PRIVATE` secret: your contact details;
- `assets/photos/photo.jpg`: your photo (or the `nophoto` class option);
- `documents/`: your own documents.

The bundled fonts keep their own licences: Font Awesome Free (SIL OFL 1.1) and
Google Fonts (Roboto, Noto Sans, Raleway, Source Sans 3: SIL OFL 1.1 or Apache 2.0).
