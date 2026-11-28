\include "common.ly"

#(set-global-staff-size 24)

\paper {

  oddHeaderMarkup = \markup {
    \if \on-first-page \fill-line {
      \null
      \center-column {
        \fontsize #4 \bold "O Come, Let Us Worship"
        "Vespers"
      }
      \right-column {
        \fontsize #8 \bold "A1"
      }
    }
    \if \should-print-page-number \fill-line {
      \null
      \line { C1 - \fromproperty #'page:page-number-string }
    }
  }

  evenHeaderMarkup = \markup {
    \if \should-print-page-number \fill-line {
      \line { 1 - \fromproperty #'page:page-number-string }
      \null
    }
  }
}

\layout {
  \context {
    \Score
    \override NonMusicalPaperColumn.line-break-permission = ##f
  }
}

\layout {
  \context {
    \Lyrics
    \override LyricText.font-size = #1
  }
}

\score {
  % \layout { ragged-right = ##t }
  <<
    \new Staff <<
      \new Voice = "melody" \relative c'
      {
        \melody

        f2 g1 \bar "||"
        f4 f4 e4 s2 f2 s2  f4 s2 e1 \bar "|"
        e4 e4 s2 e4 (d4) s2 e4 s2  f2 s2 f4 s2 f1 \bar "|"
        c4 c4 c4 g'2 g4  g1 \bar "|"
        e4 e4 d4 e4 f2 (g2) f1 \bar "|."
      }
      \new Voice = "ison" \relative c'
      {
        \ison

      }
    >>

    \new Lyrics \lyricsto "melody"
    {
        A -- men.
          \once \override LyricText.self-alignment-X = #LEFT
        O_come,_let_us wor -- ship God our King.

      \break
          \once \override LyricText.self-alignment-X = #LEFT
        O_come,_let_us_worship_and_fall_down before Christ our King
      \break
        and God.

          \once \override LyricText.self-alignment-X = #LEFT
        O_come,_let_us_worship_and_fall_down_before
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        Christ_Himself, our King and God.


          \once \override LyricText.self-alignment-X = #LEFT
        O_come,_let_us_worship_and
      \break
        fall down be -- fore Him.
    }
  >>
}
