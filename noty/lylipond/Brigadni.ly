\version "2.24.0"
\header {
        title = "Brigádní"
        subtitle = "Píseň ze soutěže ROH"
        composer = "Alois Hába"
        poet = "Alois Hába"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 53; jen melodie (1. hlas), ostatní hlasy vynechány.

melody = \relative c' {
        \clef treble
        \time 2/4 \key d \major \tempo "Živě a vzletně" 4=120
        \autoBeamOff
  d4 d8 cis | e4 d | \breathe fis4 e | g4 fis |
  a8 a a g | fis4 e | b'4-> a | a4 a |
  fis8 fis e d | fis4 a | b8-> a a fis | e4 r |
  fis8 fis fis g | a8 a b cis | d8-> a g e | d4 r \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Pul -- su -- je ze -- mě, stro -- je du -- ní,
vy -- chá -- zí -- me z_no -- ci na vý -- slu -- ní.
Kdo se cí -- tíš sta -- rý, s_ná -- mi o -- mlád -- ni,
za -- zpí -- vej si do po -- cho -- du na -- ši bri -- gád -- ní.
}

textII = \lyricmode {
\set stanza = "2."
Z_to -- vá -- ren, z_dí -- len, z_do -- lů, z_hu -- tí
vze -- _ šlo to vel -- ké roz -- hod -- nu -- tí.
Pro vše -- chny chcem bý -- ti v_prá -- ci pří -- klad -- ní.
Zpí -- vej s_ná -- mi do po -- cho -- du na -- ši bri -- gád -- ní.
}

textIII = \lyricmode {
\set stanza = "3."
Za smě -- nou smě -- na spě -- chá, kva -- pí,
vy -- _ ma -- zat bí -- du z_lid -- ské ma -- py.
Tou -- ho, bý -- ti prv -- ní, všu -- de za -- vlád -- ni!
Zpí -- vej s_ná -- mi do po -- cho -- du na -- ši bri -- gád -- ní.
}

accompaniment = \chordmode {
  d2 | d2 | d2 | d2 |
  d2 | d4 e:7 | a2 | a2:7 |
  d2 | d2 | d4. e8:7 | a2 |
  d2 | d2 | d4 a:7 | d2 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textII
          \new Lyrics \lyricsto "one" \textIII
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
