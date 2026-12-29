\version "2.24.0"
\header {
        title = "Partyzánský tanec"
        composer = "Kim Sun-Nam"
        poet = "Pak San-Un, český text J. Urban"
        arranger = "upravil J. Kapr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 113–114. Tisk je sborová úprava (J. Kapr):
% horní hlas zvolává slova („Ej, sem přátelé!“) převážně na jednom tónu, nižší hlasy zpívají
% „la la“; zapsán jen horní hlas (v taktech bez slov s „la“ podle tisku), ostatní vynechány.
% T. 2: v tisku půlová nota bez tečky svázaná s osminou (jen 3 doby) – doplněno na půlovou
% s tečkou jako v t. 4 a 8. T. 3: horní hlas drží f'' bez slabiky (slova „Sem přáte-“ až od 3. doby).
% Značky „F 5/2“ a „D 5/2“ přepsány jako sus2, „F 8“ (t. 9) jako F.
% MIDI: po „Dal segno“ se hraje ještě jednou t. 3–6 a 3. volta (do koruny).

aMain = \fixed c' {
  f'2 f'4 f'8 f' | f'2.~ f'8 r8 |
  f'8.( c'16) c'8 d' c' d' d' d' | d'8( e'16 d') c'8 c' d' e'16( d') a8 r8 |
}
aEnd = \fixed c' { f'2 f'4 f'8 f' | f'8 f'4 f'8 f' f' f' r8\fermata }

melody = \fixed c' {
        \clef treble
        \time 4/4 \key f \major \tempo "Vesele" 4=132
  f'2 f'4 f'8 f' | f'2.~ f'8 r8 |
  \mark \markup { \musicglyph "scripts.segno" }
  \repeat volta 3 { \aMain }
  \alternative {
    \volta 1,2 { f'2 f'4 f'8 f' | f'2.~ f'8 r8 | }
    \volta 3 { \aEnd \bar "||" }
  }
  \repeat volta 2 {
    f4 f8 f f f f r8 | bes4 bes8 bes bes bes c'! bes |
    g4 g8 g g g g r8 | c'4 c'8 c' c' c' d' c' |
    a4 a8 a a a a r8 | d'4 d'8 d' d' d' e' d' |
  }
  \alternative {
    { c'4 c'8 c' c' c' c' r8 | }
    { c'4 c'8 c' c' r8 c'8 c'16 d' | f'2 f'4 f'8 f' |
      f'1 \mark \markup \small "Dal segno" \bar "||" }
  }
  \tag #'midi { \aMain \aEnd }
}

text = \lyricmode {
  Ej, sem přá -- te -- lé! __
  "" Sem přá -- te -- lé! __
  la la la la la la la
  la __ la la la la la
  Ej, sem přá -- te -- lé! __
  Z_nás v_tan -- ci kdo nej -- dé -- le vy -- dr -- ží!
  la la la la la la
  la la la la la la la
  la la la la la la
  la la la la la la la
  la la la la la la
  la la la la la la la
  la la la la la la
  la la la la la la la
  Ej, sem přá -- te -- lé!
}

aChords = \chordmode { f4 f4:7 f2 | f4 f2.:sus2 | f1:6 | d1:sus2 | }
eChords = \chordmode { f1 | f1 | }
accompaniment = \chordmode {
  s1 | s1 |
  \repeat volta 3 { \aChords }
  \alternative {
    \volta 1,2 { d1:m7 | d1:m7 | }
    \volta 3 { \eChords }
  }
  \repeat volta 2 { des1 | ges1 | es1 | as1 | f1 | bes1 | }
  \alternative {
    { as1 | }
    { f1 | d1:m7 | d1:m7 | }
  }
  \tag #'midi { \aChords \eChords }
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \removeWithTag #'midi \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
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
