\version "2.24.0"
\header {
        title = "Pětiletý plán"
        composer = "Bert Augustin Dahmen"
        poet = "Sigrid Brockhause, česky Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 251. Melodie s akordovými značkami, místy s druhým
% hlasem; zapsán jen horní (melodický) hlas. Tisk je bez označení tempa.
% Akord „g zm.“ v 8. taktu platí v tisku až do konce sloky (další značka chybí).

melody = \fixed c' {
        \clef treble
        \time 4/4 \key f \major \tempo 4=108
        \autoBeamOff
        \partial 4
        \repeat volta 3 {
    a4 | c'8 a4 g8 a4 a8 a | d'8 a4 g8 a2 | d4 \tuplet 3/2 { e8 f g } a4 f8 e |
    d4 g,8 cis d4 r8 a | c'!4 a8 g a4 a8 e | a4 b8 cis' d'4. d'8 |
    bes4 g8 g g4 d | d4 a2 e'4~ | e'8 e' e'4. r8
        }
    \tuplet 3/2 { e'8 g'[( e']) } | d'2. \bar "|."
}

text = \lyricmode {
  \set stanza = "1."
  Tam hlu -- bo -- ko~v ze -- mi, kde tma vlá -- dne jen,
  tam pra -- cu -- je ha -- víř, ať noc je či den.
  A ka -- ždi -- čký den u -- hlí víc dá -- vá nám,
  vždyť pra -- cu -- je pro náš pě -- ti -- le -- tý plán.
  Pro náš plán.
}

accompaniment = \chordmode {
        \partial 4
        \repeat volta 3 {
    s4 | f2. a4 | d2:m a2:7 | d1:m |
    d4:m a4:7 d2:m | f4 c:7 f d:m | d4.:m a8:7 d2:m |
    g1:m | d2.:m g4:dim | g2.:dim
        }
    s4 | d2.:m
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
