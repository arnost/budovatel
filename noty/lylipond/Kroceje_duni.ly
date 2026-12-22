\version "2.24.0"
\header {
        title = "Kročeje duní"
        subtitle = "Píseň ze soutěže ROH"
        composer = "Miroslav Krejčí"
        poet = "Zd. Vaňorná"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 80–81; mužský sbor (tenor, bas) bez akordových značek.
% Zapsána jen melodie (1. tenor), v klíči treble_8 ve znějící výšce (tisk: houslový klíč).

melody = \transpose c' c \fixed c {
        \clef "treble_8"
        \time 2/4 \key es \major \tempo "Pochodem" 4=112
        \autoBeamOff
  es'8\p es'8 f'4 | g'4 g'4 | f'4 d'4 | bes4 r4 |
  g'8\< g'4 as'8\! | bes'8\> as'8 g'4 | f'2\! | R2 |
  bes'8\mf bes'8 g'4 | c''4 c''4 | bes'4 g'4 | f'4 r8 g'8 | a'4.\< bes'8 | d''8 c''8 c''4\! |
  bes'2 | r4 bes'4\f | c''4 d''4 | es''4 c''4 | bes'8 c''8 bes'4 |
  r4 as'4 | g'4 g'4 | as'4. bes'8 | c''4 f'4 |
  R2 | as'8\< g'4 f'8 | g'4 es'4 | as'4 bes'4\! |
  c''4 d''4\ff | f''4 es''4 | bes'4 g'4 | f'2 | es'4 r4 \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Kro -- če -- je du -- ní o dlaž -- bu, vo -- já -- ci po -- cho -- du -- jí,
při -- tisk -- li rá -- mě na paž -- bu a ráz -- ně pro -- zpě -- vu -- jí:
Jsme ho -- ši stat -- ní, ve -- se -- lí, svou ze -- mi rá -- di má -- me,
se svý -- mi dru -- hy, přá -- te -- li, své mlá -- dí vy -- zpí -- vá -- me.
}

textB = \lyricmode {
\set stanza = "2."
Se si -- lou spoj -- me od -- va -- hu, bez -- prá -- ví po -- ko -- ří -- me,
za re -- pu -- bli -- ku, za Pra -- hu i mlá -- dí po -- lo -- ží -- me.
Před ne -- pří -- te -- lem ne -- couv -- nem a ne -- sklo -- ní -- me zbra -- ně,
k_pří -- sa -- ze v_du -- chu bo -- jov -- ném náš vo -- ják zve -- dá rá -- mě.
}

textC = \lyricmode {
\set stanza = "3."
Brá -- ni -- ti lid a ot -- či -- nu, čest tvé -- ho po -- ko -- le -- ní,
za -- brá -- nit škůd -- ců zlo -- či -- nu, od -- vrá -- tit pu -- sto -- še -- ní.
Ví -- těz -- ství čes -- ké při -- ne -- se svor -- nos -- ti zdár -- ná sí -- la,
pyš -- ně vždy vlaj -- ka vze -- pne se, ta mod -- rá ru -- do -- bí -- lá.
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
          \new Lyrics \lyricsto "one" \textC
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \melody }
        >>
        \midi { }
}
