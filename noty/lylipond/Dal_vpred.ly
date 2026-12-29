\version "2.24.0"
\header {
        title = "Dál vpřed"
        subtitle = "Řecká partyzánská"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 458–459.

melody = {
        \clef treble
        \time 4/4 \key g \minor \tempo "Pochodem" 4=116
        r2 r4 d'4 | g'8 r8 r8 d'8 g'8 r8 a'8 r8 |
        bes'8 a'8 g'8 r8 r4 d''4 | bes'8 a'8 g'2 f'8[( g'8]) |
        c''8[( bes'8]) a'8 r8 r4 f'4 | bes'4. c''8 d''4 es''4 |
        f''8[( es''8]) d''8 r8 r4 f''4 | d''8 c''8 bes'2 c''8[( d''8]) |
        es''8[( d''8]) c''8 r8 r4 g'4 | c''4. bes'8 a'4 g'4 |
        bes'8[( a'8]) g'4 c''8 r8 c''4 | g'4. fis'8 g'8[( a'8]) bes'8 c''8 |
        d''2 d''2 | es''8 d''8 c''2 a'8 r8 |
        d''8 c''8 bes'2 g'8 r8 | c''8[( bes'8]) a'8 g'8 a'8 r8 d'4 |
        g'8 r8 r4 r2 \bar "|."
}

text = \lyricmode {
        Dál vpřed a výš a stra -- chu nech,
        když z~mra -- čen zlých se __ blýsk -- ne,
        vždyť zná -- me šav -- le nás __ všech,
        vždyť puš -- ku tvá dlaň __ tisk -- ne.
        Na Pin -- dos od Ta -- ji -- ge -- tu,
        kam pů -- jde hrůz ce -- sta dlou -- há,
        po Bal -- ká -- nu jed -- na tou -- ha,
        zní __ je -- den hlas: Dál vpřed!
}

accompaniment = \chordmode {
        s1 | g1:m |
        g1:m | g1:m |
        d2.:7 f4 | bes1 |
        bes1 | g1:m |
        d2.:7 g4:m | c1:m |
        g2:m c2:m | g1:m |
        g1:m | d1:7 |
        g1:m | d1:7 |
        g1:m |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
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
