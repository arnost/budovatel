\version "2.24.0"
\header {
        title = "Braňte mír"
        composer = "Ša Hang"
        poet = "Ša Hang, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 89. Tisk je bez akordových značek.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key a \major \tempo "Allegro marciale" 4=116
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
  cis'4. cis'8 | b8-> r b-> r | a8 cis' b a16([ fis]) | e2 | e4 r |
  e'4. cis'8 | e'8-> r e'-> r | fis'8 fis' e' cis'16([ e']) | b2 | b4 r |
  cis'8 cis'4 b8 | a4 a | b8 b4 a8 | fis4 fis | cis'16[ b] a8 e'-> r |
  cis'2-> | a4. b8 | cis'8 cis' cis'16[ b] a8 | cis'4. e'8 | fis'2 |
  b8 b4 cis'8 | e'8-> e'-> r4 | e'8 cis'16[ b] a8-> r | a2-> \bar "|."
}

text = \lyricmode {
Kdo by mo -- hl sta -- nout v~ces -- tě bou -- řím,
vi -- chr dě -- jin nik -- do ne -- za -- sta -- ví.
K~ne -- be -- sům stou -- pá náš hlas a moc -- nou ob -- ža -- lo -- bou
zní: znič -- te pod -- lá voj -- ska všech pa -- li -- čů
a v~če -- le li -- du vy -- bo -- juj -- te mír.
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \melody }
        >>
        \midi { }
}
