\version "2.24.0"
\header {
        title = "Oj, vy hory, vy balkánské hory"
        subtitle = "Památce G. Dimitrova"
        composer = "F. Maslov"
        poet = "J. Belinskij, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 27–28. Sbor je v tisku čtyřhlasý (dva hlasy v houslovém,
% dva v basovém klíči), zde jen melodie (horní hlas). Ve 2. části refrénu drží část sboru nad melodií „Hej“ (g'' celá
% a čtvrťová, pak a''), to je vynecháno; v 10. taktu je melodií hlas e''–d''–a'.
% V 3. taktu má v tisku poslední d' čtvrťovou hodnotu bez praporku (takt by měl 9/8), zde osmina jako v 1. taktu.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Mírně, postupně rozšiřovat" 4=84
        \autoBeamOff
        \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
  r2 r4 e8^"Solo" fis |
  g4 fis8 e a4 e8 fis | g8[( fis16 g]) e2 e8 fis |
  g4 a8 b a4 fis8 d | g4 g2 b8^"Sbor" e' |
  d'4 b8 c' d'4 e'8 d' | c'4( d') b b8 a |
  e4 e8 fis c'8[( b]) a fis |
  b4 b2 \tempo "Široce" 4=72 b8 e' |
  d'4 b8 c' d'8[( e']) f' e'16[( d']) | e'4( d') a c'8 e' |
  d'4 d'8 c' b4 b8 a | b4 e'2. \bar "|."
}

text = \lyricmode {
Oj, vy ho -- ry, vy bal -- kán -- ské ho -- ry, sněž -- né
vý -- ši -- ny s~les -- na -- tým klí -- nem, chmur -- ně
vrou -- bí -- te zem, pl -- nou ža -- lu, když se
lou -- čí -- te s~nej -- draž -- ším sy -- nem, chmur -- ně
vrou -- bí -- te zem, pl -- nou ža -- lu, když se
lou -- čí -- te s~nej -- draž -- ším sy -- nem.
}

accompaniment = \chordmode {
  s1 |
  e2:m a2:m | e1:m |
  e2:m a4:m d4 | g2. c4 |
  g2. e4:7 | a4:m d4 g2 |
  c2 a2:m | e2.:m c4 |
  g1 | c4 e4:7 a2:m |
  g1 | g4 e2.:m |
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
