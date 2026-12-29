\version "2.24.0"
\header {
        title = "Tanec národních výborů"
        composer = "G. Boldeanu"
        poet = "C. Ghiban, česky M. Kubr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 302–303.
% Refrén je v tisku zapsán křížkovými hlavičkami (jen rytmus, polohlasem / skandovaně);
% výšky hlaviček jsou opsány z tisku a MIDI je přehrává jako běžné tóny.

melody = \relative c' {
        \clef treble
        \time 2/4 \key g \major \tempo "Svižně" 4=120
        \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionMelismaBusy)
  d4 g | b d | cis4. d8 | c8 b a g | c4 g | e'8 e d cis | d2 | g8 r r4 |
  d,4 g | b d | cis4. d8 | c8 b a g | a4. b8 | a8 g fis g | e2~ | e4 r |
  e'4 e | e,4. fis8 | g4. a8 | g8 fis e4 | d8 g b d | cis8 d e cis | d2~ | d4 r |
  e4 e | e,4. fis8 | g4. a8 | g8 fis e4 | fis8 g a b | a8 g fis g | e2~ | e4~ e8 r |
  \xNotesOn
  \repeat volta 2 {
    e'8[^"Refrén" b] g'[ fis] | e8[ b] g'[ fis] | e8[ b] g'[ fis] |
  }
  \alternative {
    { fis8[ e] g r | }
    { e8[ b] e r \bar "|." }
  }
  \xNotesOff
}

text = \lyricmode {
\set stanza = "1."
My vás vše -- chny vzhů -- ru k~tan -- ci zve -- me,
tím vás po -- tě -- ší -- me snad. Hej!
My se v~ko -- le to -- čit do -- ve -- de -- me,
ví -- me, jak se má -- me smát.
Do -- ve -- dem si ve všem po -- ra -- dit,
při prá -- ci tak ja -- ko při tan -- ci.
Jis -- tě vám už něk -- do pro -- zra -- dil,
že jsme sa -- mí správ -- ní ju -- ná -- ci.
Do -- ko -- la, hej, do -- ko -- leč -- ka,
pojď -- te s~ná -- mi tan -- co -- vat,
}

textII = \lyricmode {
\set stanza = "2."
Já jsem pře -- ce zná -- má hla -- va bys -- trá,
pro -- to vám všem po -- ví -- dám, hej!
I když ne -- mám v~tan -- ci ti -- tul mis -- tra,
tak si v~ko -- le za -- výs -- kám.
O -- de dneš -- ka s~kaž -- dým sou -- dru -- hem
se -- dum dní bych v~ko -- le tan -- co -- val,
za -- to -- čil bych se svým sou -- stru -- hem,
po -- řád bych na ze -- mi pev -- ně stál.
u -- mí -- me se jak se pat -- ří
nad svou pra -- cí \skip 8 \skip 8 \skip 8 ra -- do -- vat.
}

textIII = \lyricmode {
\set stanza = "3."
Dnes -- ka tan -- čí ce -- lá na -- še ze -- mě,
nad ní pra -- por vi -- díš vlát, hej!
Ru -- dý pra -- por sto -- jí u nás pev -- ně,
pro -- to mů -- žem tan -- co -- vat.
Li -- dem nej -- lep -- ším jsme da -- li hlas,
slá -- va, slá -- va na -- šim vý -- bo -- rům,
a -- by dob -- rou ces -- tou ved -- ly nás,
pří -- mou ces -- tou ru -- dých pra -- po -- rů.
}

accompaniment = \chordmode {
  g2 | g2 | a2:7 | g2 | c2 | c2 | g2 | g2 |
  g2 | g2 | a4.:7 g8 | g2 | b2:7 | b2:7 | e2:m | e2:m |
  a2:m | a2:m | a2:m | e2:m | g2 | a2 | d2:7 | d2:7 |
  a2:m | a2:m | a2:m | e2:m | b2:7 | b2:7 | e2:m | e2:m |
  \repeat volta 2 { e2:m | e2:m | e2:m | }
  \alternative { { e2:m | } { e2:m | } }
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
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
