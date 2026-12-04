\version "2.24.0"
\header {
        title = "Ukolébavka"
        composer = "Radim Drejsl"
        poet = "Miloslav Zachata"
}

melody =  \fixed c' {
        \clef treble
        \time 2/2 \key d \major \tempo "Volně" 4=80
d'2^"Alt sólo" a | d' a | g4 fis g e | a2 a | b fis | a e | d4 r r2
\repeat volta 2 {
  a4 a d' d' | a2.( g8 fis) | e4 e g g | e r r2 |
  g2 \tuplet 3/2 { b4 b g } | b, cis d e | fis1 | fis4 r r2 |
  g4 g d' d' | g2.( fis4) | e e b b | e2.( d4) | cis cis d e |
}
\alternative {
  { d2 cis | fis1 | fis4 r r2 |
    g4 g d' d' | g2.( fis4) | e e b b | e2.( d4) | cis cis d e |
    d2 cis | d1 | d4 r r2 | }
  { d4 cis2 a,4 | d1~ | d2 d4 r | d2( a,) \bar "|." }
}
}

text = \lyricmode {
Ha -- jej, ti -- še, pi -- o -- nýr -- ko ma -- lá, kra -- jem pa -- dá noc.
\set stanza = "1."
Slu -- níč -- ko šlo spát, __ u -- snul vel -- ký sad,
spí ko -- čič -- ka, co si s_te -- bou hrá -- la.
Spin -- kej, dcer -- ko má, __ tma ta ne -- ní zlá, __
proč -- pak by ses no -- ci bá -- la,
spin -- kej, dcer -- ko má, __ tma ta ne -- ní zlá, __
proč -- pak by ses no -- ci bá -- la.
}

textB = \lyricmode {
\repeat unfold 15 { \skip 1 }
\set stanza = "2."
U -- snul jas -- ný den, __ v_dál -- ce za le -- sem
u -- sí -- ná už po -- tů -- ček i vá -- nek.
Spin -- kej, syn -- ku můj, __ už se ne -- stra -- chuj, __
bu -- du hlí -- dat
\repeat unfold 22 { \skip 1 }
tvůj něž -- ný spá -- nek. hm
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \melody }
        >>
        \midi { }
}
