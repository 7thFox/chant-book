\include "common.ly"

\paper {

  oddHeaderMarkup = \markup {
    \if \on-first-page \fill-line {
      \null
      \center-column {
        \fontsize #4 \bold "Canon for the Nativity of Christ"
      }
      \right-column {
        \fontsize #8 \bold "M1"
      }
    }
    \if \should-print-page-number \fill-line {
      \null
      \line { M1 - \fromproperty #'page:page-number-string }
    }
  }

  evenHeaderMarkup = \markup {
    \if \should-print-page-number \fill-line {
      \line { M1 - \fromproperty #'page:page-number-string }
      \null
    }
  }
}

\paper {
  my_footer = \markup {
    \fill-line {
      \fontsize #-1 \italic "Rev. 2026-12-23"
      "DRAFT"
      ""
    }
  }
  oddFooterMarkup  = #my_footer
  evenFooterMarkup = #my_footer
}

\layout {
  \context {
    \Score
    \override NonMusicalPaperColumn.line-break-permission = ##f
  }
}
\paper {
  systems-per-page = 6
}

\score {
  \layout { ragged-last = ##f }
  <<
    \new Staff <<
      \new Voice = "soprano" \relative c''
      {
        \key f \major
        \voiceOne
        \cadenzaOn
        \omit Staff.TimeSignature
        \omit Rest

        % Ode 1
        g4 g (a) bes bes2 bes4 g a2 \bar "|"
        g4 g (f) g a g (f) e2 \bar "|"

        bes'2 g4 a bes2 bes4 c bes g a2 \bar "|"
        a4 (g) a bes bes g a2 \bar "|"

        g4 (a) bes bes bes2 a \bar "|"
        g4 g g f8 ([g]) a4 g2 f2 e1 \bar "|."

        % Ode 3
        g2 (f4 e f) g a2 \bar "|"
        g4 a bes bes bes2 a2 \bar "|"

        g4 g f g a g f e2 \bar "|"
        e4 f g2 f4 e f g a2 \bar "|"

        g4 a bes2 bes4 bes a2 \bar "|"
        g2 f8 ([g]) a4 g2 f2 e1 \bar "|."

        % Ode 4
        % Ode 5
        % Ode 6
        % Ode 7
        % Ode 8
        % Ode 9
      }
      \new Voice = "alto" \relative c'
      {
        \voiceTwo
        \cadenzaOn
        \omit Rest

      }
    >>

    \new Lyrics \lyricsto "soprano" {

      \mark "Ode 1"
        Christ is born; glor -- i -- fy Him!
          \once \override LyricText.self-alignment-X = #LEFT
        Christ_is_from hea -- ven; re -- ceive Him!
      \break
        Christ is on earth; be ye lift -- ed up!
        Sing un --
          \once \override LyricText.self-alignment-X = #LEFT
        to_the_Lord, all the earth!
      \break
        And
          \once \override LyricText.self-alignment-X = #LEFT
        praise_Him_with_joy ye peo -- ple,
        For He hath glor -- i -- fied Him -- self.

      \break
      \mark "Ode 3"
        To the Son,
        Who be --
          \once \override LyricText.self-alignment-X = #LEFT
        "fore all time was born immortal of" the Fa -- ther,
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        "And in these latter days of a Virgin is" become in -- car -- nate with -- out seed,
        To Christ God
      \break
        let us cry a -- loud: "\"Thou" who hast raised our horn, ho -- ly art Thou, O "Lord!\""

      \break
      \mark "Ode 4"
        The rod of the root of Jes -- se
        And the flow -- er there -- of Christ,
        From a Vir -- gin
      \break
        Thou didst bud forth,
        From the mount cov -- ered
        With dense and shad -- dow,
      \break
        Thou didst come in -- car -- nate,
        Of a maid who
          \once \override LyricText.self-alignment-X = #LEFT
        "knew not a man, immaterial one" and God,
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        "Glory to" Thy Pow -- er, O Lord!
    }


    \new Staff <<

      \new Voice = "tenor" \relative c'
      {
        \key f \major
        \cadenzaOn
        \voiceOne
        \clef "treble_8"
        % \clef bass
        \omit Staff.TimeSignature
        \omit Rest

      }

      \new Voice = "bass" \relative c
      {
        \voiceTwo
        \cadenzaOn
        \omit Rest

      }
    >>

  >>
}