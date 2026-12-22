\version "2.24.0"
\header {
        title = "Se zpěvem na barikády práce"
        composer = "Jarmil Burghauser"
        poet = "Jarmil Burghauser"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 30–31; píseň ze soutěže ROH. Jen melodie (1. hlas).
% Noty v závorce („a proto“) jsou v tisku v závorce.

refren = \fixed c' {
  a4 r8 a8 a4 e4 | cis4 e a gis | fis1 | e4 r e r8 e8 |
  fis1~ | fis4 r gis r8 a8 | b1~ | b4 r r2 |
  a4 r8 a8 a4 e4 | cis4 e a gis | fis1 | e4 r e r8 e8 |
  cis'1~ | cis'4 r b r8 fis8 | a4 r r2 |
}

melody = \fixed c' {
        \clef treble
        \time 2/2 \key a \major \tempo "Ostrým pochodem" 2=60
        \autoBeamOff
  \refren
  \repeat volta 2 {
    gis2 cis4 cis | dis2 r | gis4 fis gis cis | dis2 r |
    gis2 gis4 gis | fis2. fis4 | gis4 gis a b | cis'4 b cis' dis' |
    e'2 dis'4 cis' | b2 a4 gis | fis4. gis8 a4 b |
    gis4 \parenthesize e \parenthesize gis \parenthesize b |
    e'2 dis'4 cis' | b2 a4 gis | fis4. gis8 a4 fis | e4 r r2 |
    \refren
  }
}

refrenText = \lyricmode {
Se zpě -- vem na ba -- ri -- ká -- dy prá -- ce chce -- me jít,
chce -- me jít!
Pra -- co -- vat a zpí -- vat chcem a smát se, všu -- de zřít
slun -- ce svit!
}

text = \lyricmode {
\refrenText
\set stanza = "1."
Prá -- ce teď boj pla -- ne ko -- lem nás, ví -- těz -- ství čas!
Všem děl -- ní -- kům a bo -- jov -- ní -- kům
slá -- va buď, slá -- va buď, ví -- tě -- zí náš lid, (a pro -- to)
slá -- va buď, slá -- va buď, ví -- tě -- zí náš lid!
\refrenText
}

textB = \lyricmode {
\repeat unfold 32 { \skip 1 }
\set stanza = "2."
Z~kaž -- dé -- ho z~nás bo -- jov -- ník se stal, z~že -- brá -- ka král!
Všem věr -- ným Če -- chům, bo -- jov -- ní -- kům
}

accompaniment = \chordmode {
  a1 | a | d | a | b:7 | b:7 | e:7 | e:7 |
  a1 | a | d | a | b:7 | b2:7 e:7 | a1 |
  \repeat volta 2 {
    cis1:m | gis:7 | cis:m | gis:7 | cis2:m fis:7 | b1:7 | e | b:7 |
    e1 | e | b:7 | e | e | e | b:7 | e |
    a1 | a | d | a | b:7 | b:7 | e:7 | e:7 |
    a1 | a | d | a | b:7 | b2:7 e:7 | a1 |
  }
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
