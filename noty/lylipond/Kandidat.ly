\version "2.24.0"
\header {
        title = "Kandidát"
        composer = "Radim Drejsl"
        poet = "Miroslav Kroh"
        arranger = "úprava Jaroslav Foltýn"
}

% Podle zpěvníku Písně AUS VN 1 (Naše vojsko, 1951), s. 19–26 (úprava Jar. Foltýn), bez klavírní předehry.
% Sólo je v tisku v basovém klíči, sbor v houslovém (tenory) – zde vše v klíči treble_8 ve znějící výšce.
% Sbor = horní hlas. Melodie odpovídá 1. sloce; 2. a 3. sloka mají ve 3. taktu triolu (v sazbě spodní hlas).

melody = \fixed c {
        \clef "treble_8"
        \time 2/4 \key bes \major \tempo "Tempo di Polka" 4=138
        \autoBeamOff
  \repeat volta 3 {
    d'8.^"Sólo" bes16 es'8 c' | a8 f bes4 |
    \tag #'layout {
      << { \voiceTwo \tuplet 3/2 { c8 d es } f8 g }
         \new Voice = "v1" { \autoBeamOff \voiceOne es8 es f g } >> \oneVoice
    }
    \tag #'midi { es8 es f g } |
    f4 r | g8 es bes r16 g | f8 d bes r | c'8 c' bes16 a g a | bes2 |
  }
  \alternative {
    { r8^"Sbor" c'16 c' bes4 | r8 c'16 bes a4 | bes8 bes a16 g a bes | a4 r | }
    { r8^"Sbor" c'16 c' bes4 | c'8 a bes16 a g bes | a4 r | }
    { a8^"Sbor" f g16 f e g | f4 r \bar "||" }
  }
  d'8^"Sólo" bes es' c' | a f bes4 | \tuplet 3/2 { c8 d es } f g | f4 r |
  g8 es bes g | f16 d8. bes4 | c'8 c' bes16 a g a | bes4 r \bar "||"
  c'8^"Sbor" bes16 a g8 r | c'16 c'8 bes16 a8 r | g8 g e c | a16 f f f r4 \bar "||"
  d'8^"Sólo" bes es' c' | a f bes4 | \tuplet 3/2 { c8 d es } f es16 g | f4 r |
  g8 es bes g | f16 d8. bes8 r16 bes | c'8 c' bes16 a g a | bes4 r \bar "||"
  es'8^"Sbor" g' c' r | d' f' bes4 | c'8 c' bes16 a g a | bes4 r |
  c'8 bes16 a bes8 r | c'16 a8 bes16 a8 r | g8 g e c | a16 f f f r4 \bar "||"
  d'8^"Sólo" bes es'8. c'16 | a8 f bes r | \tuplet 3/2 { c8 d es } f g | f4 r8 f |
  g8 es bes8. g16 | f8 d bes4 | c'8 c'\fermata \caesura bes16 a g a |
  \tag #'layout { bes4 \xNote d'4^"Sbor" }
  \tag #'midi { bes4 r4 } \bar "||"
  \tempo "Rychleji" 4=160
  \repeat volta 2 {
    d'8^"Sbor" bes es' c' | a f bes4 | es8 es f g | f4 r |
    g8 es bes g | f d bes4 | c'8 c' bes16 a g a | bes4 r |
  }
  \tempo "Ještě rychleji" 4=176
  d'8 bes es'16 c'8. | a8 f bes4 | es8 es f16 g8. | f4. f8 |
  g8 es bes g | f8 d16 bes~ bes4 | c'8 c' bes16 a g a | bes4 r \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Zná -- mo by -- lo u ro -- \set associatedVoice = "v1" ty,
že jsem u -- \set associatedVoice = "one" lej -- vák,
jed -- nou tak a jed -- nou tak, ne -- rad cho -- dil na cvi -- čák.
Prav -- du má, prav -- du má, ne -- rad cho -- dil na cvi -- čák.
\repeat unfold 17 { \skip 1 }
\set stanza = "4."
Pak mi v_nud -- ných ra -- yo -- nech mí -- je -- ly vše -- dní dny,
že jsem ne -- chtěl po -- řá -- dek, dě -- lal jsem ho za vše -- chny.
Po -- slyš -- te však, co se sta -- lo, co laj -- dá -- ka pře -- dě -- la -- lo.
\set stanza = "5."
Při -- šla do -- ba vá -- noč -- ní, o kte -- ré z_nás kaž -- dý snil,
v_rám -- ci vel -- ké na -- díl -- ky jsem dár -- ky s_psa -- ním roz -- ba -- lil.
Na -- díl -- ku, vá -- noč -- ní, dár -- ky s_psa -- ním roz -- ba -- lil.
Po -- slyš -- te, co v_psa -- ní by -- lo, co laj -- dá -- ka za -- han -- bi -- lo:
\set stanza = "6."
Pi -- o -- ný -- ři pí -- šou tři: My ve tvých sto -- pách jdem, my
chce -- me bý -- ti v_u -- če -- ní, jak ty vzor -- ným vo -- já -- kem. (juj!)
\set stanza = "7."
Že to psa -- ní za -- bra -- lo, ro -- ta po -- zna -- la,
hned po svát -- cích vá -- noč -- ních no -- vá é -- ra na -- sta -- la.
\set stanza = "9."
Ze všech sta -- rých ne -- řes -- tí nic ho ne -- lá -- ká, je
prv -- ní v_ro -- tě kan -- di -- dát na vzor -- né -- ho vo -- já -- ka.
}

textB = \lyricmode {
\set stanza = "2."
Když se rá -- no vstá -- va -- lo, bu -- dí -- ček kru -- tě zněl,
já jsem vstá -- val po -- sled -- ní, až když při -- šel ve -- li -- tel.
\repeat unfold 13 { \skip 1 }
Prav -- du má, až když při -- šel ve -- li -- tel.
\repeat unfold 137 { \skip 1 }
\set stanza = "8."
Vý -- stroj je -- ho, ka -- va -- lec, o -- ku la -- ho -- dí,
v_mo -- rál -- ce i vý -- cvi -- ku s_ce -- lou ro -- tou zá -- vo -- dí.
}

textC = \lyricmode {
\set stanza = "3."
Ve -- li -- tel šel ke ku -- fru: „U -- kaž mně, co tam máš?“
Já tam ne -- měl cel -- kem nic, je -- nom ga -- li -- ma -- ty -- áš.
\repeat unfold 23 { \skip 1 }
Je -- nom ga -- li -- ma -- ty -- áš.
}

accompaniment = \chordmode {
  \repeat volta 3 {
    bes4 es | f bes | es f | bes2 | es2 | bes2 | es4 f:7 | bes2 |
  }
  \alternative {
    { c2:7 | f | c:7 | f4 f:7 | }
    { c2:7 | d4:m c:7 | f f:7 | }
    { d4:m c:7 | f f:7 | }
  }
  bes4 es | f bes | es f | bes2 | es2 | bes2 | es4 f:7 | bes2 |
  c2:7 | f4 d:m | g:m c:7 | f2 |
  bes4 es | f:7 bes | es f:7 | bes2 | es2 | bes2 | c4:m f:7 | bes2 |
  f2:7 | bes/f | c4:m/es f:7 | bes2 |
  c2:7 | f | g4:m c:7 | f2 |
  bes4 es | f:7 bes | es f | bes2 | es2 | bes2 | c4:m7 f:7 | bes2 |
  \repeat volta 2 {
    bes4 es | f:7 bes | c:m f:7 | bes2 | es2 | bes2 | c4:7 f:7 | bes2 |
  }
  bes4 es | f:7 bes | c:m f:7 | bes2 | es2 | bes2 | c4:7 f:7 | bes2 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \removeWithTag #'midi \melody }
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
