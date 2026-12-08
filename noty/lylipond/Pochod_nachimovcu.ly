\version "2.24.0"
\header {
        title = "Pochod Nachimovců"
        composer = "Vasilij Solovjov-Sedoj"
        poet = "N. Glejzarov"
}

melody = \fixed c' {
        \clef treble
        \time 4/4 \key d \major \tempo "Pochod" 4=126
a4 d8 fis b4 a | d'8. a16 a4 r2 | fis4 b,8 d g4 fis | b8. fis16 fis4 r2 |
\tag #'layout { <cis e>8 <d fis> <e g> <fis a> <g b> <a cis'> <b d'> <cis' e'> | }
\tag #'midi { e8 fis g a b cis' d' e' | }
\tag #'layout { <b d'>4 <fis d'>8. <e cis'>16 <d b>4 r | }
\tag #'midi { d'4 d'8. cis'16 b4 r | }
\tag #'layout { <g b>8 <fis a> <e g> <fis a> <e g b>2 | <fis a>8 <e g> <d fis> <e g> <d fis a>2 | }
\tag #'midi { b8 a g a b2 | a8 g fis g a2 | }
\tag #'layout { <cis e>8 <d fis> <e g> <fis a> <g b> <a cis'> <b d'> <cis' e'> | }
\tag #'midi { e8 fis g a b cis' d' e' | }
\tag #'layout { <b d'>4 <fis d'>8. <e cis'>16 <d b>4 r | }
\tag #'midi { d'4 d'8. cis'16 b4 r | }
a4 g8. fis16 e4 b,8( cis) | d2 r4 fis^"Sólo" |
fis2. cis'8. ais16 | fis2. fis4 | fis2. d'8. b16 | fis2. r4 |
r4 cis'8 d' e'4 d'8 cis' |
\time 2/4 d'4 b |
\time 4/4 r4 g8 a b4 a8 g | fis2. fis4^"Sbor" |
fis2. cis'8. ais16 | fis2. g8. fis16 | fis2. d'8 b | fis2 r |
\tag #'layout { r4 cis'8 <b d'> <ais e'>4 <fis d'>8 <fis cis'> | }
\tag #'midi { r4 cis'8 d' e'4 d'8 cis' | }
\tag #'layout { <g b>4 <f a>8 <e g> <d b>4 <d fis> | }
\tag #'midi { b4 a8 g b4 fis | }
\time 2/4
\tag #'layout { r4 <cis e> | }
\tag #'midi { r4 e | }
\time 4/4
\tag #'layout { <b, d>8. <cis e>16 <d fis>2 <cis fis>4 | <b, b>2 r \bar "|." }
\tag #'midi { d8. e16 fis2 fis4 | b2 r \bar "|." }
}

text = \lyricmode {
Сол -- ныш -- ко све -- тит я -- сно -- е,
здрав -- ствуй, стра -- на пре -- крас -- на -- я!
Ю -- ны -- е На -- хи -- мов -- цы те -- бе шлют при -- вет.
В~ми -- ре нет дру -- гой ро -- ди -- ны та -- кой:
путь нам о -- за -- ря -- ет точ -- но ут -- рен -- ний свет,
зна -- мя тво -- их по -- бед.
Про -- стор го -- лу -- бой, зем -- ля за кор -- мой,
гор -- до ре -- ет над на -- ми флаг От -- чи -- зны род -- ной.
Впе -- рёд мы и -- дём и с~пу -- ти не свер -- нём,
по -- то -- му, что мы Ста -- ли -- на и -- мя
в~серд -- цах сво -- их не -- сём.
}

accompaniment = \chordmode {
d1 | d | b:m | b:m | a:7 | b:m | a:9 | d | a:7 | b:m | a:7 | d |
fis | fis:7 | b:m | b:m | cis2:7 fis:7 | b2:m |
e1:m | fis | fis:7 | fis:7 | b:m | b:m | cis2:7 fis:7 | e:m b:m |
fis2:7 | b2.:m fis4 | b1:m |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \accompaniment
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
