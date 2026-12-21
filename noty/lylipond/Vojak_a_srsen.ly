\version "2.24.0"
\header {
        title = "Voják a sršeň"
        composer = "Radim Drejsl"
        poet = "Miroslav Kroh"
}

melody = \fixed c' {
        \clef treble
        \time 2/4 \key c \major \tempo "Velmi rychle" 4=144
  r8 e d c | g4 g | f8 g a4 | g r |
  r8 c' g e | g4 f | e8 e d4 | c r | a4 f8 a | c'4 r8 a | g8 e a4 | g r |
  r8 e c e | a4 e | d8 c e4 | d r |
  \tag #'layout { r8^"Sbor" <g c' e'>8 <e g c'> <g c' e'> | <a c' g'>4 <a c' f'> | <g c' e'>8 <g c' e'> <f g b d'>4 | <e g c'>4 r \bar "||" }
  \tag #'midi { r8 e' c' e' | g'4 f' | e'8 e' d'4 | c'4 r }
  r8^"Sólo" e d c | g4 g | f8 g a4 | g r |
  r8 c' g e | \tuplet 3/2 { g4 g f } | \tuplet 3/2 { e4 e d } | c r | r8 a f a |
  c'4 a | g8 e b4 | b2 |
  \tempo "Volně" 4=84
  \tuplet 3/2 { a4 g f } | \tuplet 3/2 { a4 g f } | a4 f | e d \bar "||"
  \time 3/4 \tempo "Pochodem" 4=112
  e4 c e | g8 g~ g2 | f4 g a | g r r | c' g e |
  g4 g f | e r d | c r r | a f a | c' r a |
  g4 r a | g r r | e c e | a2 e4 | d c d | c2. \bar "||"
  \time 2/4 \tempo "Rychle" 4=138
  \tuplet 3/2 { e4 c e } | \tuplet 3/2 { g4 g g } | f8 g a4 | g r | \tuplet 3/2 { c'4 g e } | g8 f r4 |
  e8 e d4 | c r | r8 a f a | \tuplet 3/2 { c'4 c' a } | g e | b b |
  \tuplet 3/2 { a4 g f } | \tuplet 3/2 { a4 g f } | d' b | a g \bar "||"
  \time 3/4 \tempo "Pohodlně" 4=100
  e4 c e | g g r |
  f4 g a | g r r | c' g e | g g f | e e d | c r r \bar "||"
  \time 2/4
  r8 a f a | c'4 a | g8 g e g | a4 g | e c8 e |
  a4 e | d8 d c d | e4 d \bar "||"
  \key des \major
  r8 f des f | as as4 as8 |
  ges8 as bes4 | as2 | des'8 as4 f8 | as8 as4 ges8 | f8 f es4 | des r |
  bes4 ges8 bes | des'4 bes | as8 f bes4 | as r | f des8 f | bes4 f |
  es8 des f4 | es r \bar "||"
  \key d \major
  fis4 d8 fis | a4 a | g8 a b4 | a r |
  d'8 a4 fis8 | a8 a g4 | fis8 fis e4 | d2 | \tuplet 3/2 { b4 g b } | d'4 b |
  a8 fis b4 | a4 r8 fis | b8 b r fis^"Sbor" |
  \tag #'layout { <d fis b>8 q r4\fermata }
  \tag #'midi { b8 b r4\fermata } |
  r8 a fis d | e4 d \bar "||"
  \time 4/4 \tempo "Pochodem" 4=116
  r8^"Sbor" fis d fis a4 a | g8 a b4 a2 | d'4 a8 fis a a4 g8 |
  fis8 fis e4 d2 |
  \tag #'layout { <g b>4. g8 <g b> <g b d'> <g b>4 | <fis a>8 q fis q <g b>4 <fis a> | }
  \tag #'midi { b4. g8 b d' b4 | a8 a fis a b4 a | }
  fis4 d8 fis b4 fis | e8 e d e fis4 e |
  \tag #'layout { fis8 fis e d <fis a> q r4 | }
  \tag #'midi { fis8 fis e d a a r4 | }
  g8 a b4 a r |
  d'8 a4 fis8 a a4 g8 | fis8 fis e4 d2 |
  \tag #'layout { <g b>4. g8 <g b> <g b d'> <g b>4 | \time 2/4 <fis a>4 fis | \time 4/4 <g b>2. <fis a>4 | }
  \tag #'midi { b4. g8 b d' b4 | \time 2/4 a4 fis | \time 4/4 b2. a4 | }
  \tag #'layout { r8 fis d fis <fis a>4 <fis a d'> | <g a cis'>8 <g b d'> <g a cis' e'> <fis a d'> r4 <d fis a d'>8 r \bar "|." }
  \tag #'midi { r8 fis d fis a4 d' | cis'8 d' e' d' r4 d'8 r }
}

text = \lyricmode {
By -- lo to tu -- hle na hra -- ni -- ci,
v~o -- ko -- pu jed -- nom v~o -- ra -- ni -- ci,
mís -- to i čas, jak z~řá -- dů ví -- me,
z~dů -- vo -- dů zná -- mých ne -- po -- ví -- me.
Z~dů -- vo -- dů zná -- mých ne -- po -- ví -- me.
Při -- le -- těl čer -- no -- žlu -- tý sr -- šeň,
na -- ra -- zil stráž -- né -- mu na před -- pr -- seň.
Spa -- dl do lou -- že, pří -- pad váž -- ný,
hleď -- me, co pod -- nik -- ne váž -- ný stráž -- ný.
Stráž -- ný je do -- brák do té mí -- ry,
že po -- moh to -- nou -- cí -- mu z~dí -- ry.
U -- sa -- dil ho na kraj braš -- ny,
ne -- tu -- ší vů -- bec do -- sah straš -- ný.
Sr -- šeň pěl za -- chrán -- ci hned -- ka chvá -- lu,
s~braš -- ny vlez v~hla -- veň sa -- mo -- pa -- lu,
od -- tud pak zpí -- va -- je stá -- lé dí -- ky
pro -- šel si kli -- ďán -- ko zá -- sob -- ní -- ky.
Stráž -- ný ho ne -- chal na po -- ko -- ji,
svo -- bod -- ně pro -- chá -- zet po vý -- stro -- ji.
Sr -- šeň mu vy -- stih je -- ho sla -- bou strán -- ku,
má -- lem mu pro -- hlíd i o -- sob -- ní znám -- ku.
Vo -- jen -- ská myš -- len -- ka při -- šla pro -- stá,
vo -- já -- ku pro -- hléd -- ni to -- ho hos -- ta,
v~po -- sled -- ní by -- lo to však chví -- li,
host mu vlez prá -- vě pod ko -- ši -- li.
V~té chví -- li se už ne -- do -- hod -- li,
sr -- šeň se pro -- je -- vil co -- by po -- dlý.
Bou -- li měl stráž -- ný až se škle -- bil
a sr -- "šeň –" a sr -- šeň?
Za -- dr -- žen ne -- byl!
Z~to -- ho měj, stráž -- ný, na -- u -- če -- ní,
že pod tvým ka -- bá -- tem mís -- to ne -- ní,
mís -- to pro hos -- ta i když přij -- de plač -- ky,
ať je už zdej -- ší ne -- bo ci -- zí znač -- ky,
ne -- nech se ho hra -- bat ve vý -- stro -- ji,
ne -- boť ty ne -- víš, co na tě stro -- jí,
i když ti pě -- je slá -- vu, chvá -- lu,
měj ho před muš -- kou sa -- mo -- pa -- lu.
}

accompaniment = \chordmode {
  c2 | c | g:7 | c | c |
  d:m6 | c4/g g:7 | c2 | f | f | c4 f/c | c2 |
  a:m | a:m | g4:7 c | g2:7 |
  c2 | f | c4 g:7 | c2 |
  c2 | c | g:7 | c | c |
  g:7 | c | c | f |
  f | c4 e:m | e2:m |
  f | f | f | g:7 |
  c2. | c | g:7 | c | c |
  g:7 | c2 g4:7 | c2. | f | f |
  c2 f4 | c2. | a:m | a:m | g:7 | c |
  c2 | c | g:7 | c | c | g:7 |
  c4 g:7 | c2 | f | f | c | e:m |
  f | f | g:7 | g:7 |
  c2. | c |
  g:7 | c | c | g:7 | c2 g4:7 | c2. |
  f2 | f | c | f4 c | a2:m |
  a:m | g:7 | g:7 |
  des | des |
  as:7 | des | des | as:7 | des4 as:7 | des2 |
  ges | ges | des4 ges | des2 | des | bes:m |
  ges | es:m |
  d | d | a:7 | d |
  d | d | fis4:m a:7 | d2 | g | g |
  d4 g | d2 | b:m | b:m |
  d | a4:7 d |
  d1 | g2 d | d1 |
  a2:7 d | g1 | d2 g4 d4 |
  b1:m | e2:m fis4:m a:7 |
  d1 | g2 d |
  d1 | fis4:m a:7 d2 | g1 |
  d2 | g2. d4 | d1 |
  a4.:7 d8 d2 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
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
