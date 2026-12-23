\version "2.24.0"
\header {
        title = "Sportem k práci!"
        composer = "Jan Kapr"
        poet = "Jiří Kafka"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 110–111. Vynechána klavírní předehra (3 takty) a mezihra
% (4 takty) před opakováním závěru refrénu. V t. 2, 6 a 12 má tisk pod horním hlasem delší variantu
% (držená nota přes takt), zde horní hlas. Akordová značka „A(6)“ v t. 8 podle tisku.
% Tisk neuvádí vztah temp při změně taktu 6/8 – 2/4, zde stejná osmina.

melody = \fixed c' {
        \clef treble
        \time 6/8 \key bes \major \tempo "Rázně, pochodově" 4.=104
        \autoBeamOff
  \partial 8 f8 |
  bes4 bes8 c'4 c'8 | f4 r8 r4 f8 | d'4. bes4.-- | a4 g8 fis4 g8 | a4. d4. | R2. |
  g8 g g \tuplet 2/3 { a8 a } | bes4 g8 a4 bes8 | c'4. g4. | a4 bes8 c'4 d'8 | c'2. | f4 r8 r4. |
  f4. f'4.~ | f'4. d'8 r f' | es'4. c'4.~ | c'4. g8 r4 | f4. es'4.~ | es'4. c'8 r es' | d'2. | bes8 r4 r4. \bar "||"
  \time 2/4
  g4 g8 a | bes8 c' bes r | r8 f bes c' | d'4 b8 r \bar "||"
  \time 6/8
  g4. c'4 d'8 | es'4-> d'8 c'4.~ | c'8 r g-. bes4-- d'8-. | c'2.-> | bes8-. r4 r4. \bar "||"
  \time 2/4
  g4 g8 a | bes8-. c'-. bes-. r | r8 f bes c' | d'4 b8 r \bar "||"
  \time 6/8
  g4. c'4 d'8 | es'4-> d'8 c'4.~ | c'8 r g-. bes4-- d'8-. | c'2.-> | bes8-. r4 r4. \bar "|."
}

text = \lyricmode {
My má -- me zdra -- vou krev a spor -- tem zo -- ce -- le -- né sva -- ly,
nám dě -- lá ra -- dost žít, jak jsme si vši -- chni, vši -- chni dá -- vno přá -- li.
V~to -- vár -- ně i na hři -- šti mě -- ří -- me své sí -- ly,
sou -- tě -- ží ve spor -- tu, sou -- tě -- ží v~prá -- ci,
krá -- čí -- me k~ví -- těz -- ství, k~vel -- ké -- mu cí -- li.
Sou -- tě -- ží ve spor -- tu, sou -- tě -- ží v~prá -- ci,
krá -- čí -- me k~ví -- těz -- ství, k~vel -- ké -- mu cí -- li.
}

accompaniment = \chordmode {
  \partial 8 f8:7
  bes4. c:m f2. bes es:dim7 d:7 d:7
  g2.:m g4.:m a:6 c2.:m c:m f:7 f:7
  bes2. g:7 c:m c:m f:7 f:7 bes bes
  es2 es:7 bes4 bes:7 g2:7
  c2.:m c:m c4.:m c:7 f f:7 bes2.
  es2 es:7 bes4 bes:7 g2:7
  c2.:m c:m c4.:m c:7 f f:7 bes2.
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \accompaniment
          \new Voice { \melody }
        >>
        \midi { }
}
