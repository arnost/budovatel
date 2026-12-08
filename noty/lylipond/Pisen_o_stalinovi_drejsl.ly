\version "2.24.0"
\header {
        title = "Píseň o Stalinovi"
        composer = "Radim Drejsl"
        poet = "Miroslav Kroh"
}

% dvojhlas jen v zápisu, v MIDI jen jeden (melodický) tón
dv = #(define-music-function (ch top) (ly:music? ly:music?)
  #{ \tag #'layout { #ch } \tag #'midi { #top } #})

melody = \fixed c' {
        \clef treble
        \numericTimeSignature \time 4/4 \key des \major \tempo "Slavnostně v pohybu" 4=96
\repeat volta 3 {
  aes2 aes | r4 aes8 ges bes8. aes16 ges8 ees | des2 bes | r4 des'8 c' ees' des' c' bes |
  aes4 f2 bes4 | ges4 ees2 aes4 | des4 r r2 | R1 |
  aes2 aes | r4 aes8 ges bes aes ges ees | des2 ees' | r4 des'8 c' ees' des' c' bes |
  aes4 f r bes | ges2 \dv <ges ees'>4 ees'4 \dv <aes f'>4 f'4 |
}
\alternative {
  \volta 1,2 {
    des'2 r2 | R1 \bar "||"
    \key f \major
    c'8 d' c'4 f' a | c'4 bes2 c'4 |
    \tag #'layout {
      << { \voiceTwo g4 f d c }
         \new Voice { \voiceOne a4^\markup { \small "1. proud, 2. květ" } r r2 } >> \oneVoice
    }
    \tag #'midi { g4 f d c } |
    a4 g2 a4 | f4 a d' d | a4 g2 a4 | fis4 d d' b \bar "||"
    \key d \major
    a4 g2 a4 | fis4 d d' b | a4 g2 a4 |
    \time 5/4 fis4 d \tuplet 4/3 { \dv <a fis'>4 fis'4 \dv <a e'>4 e'4 \dv <fis d'>4 d'4 \dv <d fis>4 fis4 } |
    \time 4/4 a4 g2 a4 | fis4 d d' b | a2 g4 a | b4 a2. | R1
    \key des \major
  }
  \volta 3 {
    des'1~^"Coda (po třetí)" | des'1~ | des'2 r2 | R1 |
    cis'2^\markup { \dynamic p } cis' | gis4 a b2 | aes1~ | aes2. r4 |
    cis'2^\markup { \dynamic f } cis'4 cis' | d'4 cis' a b | des'1~ | des'2. r4 |
    des'1 | c'2 ees' | des'1~ | des'1~ | des'1~ | des'2. r4 | R1 | des'1 | R1 \bar "|."
  }
}
}

text = \lyricmode {
\set stanza = "1."
Sta -- lin, to je jmé -- no lid -- ské slá -- vy,
to je jmé -- no, kte -- rým zdra -- víš den na ú -- svi -- tu,
Sta -- lin, na -- dě -- je a moc -- ná ví -- ra,
ví -- těz -- ství a vel -- ká sí -- la v~tom jmé -- ně nám zní.
V~do -- li -- nách vla -- sti u -- bí -- há, u -- bí -- há proud,
zní v~pí -- sni e -- lek -- trá -- ren, za -- zní -- vá nad pře -- hra -- dou,
v~prá -- ci jdou mu -- ži, že -- ny s~ú -- smě -- vem jas -- ně roz -- zá -- ře -- ným,
li -- dé to no -- vé slá -- vy Sta -- li -- na zdra -- ví.
}

textB = \lyricmode {
\set stanza = "2."
Sta -- lin, to je jmé -- no hr -- dé sí -- ly,
s~ním jsme slav -- ně zví -- tě -- zi -- li vždy v~kaž -- dém bo -- ji,
Sta -- lin, jas -- né svět -- lo lid -- stvím pla -- ne,
ho -- řet ni -- kdy ne -- pře -- sta -- ne, vždyť Sta -- lin je mír.
Až z~lid -- ské prá -- ce roz -- kve -- te, roz -- kve -- te květ,
vy -- prá -- vět bu -- dem dě -- tem nad prv -- ním jar -- ním kvě -- tem,
kdo nás ved, dal nám sí -- ly, kdo nás ved, s~kým jsme zví -- tě -- zi -- li,
ře -- kne pi -- o -- nýr ma -- lý s~ú -- smě -- vem: Sta -- lin:
}

textC = \lyricmode {
\set stanza = "3."
Sta -- lin, jmé -- no bo -- jov -- ní -- ka za mír,
bu -- de žít na vě -- ky s~ná -- mi a zní nám jak zvon.
Sta -- lin, jas -- né svět -- lo lid -- stvu pla -- ne,
ho -- řet ni -- kdy ne -- pře -- sta -- ne, vždyť Sta -- lin je
\repeat unfold 55 { \skip 1 }
mír. Buď zdráv, Sta -- li -- ne náš.
Buď ješ -- tě dlou -- ho, dlou -- ho zdráv Sta -- li -- ne náš, náš.
}

accompaniment = \chordmode {
\repeat volta 3 {
  des1 | aes:7 | des2 bes:m | ges2 bes:dim |
  des1 | ees2.:m aes4:7 | des1 | des |
  des1 | aes:7 | ges2 ees:m | bes2:m bes:dim |
  des1 | ees2:m aes:7 |
}
\alternative {
  \volta 1,2 {
    des1 | des |
    f1 | bes2 c:7 | f1 |
    g2:m a:7 | d1:m | g2:m a:7 | d1 |
    a1:7 | d | a:7 | d4*5 | a1:7 | d | a:7 | d | ees2:dim aes:7 |
  }
  \volta 3 {
    des1 | des | des | des |
    d1 | d | des | des |
    d1 | d | ges | ges |
    ees1:m | aes:7 | des | des | des | des | ges2:m ces:7 | des1 | des |
  }
}
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
          \new Lyrics \lyricsto "one" \textC
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \accompaniment
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
