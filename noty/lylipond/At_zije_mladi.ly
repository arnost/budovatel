\version "2.24.0"
\header {
        title = "Ať žije mládí"
        composer = "Boleslav Vomáčka"
        poet = "M. Jansová – J. Kafka"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 93–94. Tisk je dvojhlasý,
% zde jen horní hlas; kde horní hlas pauzíruje („za sluncem“, „Proto“), nese
% nápěv spodní hlas.

melody = \relative c'' {
        \clef treble
        \time 4/4 \key f \major \tempo 4=112
        \autoBeamOff
        \set melismaBusyProperties = #'()
  c8 a f2 g8 a | f4 c f r |
  a8 f d2 e8 f | d4 d r2 |
  r8 c d c c4 e | f8 g a4 r2 |
  r8 f g f g4 a | bes8 c d4 r8 bes a bes |
  f'8-> r16 es16 es8 es r8 g, a b! | d8 r16 c16 c8 c r8 es, f g |
  c4 bes bes aes | aes4( g) r8 c, d e |
  c'2 r8 c b! c | f2. r4 \bar "||"
  \key bes \major
  d4^"Refrén" c8 bes d,4 es | f8 g f4 r2 |
  r8 d' c bes f4 a | g4 g2 r4 |
  es'4 d8 c es,4 g | a8 bes c4 r8 f, g f |
  f'4 es8 d g,4( a8) bes | d4 c r2 |
  d4 c8 bes d,4 es | f8 g f4 r2 |
  d'4 c8 bes f4 a | g4 g2 r4 |
  es'4 d8 c g4 bes | a8 bes c4 r4 f,8 f |
  f'4 es8 d g, g a bes | d4 c r2 |
  f4 es8 d g4. es8 | d2.( c4) | bes2~ bes8 r r4 \bar "|."
}

text = \lyricmode {
S~pí -- sni -- čkou jde -- me z~to -- vá -- ren,
s~pí -- sni -- čkou pl -- nou ví -- ry.
Kdo z~vás by ne -- chtěl s~ná -- mi jít,
kdo z~vás by ne -- chtěl s~ná -- mi jít,
na -- čer -- pat k~prá -- ci sí -- ly,
na -- čer -- pat k~prá -- ci sí -- ly?
Na hřiš -- ti na -- brat spor -- tem sil, __ _
to je náš cíl, to je náš cíl.
Mlá -- dí má kří -- dla so -- ko -- lí,
má or -- lí srd -- ce smě -- lé,
za i -- de -- ál se u -- mí bít,
za slun -- cem, za slun -- cem výš __ _ se de -- re.
Mlá -- dí je svě -- tla zla -- tý proud,
by -- stři -- na, jež s~hor pá -- dí,
pro -- pa -- sti u -- mí pře -- kle -- nout.
Pro -- to, pro -- to ať ži -- je zdra -- vé mlá -- dí,
ať ži -- je mlá -- dí, mlá -- _ dí! __ _
}

textB = \lyricmode {
Nad -- še -- né mlá -- dí krá -- čí vpřed,
zá -- ří -- cí ja -- ko slun -- ce.
K~svo -- bo -- dě lid -- stva jde -- me dál,
k~svo -- bo -- dě lid -- stva jde -- me dál
s~pra -- po -- ry re -- vo -- lu -- ce,
s~pra -- po -- ry re -- vo -- lu -- ce.
Ne -- u -- mdlí ru -- ce pl -- né sil, __ _
to je náš cíl, to je náš cíl.
}

accompaniment = \chordmode {
  f2. c4:7 | f4 c:7 f2 |
  d2.:m a4:7 | d1:m |
  c1:7 | f1 |
  f2. f4:7 | bes1 |
  es2 es8 g4.:7 | c1:m |
  es2:7 as2 | c1 |
  c1:7 | f1 |
  bes2. f4:7 | bes1 |
  bes1 | c1:m |
  c1:m | f1:7 |
  bes4 g c2:m | f1:7 |
  bes2. f4:7 | bes1 |
  bes1 | c1:m |
  c1:m | f1:7 |
  bes4 g:7 c2:m | f1:7 |
  bes4 g:7 c2:m | f1:7 | bes1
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
