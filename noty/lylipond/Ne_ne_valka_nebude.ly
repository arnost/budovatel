\version "2.24.0"
\header {
        title = "Ne, ne, válka nebude!"
        composer = "Václav Bláha"
        poet = "Václav Bláha"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 36–37. Jen melodie (1. hlas, v sazbě často pod
% ostatními hlasy); čtyřtaktová akordická předehra a basové běhy v mezihrách vynechány,
% trubkový signál před refrénem ponechán.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key f \major \tempo "Živě" 4=126
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
  \repeat volta 2 {
    c4 d | e4 f | g8 f e f | a4 a | d4 e |
    fis4 g | a8 g fis g | bes4 bes | e4 f | g4 a |
    bes4 a | bes4 bes8 c' | d'4 bes8 a | g4 f | e4. c''16[^"Trp." c''] |
    c''8[ c'' c'' c''] \bar "||"
    c4^"Refrén" f | g4 a | c'8 c' bes bes | e4 r |
    c'8 c' bes bes | a8 a g g | f8 f e e | d8 d des des |
    c4 f | g4 a | c'8 c' bes bes | e4 r |
    c'8 c' bes bes | a8 a g g | f4 r | r2 |
    bes4 d' | c'4 bes | a8 g a bes | c'4 a |
    f4 a | g4 f | e8 d e f | g4 g |
    a4 f | g4 a | bes8 bes c' c' | d'4. r8 |
    e'4 d'8 c' | bes8 bes a g | f2~ |
  }
  \alternative {
    { f8 r r4 | }
    { f8\fermata r r4 \bar "|." }
  }
}

text = \lyricmode {
\set stanza = "1."
Ne -- jsou do -- sud za -- ce -- le -- né rá -- ny,
os -- nu -- jí se za -- se no -- vé plá -- ny,
zno -- vu má být ce -- lý svět za -- vle -- čen do hrů -- zy a běd.
\skip 1 \skip 1 \skip 1 \skip 1 \skip 1 \skip 1
Ne, ne, ne, ne, vál -- ka ne -- bu -- de;
ne -- pů -- jde to jen tak leh -- ce, ce -- lý svět jí pře -- ce ne -- chce,
ne, ne, ne, ne, ří -- ká ka -- ždý z~nás,
my ne -- má -- me na vál -- ku dnes čas.
Chce -- me pra -- cí do -- být lep -- ších ča -- sů;
kdo chce vál -- ku, ten ať s~ní jde k~ďá -- su,
ne, ne, ne, ne, vál -- ka ne -- smí být,
my chce -- me ja -- ko li -- dé žít!
}

textB = \lyricmode {
\set stanza = "2."
Ne -- sta -- čí už mo -- ci -- pá -- nů hla -- sy,
roz -- ho -- du -- jí pra -- cu -- jí -- cí ma -- sy,
kte -- ré ma -- jí vel -- ký cíl, svě -- tu dát jed -- nou pro vždy mír.
}

accompaniment = \chordmode {
  \repeat volta 2 {
    f2 | a4:m f | f2 | f2 | g2:m |
    d4 g:m | g2:m | g2:m | c4:7 bes | c4:7 c:dim |
    c4:7 c:dim | c2:7 | bes4:6 d:m | g4:m g:7 | c2 |
    c2 |
    f2 | f2 | c4 c:9 | c4:9 c |
    c4 bes | a4:m c:7 | f4 c:7 | g4:m g:dim |
    f2 | f2 | c4 c:9 | c4:9 c |
    c4 bes | a4:m c:7 | f2 | f2:7 |
    bes2 | f4 bes | f8 c:7 f c:7 | f4 a:aug |
    d2:m | g4 g:7 | c4. g8:7 | c4:7 c:aug |
    f2 | c4:7 f:7 | bes4 f | bes2 |
    c2:7 | c4:9 a8:m c:7 | f2 |
  }
  \alternative {
    { f2 | }
    { f2 }
  }
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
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
