\version "2.24.0"
\header {
        title = "Občan republiky"
        subtitle = "Píseň ze soutěže ROH"
        composer = "Karel Hába"
        poet = "Zd. Vaňorná"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 54; jen melodie (1. hlas), ostatní hlasy vynechány.
% Ve 2. sloce („vždy vy-sta-ne no-vá“) tisk přidává v 5. taktu drobnou osminu v závorce.
% Akordová značka „hm.“ v 13. taktu je zapsána jako zmenšený akord na h (h – d – f – as).

melody = \relative c' {
        \clef treble
        \time 4/4 \key f \major \tempo "Pochodem" 4=116
        \autoBeamOff
        \partial 4
  c4 | f4 f g g | a4 bes c c | d4 bes8 a g4 f | g4 a g c, |
  f4 f g g | a4 bes c c | d4 d8 e f4 d | c4 b c8 c a c |
  d4 d2 bes8 g | c4 a2 f4 | bes4 a g f | g4. a8 g c a c |
  d4 d e f | f4 c2 a4 | c4 f, d a' | g4. f8 f4 r \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Jsem vo -- ják, ob -- čan re -- pu -- bli -- ky,
chrá -- nit ji bu -- du ze všech sil,
jí za svůj ži -- vot vzdá -- vám dí -- ky,
a ta -- ké bych jej po -- lo -- žil;
za ze -- mi rod -- nou, mi -- lo -- va -- nou,
svou mat -- ku, dě -- ti, přá -- te -- le,
za ze -- mi rod -- nou, mi -- lo -- va -- nou,
svou mat -- ku, dě -- ti, přá -- te -- le.
}

textII = \lyricmode {
\set stanza = "2."
Mí bra -- tři vši -- chni svor -- ně vsta -- nou,
a ja -- ko fé -- nix z_po -- pe -- le,
vždy vy -- sta~ne no -- vá svo -- bo -- da,
když brá -- ní ji člo -- věk ze všech sil,
pří -- sa -- ha to zní vo -- já -- ko -- va,
jenž pra -- por slá -- vy po -- lí -- bil,
pří -- sa -- ha zní to vo -- já -- ko -- va,
jenž pra -- por slá -- vy po -- lí -- bil.
}

accompaniment = \chordmode {
  \partial 4 s4 |
  f2 c | f1 | bes2 g4:m d:m | g4:m g:7 c2 |
  d2:m c | f1 | d1:m | g2:7 c |
  bes2 c | f2.:6 d4:m | g4:m d:m g:m bes | g2:7 c4 f |
  bes4 d:m7 f:aug7 b:dim | g4:m7 c:7 bes:9 a:7.9- | d2:m7 bes4 g:7 | c2:7 f2 |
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
