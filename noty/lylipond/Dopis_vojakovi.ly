\version "2.24.0"
\header {
        title = "Dopis vojákovi"
        composer = "Radim Drejsl"
        poet = "Miroslav Kroh"
}

melody = {
        \clef treble
        \time 4/4 \key a \major \tempo "Mírně rychle" 4=112
\repeat volta 4 {
e''8 e''8 a'4 gis'8 gis'8 fis'8 fis'8 | e'4 r4 r2 |
dis'8 e'8 a'8 b'8 cis''4 fis''4 | e''1 |
e''4 cis''4 b'8 b'8 a'8 a'8 | d''4 b'4 a'4 gis'8 gis'8 |
cis''8 cis''8 a'4 gis'8 fis'8 fis'8 dis''8 | cis''2( b'2) |
e''4^"Sbor" cis''4 b'8 b'8 a'8 a'8 |
\alternative {
  \volta 1,2,3 {
    d''4 b'4 a'8 a'8 gis'8 gis'8 | cis''4 a'8 a'8 gis'8 fis'8 gis'8 dis''8 |
    cis''2 r2
  }
  \volta 4 {
    e''4 d''4 c''8 c''8 b'8 b'8 | cis''8 cis''8 a'4 b'8 b'8 a'8 gis'8 |
    a'1~ | a'4 r4 r2 \bar "|."
  }
}
}
}

textA = \lyricmode {
\set stanza = "1."
Dnes -- ka vám, chla -- pci na voj -- ně, po -- zdra -- ve -- ní po -- sí -- lám,
do hor, do ú -- do -- lí, až půj -- du v_po -- li,
ať le -- tí ja -- ko ví -- tr k_nám,
do hor, do ú -- do -- lí, až půj -- de -- me v_po -- li,
ať le -- tí ja -- ko ví -- tr k_nám.
}

textD = \lyricmode {
\repeat unfold 54 { _ }
\set stanza = "4."
srd -- cem, myš -- len -- ka -- mi, kaž -- dý z_nás vše -- cky vás má rád.
}

accompaniment = \chordmode {
\repeat volta 4 {
a2 cis4:m b4:m | a2. e4:7 | a2 fis2:m | e2 cis4:m e4:7 |
a1 | b2:m cis2:7 | fis2:m gis2:7 | cis2. e4:7 |
a1 |
\alternative {
  \volta 1,2,3 { b2:m cis2:7 | fis2.:m gis4:7 | cis2. e4:7 }
  \volta 4 { b2:m d2:m | a2. e4:7 | a1 | a1 }
}
}
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \textA
          \new Lyrics \lyricsto "one" \textD
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \accompaniment
          \new Voice { \melody }
        >>
        \midi { \tempo 4=112 }
}
