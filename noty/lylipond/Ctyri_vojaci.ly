\version "2.24.0"
\header {
        title = "Čtyři vojáci"
        composer = "Radim Drejsl"
        poet = "Miroslav Kroh"
}

% dvojhlas/akord jen v zápisu, v MIDI jen horní (melodický) tón
dv = #(define-music-function (ch top) (ly:music? ly:music?)
  #{ \tag #'layout { #ch } \tag #'midi { #top } #})

mezihra = \fixed c' { r8 e16 dis e8 g, | r8 f e d | }

melody = \fixed c' {
        \clef treble
        \time 2/4 \key c \major \tempo "Živě" 4=120
r8 e16 dis e8 g, | r8 f e d | c8 e4 e8 | d8 b, g,4 |
\repeat volta 2 {
  c8^"Sbor / Sóla" e g c' | b \dv <b d'>8 d'8 c'4 | \dv <c' e'>8 e'8 c' g e | g4 f |
  c'8 c' b a | g a g4 | fis8 g a b | a4 g |
  c8 e g c' | b \dv <b d'>8 d'8 c'4 | \dv <c' e'>8 e'8 c' g e | g4 f |
  c'8 c' b a | g a g4 | f8 a b, b | a4 g |
  c'8 c' b a | g c' e' \dv <c' e' g'>8\fermata g'8\fermata |
  \dv { <a f'>8 <g e'> <f d'> <g e'> } { f'8 e' d' e' } | \dv { <f g d'>4 <e g c'> } { d'4 c' } \bar "||"
  \mezihra \bar "||"
  c8^"Sólo" e g c' | b d' c'4 | e'8 c' g e | g4 f | c'8 c' b a | g a g4 |
}
\alternative {
  { fis8 g a b | a4 g | \mezihra }
  { f8 a b, b | a4 g | c'8 c' b a | g c' e' g'\fermata | g g g b | d'4 c' }
}
\repeat volta 3 {
  \mark \markup { \small "3×" }
  \mezihra \bar "||"
  c8^"Sóla" e g c' | b \dv <b d'>8 d'8 c'4 | \dv <c' e'>8 e'8 c' g e | g4 f |
  c'8 c' b a | g a g4 | fis8 g a b | a4 g |
}
c8^"Sbor" e g c' | b \dv <b d'>8 d'8 c'4 | \dv <c' e'>8 e'8 c' g e | g4 f |
c'8 c' b a | g c' e' \dv <c' e' g'>8\fermata g'8\fermata |
\dv { <a f'>8 <g e'> <f d'> <g e'> } { f'8 e' d' e' } | \dv { <f g d'>4 <e g c'> } { d'4 c' } \bar "||"
r8 e'16 d' c'8 fis' | g'8 gis'16 a' b'8 d'' | c''8^"Sbor" b16 d' c'8 g' | \dv <e' g' c''>8 c''8 r8 r4 \bar "|."
}

text = \lyricmode {
\repeat unfold 13 { \skip 1 }
By -- li čty -- ři vo -- já -- ci spo -- lu na bri -- gá -- dě,
a tam v~druž -- stvě po -- zna -- li jed -- no děv -- če mla -- dé.
Psa -- li jsme jí do -- pi -- sy, kam jsme při -- šli, ho -- nem
po -- sí -- la -- li po -- hle -- dy, vý -- zvy te -- le -- fo -- nem,
po -- sí -- la -- li po -- hle -- dy, hm, vý -- zvy te -- le -- fo -- nem.
\repeat unfold 7 { \skip 1 }
A o -- na nám psá -- va -- la do ú -- tva -- ru psa -- ní
a pak všich -- ni o svát -- cích při -- je -- li jsme za ní,
\repeat unfold 34 { \skip 1 }
My mu -- se -- li na ku -- tě ja -- ko při pro -- věr -- ce,
na pro -- cház -- ku ved -- la si vý -- teč -- né -- ho střel -- ce.
Když se po -- tom se -- tka -- li u nich na ve -- sel -- ce,
ves -- ni -- ce pak u -- ví -- ta -- la čty -- ři vzor -- né střel -- ce.
\repeat unfold 9 { \skip 1 }
ej \repeat unfold 4 { \skip 1 } juch!
}

textB = \lyricmode {
\repeat unfold 13 { \skip 1 }
Ved -- la si nás k~do -- mo -- vu ce -- stou od ná -- dra -- ží,
a -- le je -- nom já jsem směl na -- bíd -- nout jí pa -- ži.
My do -- sta -- li šku -- bán -- ky, tro -- chu pří -- ští -- pa -- né,
já jsem do -- stal ko -- lá -- če dva -- krát po -- sy -- pa -- né,
Fran -- tík do -- stal ko -- lá -- če, hm, dva -- krát po -- sy -- pa -- né.
\repeat unfold 7 { \skip 1 }
Ti tři pi -- li z~půl -- li -- tru, hlí -- da -- li druh dru -- ha
a já měl svůj džbá -- ne -- ček
\repeat unfold 13 { \skip 1 }
a pil ja -- ko du -- ha,
a já měl svůj džbá -- ne -- ček, ej, a pil ja -- ko du -- ha.
\repeat unfold 7 { \skip 1 }
My du -- ma -- li před spa -- ním mí -- sto če -- po -- bi -- tí,
čím nás Fran -- tík za -- han -- bil, jak ho do -- ho -- ni -- ti.
}

textC = \lyricmode {
\repeat unfold 13 { \skip 1 }
\repeat unfold 66 { \skip 1 }
\repeat unfold 7 { \skip 1 }
\repeat unfold 20 { \skip 1 }
\repeat unfold 13 { \skip 1 }
\repeat unfold 20 { \skip 1 }
\repeat unfold 7 { \skip 1 }
A když jsme se se -- tka -- li u nich na ve -- sel -- ce,
ves -- ni -- ce pak ví -- ta -- la čty -- ři vzor -- né střel -- ce.
}

accompaniment = \chordmode {
c2 | g:7 | c | g:7 |
\repeat volta 2 {
  c2 | c | c4 a:7 | d2:m | d4:m b:7 | c2 | d:7 | g:7 |
  c2 | c | c4 a:7 | d2:m | d4:m b:7 | c2 | c4 g:7 | c2 |
  f4 b:7 | c2 | g:7 | g4:7 c |
  c2 | g:7 |
  c2 | c | c4 a:7 | d2:m | f4 b:7 | c2 |
}
\alternative {
  { d2 | g | c | g:7 | }
  { g2:7 | c | f4 b:7 | c2 | g:7 | g4:7 c | }
}
\repeat volta 3 {
  c2 | g:7 |
  c2 | c | c4 a:7 | d2:m | d4:m b:7 | c2 | d:7 | d4:7 g:7 |
}
c2 | c | c4 a:7 | d2:m | d4:m b:7 | c2 | g:7 | g4:7 c |
c2 | d4:m g:7 | c2 | c |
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
