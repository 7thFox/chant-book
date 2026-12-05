\include "common.ly"

#(set-global-staff-size 24)

\paper {

  oddHeaderMarkup = \markup {
    \if \on-first-page \fill-line {
      \null
      \center-column {
        \fontsize #4 \bold "O Joyous Light"
        \fontsize #-2 "Melody of Holy Transfiguration Monastery"
      }
      \right-column {
        \fontsize #8 \bold "F1"
      }
    }
    \if \should-print-page-number \fill-line {
      \null
      \line { F1 - \fromproperty #'page:page-number-string }
    }
  }

  evenHeaderMarkup = \markup {
    \if \should-print-page-number \fill-line {
      \line { F1 - \fromproperty #'page:page-number-string }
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
  <<

    \new Staff <<
      \new Voice = "melody" \relative c'
      {
        \melody

        \key f \major
        \clef treble
        \oneVoice

          \startGroup
          g'2 s2 g4 g s2 a4 s2 g4 s2 f4
          \stopGroup
          s2 g4 a4 s2 bes4 (c4)
          bes2 \breathe
        \break

          bes4 s2 a4 s2 g4 a4 bes4 s2 a8 ([g8]) f4 g2 s2 \breathe
          g4 (a4) bes4 (c4)
        \break

          bes4 a4 s2 c8 ([bes a c]) bes2 s2
          \breathe

          bes4 (a4) s2 g4 a4 s2 bes2 \breathe
        \break

          g4 s2 a4 s2 bes4 (c4) s2 bes4 s2 a4 s2 bes4 a4 s2 g4
          s2 a4
        \break
          c4 (bes8 [a] bes4.) s2 \breathe

          a8 s2 bes4 s2 c4 d4 s2 c4 s2 bes4 a4 s2 bes4 \breathe

        \break
          a4 s2 bes8 ([c bes a])

          \once \override HorizontalBracketText.text = "Un."
          \startGroup
          g8 ([f \stopGroup g a ]) s2 bes4 s2 \breathe

          g4 s2 a4 a4 s2
          a4 (bes) a8 ([g] f4)
        \break
          g2 s2 \breathe

          g4 s2 a4 s2 bes4 s2 c4 s2 bes4 s2 c4 s2 d4 (c4) s2 bes4 (a)
        \break
          g4 s2 a4 s2 c8 ([bes a c] bes4.) s2 \breathe

          a8 s2 bes4 c4 s2 d4 (ees8 [f]) d4 (c) \breathe

        \break
          bes4 (a) s2 c4 s2 bes8 ([a]) s2 bes2 s2 \breathe

        bes4 (c bes a) g8 ([f] g4) s2
        a8 ([bes] a4)

      \break
        c4 (bes8 [a] bes4) s2 \breathe

        \textMark "rit."
        bes4 a4 s2 g4 s2 f4 s2 g4 s2
        c4 bes4 a2 s2 g2. \bar "|."

      }
      \new Voice = "ison" \relative c'
      {
        \ison
        \clef treble
        % \undo \omit Voice.Rest

        \ison_right
        r2 r2 r4 r r2 r4 r2 r4 r2 r4 r2
        g'4

        \ison_zero
        r4 r2 r4 r r2
        r4 r2 r4 r2 r4
        f4

        \ison_right
        r4 r2 r4 r4
        g2

        \ison_right
        r2 r2 r2
        r2 r2 r2 r2 r2r2 r2 r2 r2 r2
        r4 r2 r4 r2 r2 r2 r4 r2 r4 r2 r2 r2 r4 r2 r4
        r2 r4. r2 r8 r2 r4 r2 r2 r2 r4 r2 r2 r2 r4
        r4 r2 r2 r4
        g8 r8 % Father after unison

        \ison_zero
        r2 r4 r2 r4 r2
        f4 % HO (ly)

        \ison_right
        r4 r2 r2 r2
        g2 % God

        \ison_right
        r2 r4 r2 r4 r2 r4 r2 r4 r2 r4 r2 r4 r2 r2 r2 r2
        r4 r2 r4 r2 r2 r4. r2 r8 r2 r2 r2 r2 r2
        r2 r2 r4 r2 r4 r2 r2 r2 r1 r2 r2 r2
        r2 r4 r2 r4 r4 r2 r4 r2
        f4 % world

        \ison_left
        r2 r4 r2 r1 r2
        g2.
      }
    >>

    \new Lyrics \lyricsto "melody"
    {
      O Joy -- ous Light of the ho -- ly glo -- ry

      of the im -- mor -- tal, hea -- ven -- ly,

      ho -- ly, bless -- ed Fa -- ther,

      O Je -- sus Christ

      we that come to the set -- ting of the sun,

      when we be -- hold the eve -- ning light,

      praise Fa -- ther, Son, and Ho -- ly Spir -- it, God.

      Meet it is for Thee at all times to be praised

      with gald -- some voi -- ces, O Son of God,

      Giv -- er of life,

      where -- fore the world doth glo -- ri -- fy Thee.

    }
  >>
}


\paper {
  systems-per-page = 10
}