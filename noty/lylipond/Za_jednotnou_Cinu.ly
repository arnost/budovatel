\version "2.24.0"
\header {
        title = "Za jednotnou Čínu"
        composer = "Džan Dičan, úprava V. Kočetov"
        poet = "Si Njan, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 69–70. Pod notami je podložena jen 1. sloka;
% 2. a 3. sloka jsou vytištěny pod notami a podloženy zde podle počtu slabik
% (ve 2. sloce připadá „svor-nou“ na dvě čtvrtky a').

melody = \fixed c' {
        \clef treble
        \time 2/4 \key a \major \tempo "Pochodem" 4=116
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
  \repeat volta 3 {
    b8-> b4 cis'8 | b4 r | b8-> fis4 a8 | e4 r |
    b4. a8 | fis8[( a]) e4 | b8 a b cis' | b4 r |
    a8.-> a16 a4 | a8-> cis4 e8 | fis8.-> fis16 fis4 | a4 a |
    cis'8. b16 a8 b | cis'8-> r cis'-> r | cis'8-> r r4 \bar "||"
    \textMark \markup \italic "Refrén"
    a4. b16[( cis']) | a4 a | b8. b16 e4 | a4 r |
    b8. b16 e8 e | cis'8. b16 a8 a | b8. b16 e8 e | cis'8. b16 a8 a |
    e'4.-> cis'8-> | b4-> a |
  }
  \alternative {
    \volta 1,2 { e'8-> r e'-> r | e'8-> r r4 | }
    \volta 3 { e'8-> r e'8[(-> fis']) | e'4->~ e'8 r \bar "|." }
  }
}

text = \lyricmode {
\set stanza = "1."
Zas vál -- ka hřmí z~mra -- ků a tmy.
Zhoust -- la ml -- ha, slun -- ce ne -- hře -- je.
U -- vrh -- nout chtě -- jí svět do bí -- dy tmá -- ři,
čer -- ná noc zas všu -- de je.
Vzhů -- ru, bra -- tři, do bo -- je jdem,
od -- va -- ha je na -- ší zbra -- ní.
Vpřed! Bi -- jem se bez u -- stá -- ní,
brá -- ní -- me svou rod -- nou zem.
rod -- nou zem.
}

textII = \lyricmode {
\set stanza = "2."
Dr -- ží -- me stráž. Ne -- pří -- tel náš
čí -- há, trou -- fá si nás pře -- pad -- nout,
čín -- skou zem vol -- nou, vlast vel -- kou, svor -- nou __ _
za -- kout do o -- troc -- kých pout.
}

textIII = \lyricmode {
\set stanza = "3."
Od -- váž -- ný lid u -- mí se bít,
pís -- ni na -- še, do da -- le -- ka leť!
Kde -- ko -- li pot -- káš se s~čer -- ný -- mi ha -- dy,
se ze -- mě je všec -- ky smeť!
}

accompaniment = \chordmode {
  \repeat volta 3 {
    b2:m | b2:m | b8:m d4. | a2 |
    e4. d8 | d4 e4 | e4 b4:m | b2:m |
    fis2:m | fis8:m cis4.:m | fis2:m | fis2:m |
    d2 | cis2:m | cis2:m |
    fis2:m | fis2:m | b4:m e4:7 | a2 |
    b4:m e4:7 | a2 | b4:m e4:7 | a2 |
    e4. cis8:m | b4:m d4 |
  }
  \alternative {
    \volta 1,2 { e2 | e2 | }
    \volta 3 { e2 | e2 }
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
