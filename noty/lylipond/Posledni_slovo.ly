\version "2.24.0"
\header {
        title = "Poslední slovo"
        composer = "Kim Sun-Nam"
        poet = "Lim-Hua, český text J. Urban"
        arranger = "upravil J. Kapr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 114. Tisk je sborová úprava (J. Kapr);
% dvoutaktová instrumentální předehra a závěrečný bas (ppp) vynechány.
% T. 1–7 (v tisku t. 3–9): text vede spodní hlas (slova pod osnovou, „V srdci svém“ jen v něm),
% horní hlas ho o dobu později napodobuje převážně na jednom tónu – zapsán spodní hlas.
% Od t. 8 („Rozbils nám…“) zpívají hlasy společně v akordech – zapsán horní hlas.
% 2. sloka je v tisku jen jako text pod notami.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key g \major \tempo "Táhle, vážně" 4=60
  g8. g16 g4 | fis8. d16 b,4 | b,8. b,16 b4 | b8. b16 a4 | g8. b16 g4 |
  es8. es16 g8. d16 | dis4. r8 |
  b,8. b,16 e4 | fis8. d16 b4 |
  \tempo "rallent." 4=50
  b8. e'16 e'4\fermata | g8. g16 e4 | r2 \bar "|."
}

text = \lyricmode {
  Hr -- din -- ství smr -- ti tvé ná -- rod zná věč -- ně ctít.
  V_srd -- ci svém na -- vždy chcem tě mít.
  Roz -- bils nám pou -- ta zlá, v_nichž měl náš ná -- rod žít.
}

accompaniment = \chordmode {
  e2:m | b2:m | b2:7 | a2:m | e2:m | c4:m g4 | b2:7 |
  e2:m | b4:m b4 | e2:m | e2:m | s2 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \melody }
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
