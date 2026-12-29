\version "2.24.0"
\header {
        title = "Píseň o Kim Ir-Senovi"
        composer = "Kim Ven-Kjun"
        poet = "Li Čan, český text J. Urban"
        arranger = "upravil J. Kapr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 103–104. Tisk je klavírní úprava; zde jen horní
% (melodický) hlas. Instrumentální úvod a mezihra („podle původního zápisu“) a ozvěny nižšího hlasu
% v závorkách („v dál cesty jdou“, „krví dmou“, „reku náš“) vynechány.

melody = \relative c'' {
        \clef treble
        \time 4/4 \key c \major \tempo "Mírně rychle" 4=104
        \mark \markup { \musicglyph "scripts.segno" }
        \repeat volta 3 {
          g2 e8.( f16) g4 | c4 e,8.( f16) g4 g | e'2 d4 c | g2 r2 |
          a4. b8 c4 a | g4( a8.) a16 g2 | c4. a8 g4 d8.( e16) | c2 r2 |
          d4 d8. c16 d8. e16 g8. a16 | g8. g16 e'8. e16 d2 |
          g,4 e'8. d16 c8. c16 b8. a16 | g8. g16 a8. a16 g4 e8.( f16) |
          g2~ g8 c b a | g4( e8) f g4 g | c2 b4 c | d2 r4 e8.( d16) |
          c4. b8 a4 c | g4 e8.( f16) g4 a | g2 d'4 e |
        }
        \alternative {
          \volta 1,3 { c2. r4 \mark \markup { \italic "Fine" } }
          \volta 2 { c2 r2 \mark \markup { \small "D. S. al Fine" } }
        }
        \bar "|."
}

text = \lyricmode {
Rdí se krev v~Tjan -- Pjak -- San, kde v~dál ce -- sty jdou.
Prou -- dy ře -- ky Am -- Nok -- Kan též se kr -- ví dmou.
Ten, je -- hož zří -- me v~če -- le vla -- sti své teď stát,
nám ru -- dou sto -- pou na -- vždy v~srd -- ci bu -- de plát.
Ó, dlou -- ho če -- kal ná -- rod, re -- ku náš, o -- nen den,
než ří -- ci směl, že nad ním věr -- ně bdí Kim Ir -- Sen.
Sen.
}

textII = \lyricmode {
Sníh vá -- nic man -- džu -- ských by nám u -- měl říct,
stí -- ny no -- cí, nám kdy vál ví -- tr o -- stře v~líc,
kdo bý -- val par -- ty -- zá -- nů vůd -- cem u -- dat -- ným,
vlast ko -- ho mů -- že zvá -- ti věr -- ným sy -- nem svým.
}

accompaniment = \chordmode {
        \repeat volta 3 {
          c1 | a2:m e:m | c2 d:7 | g1 |
          f2. b4:7 | c4 f c2 | d2:m g:7 | c1:6 |
          d2.:m e4:m | c2 d | e2:m a4:m d:m | g4 f g2 |
          c1 | c1 | a2:m e4:7 a:m | d2.:m g4:7 |
          c2 f | c2. f4 | g2 g:7 |
        }
        \alternative {
          \volta 1,3 { c1 }
          \volta 2 { c1 }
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
          \new Lyrics \lyricsto "one" \textII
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
