\version "2.24.0"
\header {
        title = "Svorně vpřed"
        composer = "Karel Hába"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 56–57; jen melodie (1. hlas), ostatní hlasy vynechány.
% V druhé části zpívají nižší hlasy proti melodii ozvěnu „přidej se k nám, nezůstaň sám“ (vynechána).

melody = \relative c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Pochodem" 4=116
        \autoBeamOff \set melismaBusyProperties = #'()
  r4 e8 e g e r4 | e8 fis g a b4 g | c4 b a g | fis4 e d r |
  e8 fis g a b4 g | b8 a b c d4 g, | e'4 d c b8[( a]) | b4 a g8 g g g \bar "||"
  \key c \major
  a2 r8 a a a | b2 r8 b b b | c4 g f e | d4 r r g8 g |
  a2 r8 a a a | b2 r8 b b b | d4 g, a b | c2 r8 g g g |
  a2 r8 a a a | b2 r8 b b b | c4 g f e | d4 r r g8 g |
  a2 r8 a a a | b2 r8 b b b | d4 g, a b | c2. r4 \bar "|."
}

text = \lyricmode {
Ne -- jsme sa -- mi, ti -- sí -- ce jdou s_ná -- mi,
spo -- leč -- ně chcem pra -- co -- vat,
ve -- se -- le si zpí -- vat, pra -- cí svět do -- bý -- vat,
re -- pu -- bli -- ku bu -- do -- vat.
Při -- dej se k_nám, ne -- zů -- staň sám,
chce -- me si vši -- chni po -- má -- hat,
ne -- buď sám, při -- dej se k_nám,
my chce -- me v_jed -- nom ši -- ku stát.
Při -- dej se k_nám, ne -- zů -- staň sám,
chce -- me si vši -- chni po -- má -- hat,
ne -- buď sám, při -- dej se k_nám,
my chce -- me v_jed -- nom ši -- ku stát.
}

accompaniment = \chordmode {
  s4 c e2:m | c2 b4 e:m | a4:m e a:m a:7 | d4 a d2 |
  c2 b4 e:m | e4:m c b:m e:m | c4 g:6 a:m a:m6 | g4 d:7 g4. g8:7 |
  a1:m | g2:7 g4.:7 g8:aug | c2 f | g2. g4:7 |
  a1:m | g2:7 g4.:7 e8:m | g2:7 f4 g:7 | c2 c8 g:7 g:7 g:aug |
  a1:m | g2:7 g4.:7 g8:aug | c2 f | g2. g4:7 |
  a1:m | g2:7 g4.:7 e8:m | g2:7 f4 g:7 | c1 |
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
