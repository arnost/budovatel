\version "2.24.0"
\header {
        title = "Pochod hornických učňů"
        composer = "Vítězslav Juřina"
        poet = "Erich Sojka"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 62–63; jen melodie (1. hlas) a akordové značky.

melody = \fixed c {
        \clef treble
        \time 2/2 \key g \major \tempo 2=58
        \autoBeamOff
  \partial 2 d''4 b'4 |
  \repeat volta 2 {
    g'2 g'2 | a'2 b'2 | g'2 d'2 | r2 d''4 b'4 |
    g'4 r8 g'8 g'4 g'4 | fis'2 g'2 | a'1 | r2 c''4 a'4 |
    fis'2 fis'2 | g'2 a'2 | g'2 fis'2 | r2 c''4 a'4 |
    fis'4 r8 fis'8 fis'4 fis'4 | e'2 c''2 | b'1 |
    r2 d''4 b'4 | g'2 g'2 | a'2 b'2 | g'2 d'2 | r2 d''4 b'4 |
    gis'4 r8 gis'8 gis'4 gis'4 | a'2 b'2 | c''2 r2 | r2 a'4 e''4 |
    c''4 r8 c''8 c''4 c''4 | c''4 r4 b'4 d''4 | g'4 r8 g'8 g'4 g'4 | g'4 r4 b'4 g'4 |
    e'4 r8 e'8 e'4 e'4 | fis'2 a'2 | g'2 r2 | R1 \bar "||"
    \key c \major
    c'2 e'2 | g'2 c''2 | b'4. a'8 g'4. f'8 | e'2 g'2 | d'2 r2 | r2 g'2 | c'2 r2 |
    r4 g'4 a'4 g'4 | c'2 e'2 | g'2 c''2 | b'4. a'8 g'4. f'8 | e'2 g'2 | d'2 r2 | r2 e'2 | c'2 r2 |
    r4 c'4 d'4 e'4 | f'2 f'2 | g'2 a'2 | g'4. f'8 e'4. f'8 | g'4 c'4 d'4 e'4 |
    f'2 f'2 | g'2 a'2 | g'2 r2 |
    \tag #'midi { \tempo 2=48 }
    r4^\markup { \italic "rit. ad lib." } g'4 a'4 g'4 |
    \tag #'midi { \tempo 2=58 }
    c'2 e'2 |
    g'2 c''2 | d''4. c''8 b'4. a'8 | g'2 c''2 | d'2 r2 | r2 g'2 |
  }
  \alternative {
    { c''1~ | c''4 r4 r2 | r2 d''4 b'4 | }
    { c''1~ | c''4 r4 r2 \bar "|." }
  }
}

text = \lyricmode {
\set stanza = "1."
Ať si kdo chce co chce ří -- ká, ať si mam -- ka sl -- zy u -- tí -- rá,
já se u -- čím na hor -- ní -- ka, ten dnes svět svou pra -- cí pod -- pí -- rá.
Do pře -- ko -- pu, do ru -- bá -- ní, se sbí -- ječ -- kou v_dla -- ni, s_ky -- lo -- fem,
fá -- rám s_par -- tou kaž -- dý den pl -- nit lid -- stva dáv -- ný sen,
v_no -- vý ráj pro -- mě -- nit sta -- rou zem.
Ze ša -- chet se ráz -- ně o -- zý -- vá: Zdař Bůh, Zdař Bůh!
Hor -- ni -- čtí uč -- ni zdra -- ví v_ryt -- mu kla -- di -- va: Zdař Bůh, Zdař Bůh!
To jsou ti mla -- dí, kte -- ří po -- cho -- pi -- li hned, že hor -- ník mu -- sí s_do -- bou vpřed,
a že jen prá -- ce, prá -- ce pro -- spí -- vá: Zdař Bůh! __
\set stanza = "2." Ať si Bůh! __
}

textB = \lyricmode {
\skip 1 \skip 1
\set stanza = "2."
kdo chce co chce pra -- ví, ha -- ví -- řem už na -- vždy zů -- sta -- nu,
to je pro mne ži -- vot pra -- vý, pod ze -- mí ve svět -- le ka -- ha -- nu.
Re -- pu -- bli -- ka od nás če -- ká u -- hlí, prá -- ci, sí -- lu, nad -- še -- ní,
pro -- to s_chu -- tí do do -- lů, vši -- chni mla -- dí pos -- po -- lu,
ať se v_ráj už br -- zy pro -- mě -- ní.
}

accompaniment = \chordmode {
  \partial 2 g2 |
  \repeat volta 2 {
    g1 | a2:m7 d2:7 | g1 | g1 |
    g1 | d2:7 g2 | d1 | d1 |
    d1:7 | d1:7 | d1:7 | d1:7 |
    d1:7 | c2 c2:m | g1 |
    g1 | g1 | a2:m7 d2:7 | g1 | g1 |
    e1:7 | a2:m e2 | a1:m | a1:m |
    a1:m | a2:m d2:7 | g1 | g1 |
    c1 | d1:7 | g1 | g1:7 |
    c1 | c1 | g1:7 | c1 | d1:m | g1:7 | c2 f2 |
    c2 g2:7 | c1 | c1 | g1 | c1 | d1:m | g1:7 | c1 |
    c1 | f1 | c2 f2 | c1 | c1 |
    f1 | c2 f2 | g2:7 g2:dim |
    g1:7 |
    c1 |
    c1 | f2 g2:7 | c2 a2:m | d2:m f2:m | g1:7 |
  }
  \alternative {
    { c1 | c1 | c2 g2 | }
    { c1 | c1 | }
  }
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \removeWithTag #'midi \melody }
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
