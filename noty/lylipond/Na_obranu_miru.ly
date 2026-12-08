\version "2.24.0"
\header {
        title = "Na obranu míru"
        subtitle = "Čínská bojovná píseň"
        composer = "čínská píseň, zprac. M. Munclinger"
        poet = "Miroslav Kroh"
}

melody = \fixed c' {
        \clef treble
        \time 4/4 \key f \major \tempo "Široce a klidně" 4=84
c'4^"Tenory" c' c' bes8 g | c'2 c'8 r r4 | f'4 c' c' bes8 g | f2 f8 r r4 |
\tuplet 3/2 { g4 c'4. bes8 } c'8 d' c' bes | g8 g g bes c c c c |
f4 e8 f g r r4 | c'4 c'8 g f g f d | c2 c8 r r4\fermata \bar "||"
c'8[^"Sólo" ( bes]) c'[( d']) c'4 bes8 g | c'2 c'8 r r4 | f'4 c' d'8[( c']) bes g | f2 f8 r r4 |
\tuplet 3/2 { g4 c'4. bes8 } c'8 d' c' bes | g8 g g bes c c c c |
f4 e8 f g r r4 | c'4 c'8 g f g f d | c2 c8 r r4 \bar "||"
\tempo "Poco a poco accelerando" 4=88
c'4^"Sólo s tenory" c' c' bes8 g | c'2-> c'8-> r r4 | f'4-> c' c' bes8 g |
\tag #'midi \tempo 4=92
f2-> f8-> r r4 |
\tuplet 3/2 { g4 c'4. bes8 } c'8 d' c' bes | g8-. g-. g-. bes-. c-. c-. c-. c-. |
\tag #'midi \tempo 4=96
f4 e8 f g r r4 | c'4-> c'8 g f g f d | c2 c8 r r4 \bar "||"
\tempo "Più allegro" 4=108
c'4^"Basy" c' c' bes8 g | c'2->^"Tenory" c'8-> r r4 | f'4 c' c' bes8 g | f2-> f8-> r r4 |
\tuplet 3/2 { g4 c'4. bes8 } c'8 d' c' bes |
\xNote { c'16 c' } r8 r4 \xNote { c'16 c' } r8 r4 | \xNote { c'16 c' } r8 r4 \xNote { c'16 c' } r8 r4 |
f8-> r e f g r r4 | c'4-> c'8 g f g f d |
\tag #'midi \tempo 4=90
c2^\markup { \italic "riten." } c8-> r r4 \bar "||"
\tempo "Široce a slavnostně" 4=76
c'4-- c'-- c'-- bes8 g | c'2 c'8 r r4 | f'4 c' d'8[( c']) bes g | f2 f8 r r4 |
\tuplet 3/2 { g4 c'4. bes8 } c'8 d' c' bes | g8 g g bes c c c c |
f4 e8 f g4 r | f'4-- f'8 c' bes c' bes g | f'2 f'8 r r4 \bar "|."
}

text = \lyricmode {
Zpí -- vej -- me pí -- sně mí -- ru, ra -- dost -- né pí -- sně mí -- ru!
Nad Čí -- nou vy -- šla hvěz -- da, o -- cel trys -- ká z~o -- ce -- lá -- ren
jak pra -- men vod, na -- pl -- ní vel -- kou ře -- ku mí -- ru.
Po -- kve -- te ze -- mě Čí -- na, nám kve -- te ze -- mě Čí -- na.
Do prá -- ce pů -- jdem všich -- ni jak šli s~puš -- kou bo -- jov -- ní -- ci,
my všich -- ni chcem: ať kve -- te na -- še ze -- mě Čí -- na!
Kdo chce po -- ra -- zit vál -- ku, ať vy -- rve ko -- řen vál -- ky!
Bo -- há -- če vy -- že -- ne -- me, všech -- ny je -- jich ge -- ne -- rá -- ly,
vo -- já -- kův rod ne -- chce už nik -- dy ví -- ce vál -- ku.
Kdo by chtěl vrá -- tit bí -- du, k~nám do -- mů vrá -- tit bí -- du,
za -- bít ho pů -- jdem všich -- ni: mu -- ži, že -- ny, star -- ci, dě -- ti,
tak zhy -- ne ten, kdo by chtěl vrá -- tit Čí -- ně bí -- du!
Zpí -- vej -- me pí -- sně mí -- ru, ra -- dost -- né pí -- sně mí -- ru!
Nad Čí -- nou sví -- tí hvěz -- da, sí -- la trys -- ká z~na -- šich srd -- cí
jak pra -- men vod. Na -- pl -- ní vel -- kou ře -- ku mí -- ru!
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
