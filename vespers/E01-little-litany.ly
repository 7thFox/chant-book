\include "common.ly"

#(set-global-staff-size 24)

\paper {

  oddHeaderMarkup = \markup {
    \if \on-first-page \fill-line {
      \null
      \center-column {
        \fontsize #4 \bold "Little Litany"
        "Vespers"
      }
      \right-column {
        \fontsize #8 \bold "E1"
        "Znamenny Chant"
      }
    }
    \if \should-print-page-number \fill-line {
      \null
      \line { E1 - \fromproperty #'page:page-number-string }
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
    \Lyrics
    \override LyricText.font-size = #1
  }
}

\layout {
  \context {
    \Score
    \override SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/2)
  }
}

\score {
  \layout { ragged-right = ##t }
  <<
    \new Staff <<
      \new Voice = "melody" \relative c'
      {
        \melody

        \bar ".|:"
        s2 d2 (c4) s2 d4 s2 e2 d2 s2 \bar ":|."

        \break
        s2 c4 (d) s2 e2 s2 d4 (c) s2 d2 s2 \bar "||"

        \break
        s2 c2 d1 s2 \bar "|."

      }
      \new Voice = "ison" \relative c'
      {
        \ison

        r2 a2 r4 r2 r4 r2 r2 a2 r2

        r2 a4 r4 r2 r2 r2 r4 r4 r2 g2 r2

        r2 g2
        \ison_align
        g1 r2
      }
    >>

    \new Lyrics \lyricsto "melody" {

      \override LyricSpace.minimum-distance  = #7
      \override LyricHyphen.minimum-distance = #3
      \override Lyrics.LyricText.font-size = #1

      Lord have mer -- cy.
      To Thee, O Lord.
      A -- men.
    }
  >>
}
