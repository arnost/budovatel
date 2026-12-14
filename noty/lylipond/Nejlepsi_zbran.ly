\version "2.24.0"
\header {
        title = "Nejlepší zbraň"
        composer = "Karel Reiner"
        poet = "Michal Sedloň"
}

% Sloka a první dva verše refrénu jsou jednohlasé; sborový refrén je v tisku
% dvojhlasý, spodní hlas v něm odpovídá („tvoje zbraň“, „není ta“ apod.).
% \melody je zápis podle tisku, \linka je zpívaná linka (horní hlas doplněný
% o odpovědi spodního hlasu), k ní je podložen text a hraje se v MIDI.

sloka = \fixed c' {
  d8^"Sólo" f e d | a gis a4 | e8 g!4 f8 | \slurDotted d4( a,4) |
  d8 f e d | a gis a4 | e8 g!4 f8 | d2 |
  d'4 c' | bes a | g8 bes a g | a4 d | d'4 cis' |
  c'!4 bes | a8 c' bes a | bes2 | d'4 c' | bes a |
  g8 bes a g | a4 d | d'4 cis' | c'!4 bes | a8 c' bes a | g2 |
  d8 f e d | a gis a4 |
}

melody = \fixed c' {
  \clef treble
  \time 2/4 \key d \minor \tempo "Mírně rychle" 4=104
  \repeat volta 5 {
    \sloka
    e8 g!8~ \tweak font-size #-3 g8 f8 | d4 a, |
  }
  \alternative {
    {
      d8 f e d | a gis a4 | e8 g!4 f8 |
      d8 r <bes d'>^"Sbor" <a c'> |
      << { \voiceOne <g bes>2~ } \new Voice { \voiceTwo r4 d8 d } >> \oneVoice |
      <g bes>4 q8 <d a> |
      << { \voiceOne g4 r } \new Voice { \voiceTwo bes,4 d8 d } >> \oneVoice |
      << { \voiceOne r4 <f a>8 <g bes> } \new Voice { \voiceTwo g8 r s4 } >> \oneVoice |
      <f a>4 q | <e c'> <g bes> | <f a> r | r <bes d'>8 <a c'> |
      << { \voiceOne <g bes>4 r } \new Voice { \voiceTwo r4 d8 d } >> \oneVoice |
      << { \voiceOne r4 <g bes>8 <d a> } \new Voice { \voiceTwo g8 r s4 } >> \oneVoice |
      << { \voiceOne g2~ } \new Voice { \voiceTwo bes,4 d8 d } >> \oneVoice |
      g4 <f a>8 q | q4 q | q <e g> | <d f> r | r2 |
    }
    {
      d8^\markup { \italic "rit." } f e d | d'8-> bes-> g-> r |
      \tempo "a tempo" 4=104
      f8 a g e | d4 <bes d'>8\ff^"Sbor" <a c'> |
    }
  }
  \repeat volta 2 {
    << { \voiceOne <g bes>2~ } \new Voice { \voiceTwo r4 d8 d } >> \oneVoice |
    <g bes>4 q8 <d a> |
    << { \voiceOne g4 r } \new Voice { \voiceTwo bes,4 d8 d } >> \oneVoice |
    << { \voiceOne r4 <f a>8 <g bes> } \new Voice { \voiceTwo g4 s4 } >> \oneVoice |
    <f a>4 q | <e c'> <g bes> | <f a> r | r <bes d'>8 <a c'> |
    << { \voiceOne <g bes>2~ } \new Voice { \voiceTwo r4 d8 d } >> \oneVoice |
    <g bes>4 q8 <d a> |
    << { \voiceOne g2~ } \new Voice { \voiceTwo bes,4 d8 d } >> \oneVoice |
    g4 a8 bes | a8. <a f'>16 q8 q | q4 <g e'> | <f d'>2~ |
  }
  \alternative {
    { q8 r <bes d'> <a c'> | }
    { <f d'>8 r r4 \bar "|." }
  }
}

linka = \fixed c' {
  \time 2/4 \key d \minor \tag #'midi { \tempo 4=104 }
  \repeat volta 5 {
    \sloka
    e8 g!8~ g8 f8 | d4 a, |
  }
  \alternative {
    {
      d8 f e d | a gis a4 | e8 g!4 f8 |
      d8 r d' c' | bes4 d8 d | bes4 bes8 a | g4 d8 d | g8 r a bes |
      a4 a | c' bes | a r | r d'8 c' | bes4 d8 d | g8 r bes a |
      g4 d8 d | g4 a8 a | a4 a | a g | f r | r2 |
    }
    {
      \tag #'midi { \tempo 4=88 } d8 f e d | d' bes g r |
      \tag #'midi { \tempo 4=104 }
      f8 a g e | d4 d'8 c' |
    }
  }
  \repeat volta 2 {
    bes4 d8 d | bes4 bes8 a | g4 d8 d | g4 a8 bes |
    a4 a | c' bes | a r | r d'8 c' |
    bes4 d8 d | bes4 bes8 a | g4 d8 d | g4 a8 bes |
    a8. f'16 f'8 f' | f'4 e' | d'2~ |
  }
  \alternative {
    { d'8 r d' c' | }
    { d'8 r r4 }
  }
}

textA = \lyricmode {
\set stanza = "1."
Puš -- ko, ty jsi druž -- ka má, slou -- žíš mi skro -- mně,
do bo -- je až pů -- jdu já, o -- chrá -- níš mě.
Dě -- lá se mnou pří -- sko -- ky a zte -- če,
plí -- ží se i se mnou po ze -- mi,
když jí vě -- nu -- ji jen tro -- chu pé -- če,
přes -- nou střel -- bou se mi od -- mě -- ní.
\set stanza = "1.–4."
Kdo o lep -- ší zbra -- ni ví, o -- táz -- ku kla -- du,
jen ať se s~ní vy -- ta -- sí bez od -- kla -- du.
Tvo -- je zbraň, tvo -- je zbraň ne -- ní ta, ne -- ní ta,
me -- zi vše -- mi zbra -- ně -- mi,
kte -- rá dnes, kte -- rá dnes u -- há -- jí, u -- há -- jí
sa -- ma mír na -- ší ze -- mi.
\set stanza = "5."
tou -- to zbra -- ní Sta -- lin je, mír nám u -- brá -- ní! Nej -- lep --
ší, nej -- lep -- ší na -- še zbraň na -- še zbraň
me -- zi vše -- mi zbra -- ně -- mi,
kte -- rá mír, kte -- rá mír u -- há -- jí, u -- há -- jí,
to je Sta -- li -- no -- vo ve -- de -- ní! Nej -- "lep-"
}

textB = \lyricmode {
\set stanza = "2."
Ne -- ní nad můj sa -- mo -- pal, ne -- dám ho za nic,
zbraň ji -- nou já rád bych znal, kte -- rá je víc.
Sa -- mo -- pal se leh -- ce v~ru -- kou no -- sí,
žá -- dné pře -- si -- ly se ne -- bo -- jí,
ja -- ko ži -- to ne -- přá -- te -- le ko -- sí,
se -- be -- víc ať se jich vy -- ro -- jí.
}

textC = \lyricmode {
\set stanza = "3."
Kdy -- bych vám měl po -- vě -- dět o lep -- ší zbra -- ni,
vy -- be -- ru si ku -- lo -- met bez vá -- há -- ní.
Ku -- lo -- met -- ník ten u -- dat -- ně stří -- lí,
po -- stra -- chem je ne -- přá -- tel -- ských čet,
pě -- ší druž -- stvo v~bo -- ji má dost sí -- ly,
když má ve svém stře -- du ku -- lo -- met.
}

textD = \lyricmode {
\set stanza = "4."
U -- hně -- te, jsem tan -- ki -- sta, na tan -- ku je -- du,
je -- du ces -- ta ne -- ces -- ta, jen ku -- pře -- du.
Přes pa -- leb -- nou clo -- nu pro -- dí -- rá se
tank můj k~ne -- přá -- tel -- ské li -- ni -- i,
va -- lí se na o -- ce -- lo -- vých pá -- sech,
pě -- šá -- ci se za ním u -- kry -- jí.
}

textE = \lyricmode {
\set stanza = "5."
Ze všech zbra -- ní na svě -- tě, co jich jen znám, __ _
sa -- ma žá -- dná ne -- by -- la plat -- ná by nám,
o lid kdy by -- chom se ne -- o -- pře -- li,
o lid, kte -- rý bu -- du -- je svou zem,
a kdy -- by -- chom všich -- ni ne -- vě -- ři -- li,
za prav -- du, za mír že bo -- ju -- jem.
\set stanza = "5."
V~tom -- to bo -- ji má -- me zbraň,
\set ignoreMelismata = ##t
před zká -- zou svět
\unset ignoreMelismata
brá -- ní,
}

accompaniment = \chordmode {
  \repeat volta 5 {
    d2:m | d:m | a:7 | d:m | d:m | d:m | a:7 | d:m |
    d | d | g:m | d | d |
    d | d | g:m | d | d |
    g:m | d | d | d | d | g:m |
    d:m | d:m | a:7 | d:m |
  }
  \alternative {
    {
      d:m | d:m | a:7 | d:m |
      g:m | g:m | g:m | g:m | f | c:7 | f | f |
      g:m | g:m | g:m | g:m | d:m/a | a:7 | d:m | d:m |
    }
    { d:m | g:m | d4:m/a a:7 | d2:m | }
  }
  \repeat volta 2 {
    g:m | g:m | g:m | g:m | f | c:7 | f | f |
    g:m | g:m | g:m | g:m | d:m/a | a:7 | d:m |
  }
  \alternative {
    { d:m | }
    { d:m }
  }
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" <<
            \new Voice = "one" { \autoBeamOff \melody }
            \new NullVoice = "slova" { \set melismaBusyProperties = #'(tieMelismaBusy) \removeWithTag #'midi \linka }
          >>
          \new Lyrics \lyricsto "slova" \textA
          \new Lyrics \lyricsto "slova" \textB
          \new Lyrics \lyricsto "slova" \textC
          \new Lyrics \lyricsto "slova" \textD
          \new Lyrics \lyricsto "slova" \textE
        >>
        \layout {
          line-width = 18.0\cm
          \context { \Score \override SpacingSpanner.base-shortest-duration = #(ly:make-moment 1/16) }
        }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \accompaniment
          \new Voice { \linka }
        >>
        \midi { }
}
