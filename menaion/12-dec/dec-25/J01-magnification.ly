\include "common.ly"

\paper {

  oddHeaderMarkup = \markup {
    \if \on-first-page \fill-line {
      \null
      \center-column {
        \fontsize #4 \bold "Magnification"
      }
      \right-column {
        \fontsize #8 \bold "J1"
      }
    }
    \if \should-print-page-number \fill-line {
      \null
      \line { J1 - \fromproperty #'page:page-number-string }
    }
  }

  evenHeaderMarkup = \markup {
    \if \should-print-page-number \fill-line {
      \line { J1 - \fromproperty #'page:page-number-string }
      \null
    }
  }
}

\paper {
    oddFooterMarkup = \markup {
    \fill-line {
      ""
      \italic "DRAFT"
      ""
    }
  }

  evenFooterMarkup = \markup {
    \fill-line {
      ""
      \italic "DRAFT"
      ""
    }
  }
}

\paper {
  systems-per-page = 6
}

\score {
  \layout { ragged-last = ##f }
  <<
    \transpose c f
    \new Staff \with { \consists Merge_rests_engraver }
    <<
      \accidentalStyle modern-cautionary
      \new Voice = "soprano" \relative c'
      {
        \voiceOne
        \cadenzaOn

        e4 (f) g2 f e
        f4 (g) a g f (e) f2
        g2 f2 f4 (e f g a2) g f2. r4

        e4 (f) g2 g g g g g g4 (e f g a g) f (e) f2
        g2 f f f f f4 (e) f (g) a1 bes2 bes a (g) f1

        e4 e e4 e2 e f1
        e4 e e4 e2
        e4 e e4 e2. e4 e2
        e4 e4 e2 e2 f1
      }
      \new Voice = "alto" \relative c'
      {
        \key c \major
        \voiceTwo
        \cadenzaOn
        \omit Staff.TimeSignature

        \textMark \markup \column
        {
          \with-color #chant_red \fontsize #-2 {
            "The choir begins at rehearsal B after the priest."
          }
          \vspace #0.5
          \fontsize #-2 "        Alto Melody"
        }

        \tweak extra-offset #'(0 . -6)
        \mark \default
        c4 (d) e2 d cis \bar "|"
        d4 (e) f e d (cis) d2 \bar "|"
        e2 d d4 (cis! d e f2) e2 d2. r4 \bar "|"

        c4 (d) e2 e e e e e e4 (c d e f e) d (cis) d2 \bar "|"
        e2 d d d d
        \break
        d4 (cis!) d (e) f1 g2 g f (e) d1 \bar "||"

        \mark \default
        c4 c c4 cis2 cis d1 \bar "||"

        \tweak extra-offset #'(-3 . 0.5)
        \textEndMark \markup {
          \fontsize #-2
          \with-color #chant_red
          "Go to beginning"
        }

        \tweak extra-offset #'(0 . -2)
        \mark \default
        c4 c c4 c2 \bar "||"

        \mark \default
        c4 c c4 c2. c4 c2 \bar "|"
        c4 c4 cis2 cis d1 \bar "|."
      }
    >>

    \new Lyrics \lyricsto "alto" {

        We mag -- ni -- fy, we mag -- ni -- fy Thee,
        O life -- giv -- er Christ,
        Who for our sakes now in the flesh
        is born of the un -- wed -- ded and most pure vir -- gin Ma -- ry.

          \once \override LyricText.self-alignment-X = #LEFT
        O_be_joyful_in_the_Lord,_all_ye_lands,_sing_praises
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        unto_His_name;_Give_glory un -- to
        His praise.

          \once \override LyricText.self-alignment-X = #LEFT
        Glory_to_the_Father,_and_to_the_Son,
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        and_to_the_Holy_Spirit._Both_now_and_ever_and_unto_ages_of_ages. A -- men.
          \once \override LyricText.self-alignment-X = #LEFT
        Alleluia,_Alleluia,
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        Alleluia,_Glory to Thee, O God.
          \once \override LyricText.self-alignment-X = #LEFT
        Alleluia,_Alleluia,_Alleluia,_Glory to Thee, O God.
    }

    \transpose c f
    \new Staff \with { \consists Merge_rests_engraver }
    <<
      \accidentalStyle modern-cautionary
      \new Voice = "tenor" \relative c'
      {
        \key c \major
        \cadenzaOn
        \voiceOne
        % \clef "treble_8"
        \clef bass
        \omit Staff.TimeSignature

        g2 c a a
        a4 (c) c c a2 a
        a2 a a2. (c4 ~ c2) c2 a2. r4

        c2 c c c c c c c1 ~ c2 a2 a2
        a2 a a a a a a4 (c) c1 d2 d d (cis2) a1

        g4 g g4 a2 a a1
        g4 g g4 g2
        g4 g g4 g2. g4 g2
        g4 g4 a2 a a1


      }

      \new Voice = "bass" \relative c
      {
        \voiceTwo
        \cadenzaOn
        \omit Staff.TimeSignature

        c2 c d a2
        d4 (c) <f f,> c d (a) d2
        cis2 d d4 (a d cis <f f,>2) cis2 d2. r4

        c2 c c c c c c c1 (f4 c) d (a) d2
        cis2 d d d d
        d4 (a) d (cis) f,1 g2 g a (a) d1

        c4 c c4 a2 a d1
        c4 c c4 c2
        c4 c c4 c2. c4 c2
        c4 c4 a2 a d1
      }
    >>

  >>
}