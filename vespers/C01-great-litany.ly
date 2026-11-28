\include "common.ly"

#(set-global-staff-size 24)

\paper {

  oddHeaderMarkup = \markup {
    \if \on-first-page \fill-line {
      \null
      \center-column {
        \fontsize #4 \bold "Great Litany"
        "Vespers"
      }
      \right-column {
        \fontsize #8 \bold "C1"
        "Znamenny Chant"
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

        \startGroup
        s2 c2 d1
        \stopGroup
        \bar "||"
        s2 d1 d4 d1 c1 \bar "||"
        \break
        s2 c2 (d1) d4 d1 c1 \bar "||"
        \break
        \override Score.TextMark.extra-offset = #'(0 . 0.5)
        \textMark \markup
        {
          \with-color #chant_red
          \fontsize #-2
          "Help us, save us..."
        }
        s2 c2 (d e1) s2 d4 (c) s2 d2 (e1) d1 \bar "||"


        \break
        s2 c2 d1 c4 (d2 c) s2
        \stemUp
        b4 (c d1) \bar "||"


        \break
        \stemUp
        \slurDown
        s2 a2 s2 c1 (b4 c d1 c) \bar "|."

      }
      \new Voice = "ison" \relative c'
      {
        \ison

        \ison_align
        r2 r2 r1
        r2 g1 r4 r1 a1

        \ison_zero
        r2 a2 g1 r4 r1
        \ison_align
        a1

        \ison_zero
        r2 a2 r2 r1 r2 r4 r4 r2 r2 r1
        \ison_align
        g1

        \ison_zero
        r2 g2 r1 r4 r2 r2 r2 r4 r4
        \ison_align
        g1

        \ison_right
        r2 a2 r2 r1 r4 r4
        \ison_align
        g1
        \ison_right
        c1
      }
    >>

    \new Lyrics \lyricsto "melody" {

      \override LyricSpace.minimum-distance  = #7
      % \override LyricHyphen.minimum-distance = #7
      \override Lyrics.LyricText.font-size = #1

      A -- men.
      Lord have mer -- cy.
      Lord have mer -- cy.
      Lord have mer -- cy.
      To Thee, O Lord.
      A -- men.
    }
  >>
}
