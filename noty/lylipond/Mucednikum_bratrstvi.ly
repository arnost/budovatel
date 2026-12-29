\version "2.24.0"
\header {
        title = "Mučedníkům bratrství"
        composer = "Dhora Leka"
        poet = "Andrea Varfi, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 408–409. Repetice podle tisku:
% sloka končí repetiční značkou bez začátku (opakuje se od začátku), refrén má repetici celou.

melody = {
        \clef treble
        \time 2/4 \key f \major \tempo "Volným pochodem" 4=96
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy tieMelismaBusy)
        \repeat volta 2 {
          a'4 f'8. e'16 | d'4 d'8 e'8 | f'8. e'16 g'8. f'16 | d'2 |
          bes'4 c''8. c''16 | d''4 c''8. bes'16 | d''8. d''16 c''8 bes'8 |
          a'4 a'8 \breathe a'8 | f''4 e''8. d''16 | cis''8. d''16 e''8. e''16 |
          d''8. cis''16 d''8.\fermata bes'16 | bes'8. bes'16 bes'8. bes'16 |
          a'4 a'8 \breathe a'8 | f''8. f''16 e''8. cis''16 | d''4( d''8) r8 |
        }
        \repeat volta 2 {
          \mark \markup { \italic "Refrén" }
          a'2 | \tuplet 3/2 { g'8[( f'8]) e'8 } \tuplet 3/2 { d'8[( cis'8]) e'8 } | a4 r4 |
          a'2 | \tuplet 3/2 { g'8[( f'8]) e'8 } \tuplet 3/2 { d'8[( cis'8]) e'8 } | a2 |
          r4 d'8. d'16 | e'4 f'8. g'16 | a'2~ | a'8 r8 e'4 | f'4. e'8 | d'4 cis'4 | d'2 |
        }
        \bar "|."
}

text = \lyricmode {
Když bar -- bar -- ské zá -- ští noc tak hlu -- bo -- ká
stín vrh -- la na kaž -- dý ná -- rod na Bal -- ká -- ně,
ty, Vuk -- mi -- ro -- vi -- či, sy -- nu děl -- ní -- ka,
za ná -- ro -- dy ses bil, za Bal -- kán a rod -- né strá -- ně.
O, vůd -- _ ce děl -- _ ní -- ků, tys pa -- _ dl s~Ra -- _ mi -- zem
v~bo -- ji za svo -- bo -- du a za svou rod -- nou zem.
}

accompaniment = \chordmode {
        \repeat volta 2 {
          d2:m | d2:m | d4:m g4:m | d2:m |
          g2:m | g2:m | g2:m |
          d2:m | d2:m | a2:7 |
          d4:m g4:m | g2:m |
          d2:m | d4:m a4:7 | d2:m |
        }
        \repeat volta 2 {
          d2:m | d4:m a4:7 | a2:7 |
          d2:m | d4:m a4:7 | a2:7 |
          d2:m | a2:7 | d2:m | d2:m | d2:m | a2:7 | d2:m |
        }
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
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
