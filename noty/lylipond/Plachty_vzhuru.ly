\version "2.24.0"
\header {
        title = "Plachty vzhůru"
        composer = "Václav Dobiáš"
        poet = "Hynek Stuchlý"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 46–47; jen melodie (1. hlas), ostatní hlasy vynechány.
% Úvodní zvolání „Hou!“ jsou v tisku akordy, zde jejich horní tón.

melody = \relative c' {
        \clef treble
        \time 4/4 \key f \minor \tempo "Nadšeně" 4=112
        \autoBeamOff
  f2. r4 | c'2. r4 | f1~ | f4 r r f,8 g |
  \repeat volta 3 {
    aes2-> f4 f8 g | aes4 f aes f | g8 g ees ees c4 ees | f f c f8 g |
    aes2 f4 f8 g | aes4 f aes f | c8 c c' aes g4 f | c8 c c' aes g2~ |
    g4 a c2~ | c4 r r c8. c16 \bar "||"
    \key f \major
    a4 f g c, | f g a f | bes8 bes f r16 f bes8 bes f r16 f |
    a2. c,8 r16 c | g'4 g d8 e f g | a2 c | bes4 c d d |
    c8-> r16 a f8 r16 a c4 c,8. c16 | g'4 g d8 e f g | a2 c | bes4 c d d |
    c8 r16 a f8 r16 a c2~ | c4 c8 r16 c c4 c | f1~ |
  }
  \alternative {
    { f4 r r f,8 g | }
    { f'4 r r2 \bar "|." }
  }
}

text = \lyricmode {
Hou! Hou! Hou! __
\set stanza = "1."
Plach -- ty vzhů -- ru, mla -- dí ná -- moř -- ní -- ci,
je -- nom ať nám bou -- ře šle -- há tvář, ho -- la hej!
my ne -- jsme tro -- seč -- ní -- ci, ví -- me o ma -- já -- ku,
zná -- me je -- ho zář! __
Ry -- chle, mo -- ře -- plav -- ci, na pa -- lu -- bu,
kdo chceš ku -- pře -- du, jen s_ná -- mi pluj,
buď -- te při nás, hvězd -- né o -- ce -- á -- ny,
do -- brý vě -- tře, v_plach -- ty na -- še duj!
Buď -- te při nás, hvězd -- né o -- ce -- á -- ny,
do -- brý vě -- tře, v_plach -- ty na -- še duj, __
v_plach -- ty na -- še duj! __
\set stanza = "2." Mo -- ře
}

textII = \lyricmode {
\repeat unfold 5 { \skip 1 }
proud ať bi -- je o ska -- li -- ska,
drž -- te kor -- mi -- dlo, loď pev -- ná je,
plu -- je s_ná -- mi k_bře -- hům no -- vé ze -- mě,
kde se ště -- stí tvo -- ří, vše se ra -- du -- je.
\repeat unfold 62 { \skip 1 }
\set stanza = "3." Zá -- ří
}

textIII = \lyricmode {
\repeat unfold 5 { \skip 1 }
slun -- ce, zá -- ří vše -- chny kvě -- ty,
zá -- ří vše -- chna o -- kna to -- vá -- ren.
Plach -- ty vzhů -- ru, pryč jsou sta -- ré svě -- ty,
s_mlá -- dím lid -- stva plu -- je na -- še rod -- ná zem.
}

accompaniment = \chordmode {
  f2.:m ees4 | f2.:m ees4 | f4:m ees f:m ees | f1:m |
  \repeat volta 3 {
    f1:m | f1:m | c1:m | f1:m |
    f1:m | des2 des:7 | c4 f:m c:m f:m | aes4 aes:7 c2 |
    e4:m a:m f ees:m | c1 |
    f2 c:7 | f1 | bes1 |
    f1 | g4:m c g:m c | f1 | bes1 |
    f1 | g4:m c g:m c | f1 | bes1 |
    f1 | c1:7 | f1 |
  }
  \alternative {
    { f1 | }
    { f1 }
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
          \new Lyrics \lyricsto "one" \textII
          \new Lyrics \lyricsto "one" \textIII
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
