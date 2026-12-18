\include "common.ly"

#(set-global-staff-size 28)

\paper {

  oddHeaderMarkup = \markup {
    \if \on-first-page \fill-line {
      \null
      \center-column {
        \fontsize #4 \bold "O Come, Let Us Worship"
      }
      \right-column {
        \fontsize #8 \bold "E2"
      }
    }
    \if \should-print-page-number \fill-line {
      \null
      \line { E2 - \fromproperty #'page:page-number-string }
    }
  }

  evenHeaderMarkup = \markup {
    \if \should-print-page-number \fill-line {
      \line { E2 - \fromproperty #'page:page-number-string }
      \null
    }
  }
}

\score {
  \layout {ragged-last = ##f}
  <<
    \new Staff <<
      \new Voice = "soprano" \relative c'' {
        \key f \major
        \voiceOne
        \cadenzaOn
        \omit Staff.TimeSignature

        bes4 bes4 a2 bes2 \bar "|"
        bes4 bes4 bes4 bes4 bes a2 \bar "|"
        s4 a4 s4 a s4 bes2 (a) s4 g1 \bar "|."
      }
      \new Voice = "alto" \relative c' {
        \voiceTwo
        \cadenzaOn

        g'4 g fis2 g
        g4 g g g g fis2
        s4 fis4 s4 fis s4 g2 (fis) s4 e1
      }
    >>

    \new Lyrics \lyricsto "soprano" {
          \once \override LyricText.self-alignment-X = #LEFT
          \markup
          {
            O come, let us worship and fall down
          }
          be -- fore Christ,


          \once \override LyricText.self-alignment-X = #LEFT
        O_Son_of_God

          \once \override LyricText.self-alignment-X = #LEFT
        \markup {
          \column {
            "1."
            "2."
            "3."
          }
          \column {
            "Who didst rise from the dead,"
            "Through the prayers of the Theotokos,"
            "By Thy saints whose day it is,"
          }
            \with-color #white {
              "align x"
            }
        }
        \break
          \once \override LyricText.self-alignment-X = #LEFT
        Save_us_who_sing un -- to Thee,

        Al -- le -- lu -- ia.
    }

    \new Staff <<

      \new Voice = "tenor" \relative c' {
        \key f \major
        \cadenzaOn
        \voiceOne
        \clef bass
        % \clef "treble_8"
        \omit Staff.TimeSignature

        d4 d d2 d2 \bar "|"
        d4 d d d c c2 \bar "|"
        s4 c4 s4 c s4 c1 s4 c1 \bar "|."
      }

      \new Voice = "bass" \relative c {
        \key f \major
        \voiceTwo
        \cadenzaOn
        \omit Staff.TimeSignature

        g'4 g g2 g2
        g4 g g g c, f2
        s4 f4 s4 f s4 e2 (f) s4 c1
      }
    >>

  >>
}
