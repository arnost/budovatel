\version "2.24.0"
\header {
        title = "Armádě"
        composer = "Paraškev Chadžijev"
        poet = "B. Rajnov, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 140. Tisk je dvojhlasý; zde jen horní
% (melodický) hlas.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key aes \major \tempo "Nepříliš rychle" 4=96
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
        \partial 4. c8 f8 g8 |
        aes4. c'8 bes8. aes16 g8 bes8 | aes4 f4 r8 es8 aes8 bes8 |
        c'4. c'8 des'8. c'16 bes8 des'8 | c'2~ c'8 \breathe c'8 c'8 des'8 |
        \repeat volta 2 {
          es'4. c'8 f'8. es'16 des'8 c'8 | des'4 bes4 r8 g8 aes8 bes8 |
          c'4.( es'16) des'16 c'8 bes8 aes8 g8 |
        }
        \alternative {
          { f2~ f8 c'8 c'8 des'8 | }
          { f2~ f8 \bar "|." }
        }
}

text = \lyricmode {
Ty v~bo -- jích zlých zas, li -- de, dny své ži -- ješ, v~zá -- ko -- pech
tří -- máš puš -- ku, mí -- říš v~cíl. Sta -- teč -- ně
za svou svo -- bo -- du se bi -- ješ a zá -- pa --
síš o ži -- vot ze všech sil. Sta -- teč -- ně sil.
}

accompaniment = \chordmode {
        \partial 4. s4. |
        f2:m bes2:m | f2:m f8:m es4.:7 | aes2 es2:7 | aes1 |
        \repeat volta 2 {
          f1:7 | bes2:m bes8:m c4.:7 | f2:m bes4:m c4:7 |
        }
        \alternative {
          { f1:m | }
          { f2:m f8:m }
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
