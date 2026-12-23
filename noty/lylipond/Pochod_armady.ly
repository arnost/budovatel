\version "2.24.0"
\header {
        title = "Pochod armády"
        composer = "Josef Stanislav"
        poet = "Jan Dolina"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 124–125. Malé noty c pod pomlkami
% v taktech 10 a 11 a akord „(d)“ v předposledním řádku vynechány.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key f \major \tempo "Pochodem" 4=116
        \autoBeamOff
  a4 g8 f bes bes a g | c'2 r8 c' d' e' | f'4 c' bes a | g8. g16 fis8 a g4 d |
  g4 g a8 a bes c' | d'2 r8 d' bes a | g4. g8 g g f a | g4 bes8 d' c'4 c |
  \mark \markup { \small "Refrén" }
  d4 d e e | f4 a8 d' c'4 r | g8 g bes d' c'4 r | a8 c' e' d' c'4 c |
  d8. d16 d8 bes d4 e | f8 f a bes c' f' e' d' | c'2 r8 es' d' c' |
  bes2 r8 g a bes | a4 d' g c' | f'4 r r2 \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Den po dni zem se mě -- ní v_ráj,
my spo -- lu jdem svou zbra -- ní chrá -- nit čes -- ký kraj.
Kdo na -- ši ze -- mi chtěl by rvát,
ten naj -- de nás, jak o -- ce -- lo -- vá hráz bu -- dem stát.
Máš v_pa -- ži sí -- lu, tak zved -- ni zbraň,
puš -- ku po bo -- ku,
za -- braň ú -- to -- ku,
dost ná -- si -- lí a zra -- dě pla -- ti -- li jsme daň.
Kde trub -- ka zní,
pojď ta -- ké s_ní,
před hrů -- zou vál -- ky lid svůj chraň!
}

textB = \lyricmode {
\set stanza = "2."
Dnes kaž -- dý prá -- ci má i chléb,
dnes ce -- lou ze -- mí moc -- ně du -- ní prá -- ce tep.
Vstal k_dí -- lu náš lid bo -- ha -- týr,
je na -- ší ctí se zbra -- ní při něm stát,
chrá -- nit mír.
}

accompaniment = \chordmode {
f2 c:7 | f2 c:7 | f2 d:7 | g4:m d:7 g2:m |
g2:m d:7 | g1:m | g1:7 | c4 g:m7 c2:7 |
g2:m c:7 | f1 | c1:7 | f2 c:7 |
g2.:m c4:7 | d4:m a:m f e | f2 d:7 |
g2.:m bes4:m | f4 d g:7 c:7 | f1 |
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
