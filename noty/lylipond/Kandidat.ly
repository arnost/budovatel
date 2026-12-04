\version "2.24.0"
\header {
        title = "Kandidát"
        composer = "Radim Drejsl"
        poet = "Miroslav Kroh"
}

melody =  \fixed c' {
        \clef treble
        \time 2/4 \key bes \major \tempo "V tempu polky" 4=138
\repeat volta 4 {
  d'8.^"Sólo" bes16 es'8 c' | a f bes4 |
  \tag #'layout {
    << { \voiceTwo c8 \tuplet 3/2 { d es f } g }
       \new Voice = "v1" { \autoBeamOff \voiceOne es8 es f g } >> \oneVoice
  }
  \tag #'midi { es8 es f g } |
  f4 r | g8 es bes r16 g | f8 d bes4 | c'8 c' bes16 a g a | bes4 r |
}
\alternative {
  { r8^"Sbor" c'16 c' c'4 | r8 c'16 c' c'4 | c'8 c' c'16 c' c' c' | c'4 r | }
  { r8^"Sbor" c'16 c' c'4 | c'8 c' c'16 c' c' c' | c'4 r | }
  { a8^"Sbor" f g16 f e g | f4 r | }
  { c'8^"Sbor" c'16 c' c'8 r | c'16 c'8 c'16 c'8 r | g8 g e c | a16 f f f r4 \bar "||" }
}
d'8^"Sólo" bes es' c' | a f bes4 | \tuplet 3/2 { c8 d es } f es16 g | f4 r |
g8 es bes g | f16 d8. bes8 r16 bes | c'8 c' bes16 a g a | bes4 r \bar "||"
es'8^"Sbor" g' c' r | d'8 f' bes4 | c'8 c' bes16 a a a | bes4 r |
c'8 c'16 c' c'8 r | c'16 c'8 c'16 c'8 r | g8 g e c | a16 f f f r4 \bar "||"
d'8^"Sólo" bes es'8. c'16 | a8 f bes r | \tuplet 3/2 { c8 d es } f g | f4 r8 f |
g8 es bes8. g16 | f8 d bes4 | c'8 c' \caesura bes16 a g a | bes4 r4^\markup { \italic "Sbor: (juj!)" }
\tempo "Rychleji" 4=160
\repeat volta 3 {
  d'8^"Sbor" bes es' c' | a f bes4 | es8 es f g | f4 r8 \parenthesize f8 |
  g8 es bes g | f d bes4 |
}
\alternative {
  \volta 1,2 { c'8 c' bes16 a g a | bes4 r | }
  \volta 3 { c'8 c' bes16 a g a | bes4 r \bar "|." }
}
}

text = \lyricmode {
\set stanza = "1."
Zná -- mo by -- lo u ro -- \set associatedVoice = "v1" ty,
že jsem u -- \set associatedVoice = "one" lej -- vák,
jed -- nou tak a jed -- nou tak, ne -- rad cho -- dil na cvi -- čák.
Prav -- du má, prav -- du má, ne -- rad cho -- dil na cvi -- čák.
\repeat unfold 119 { \skip 1 }
\set stanza = "7."
Že to psa -- ní za -- bra -- lo, ro -- ta po -- zna -- la, \skip 1
hned po svát -- cích vá -- noč -- ních no -- vá é -- ra na -- sta -- la.
}

textB = \lyricmode {
\set stanza = "2."
Když se rá -- no vstá -- va -- lo, bu -- dí -- ček kru -- tě zněl,
já jsem vstá -- val po -- sled -- ní, až když při -- šel ve -- li -- tel.
\repeat unfold 13 { \skip 1 }
Prav -- du má, až když při -- šel ve -- li -- tel.
\repeat unfold 109 { \skip 1 }
\set stanza = "8."
Vý -- stroj je -- ho, ka -- va -- lec, o -- ku la -- ho -- dí, \skip 1
v_mo -- rál -- ce i vý -- cvi -- ku s_ce -- lou ro -- tou zá -- vo -- dí.
}

textC = \lyricmode {
\set stanza = "3."
Ve -- li -- tel šel ke kuf -- ru: „U -- kaž mně, co tam máš?“
Já tam ne -- měl cel -- kem nic, je -- nom ga -- li -- ma -- ty -- áš.
\repeat unfold 23 { \skip 1 }
Je -- nom ga -- li -- ma -- ty -- áš.
\repeat unfold 102 { \skip 1 }
\set stanza = "9."
Ze všech sta -- rých ne -- řes -- tí nic ho ne -- lá -- ká, je
prv -- ní v_ro -- tě kan -- di -- dát
\repeat unfold 7 { \skip 1 }
na vzor -- né -- ho vo -- já -- ka.
}

textD = \lyricmode {
\set stanza = "4."
Pak mi v_nud -- ných ra -- jo -- nech mí -- je -- ly všed -- ní dny,
že jsem nech -- těl po -- řá -- dek, dě -- lal jsem ho za všech -- ny.
\repeat unfold 30 { \skip 1 }
Po -- slyš -- te však, co se sta -- lo, co laj -- dá -- ka pře -- dě -- la -- lo.
\set stanza = "5."
Při -- šla do -- ba vá -- no -- ční, o kte -- ré z_nás kaž -- dý snil,
v_rám -- ci vel -- ké na -- díl -- ky jsem dár -- ky s_psa -- ním roz -- ba -- lil.
Na -- díl -- ku vá -- no -- ční, dár -- ky s_psa -- ním roz -- ba -- lil.
Po -- slyš -- te, co v_psa -- ní by -- lo, co laj -- dá -- ka za -- han -- bi -- lo.
\set stanza = "6."
Pi -- o -- ný -- ři pí -- šou tři: „My ve tvých sto -- pách jdem,
my chce -- me bý -- ti v_u -- če -- ní, jak ty vzor -- ným vo -- já -- kem.“
}

accompaniment = \chordmode {
\repeat volta 4 {
  bes4 es | f bes | es f | bes2 | es2 | bes2 | es4 f:7 | bes2 |
}
\alternative {
  { c2:7 | f | c:7 | f4 f:7 | }
  { c2:7 | d4:m c:7 | f f:7 | }
  { d4:m c:7 | f f:7 | }
  { c2:7 | f4 d:m | g:m c:7 | f2 | }
}
s2*12 | c2:7 | f4 d:m | g:m c:7 | f2 |
bes4 es | f:7 bes | es f | bes2 | es2 | bes2 | c4:m f:7 | bes fis:m7 |
\repeat volta 3 {
  bes4 es | f:7 bes | c:m f:7 | bes2 | es2 | bes2 |
}
\alternative {
  \volta 1,2 { c4:7 f:7 | bes2 | }
  \volta 3 { c4:7 f:7 | bes2 }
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
          \new Lyrics \lyricsto "one" \textD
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
