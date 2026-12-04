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
    % \override NonMusicalPaperColumn.line-break-permission = ##f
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
        % \clef treble
        \oneVoice

          \startGroup
          g'2 g4 g a g f
          \stopGroup
          g
          a bes (c)
        \break
          bes2 \breathe

          bes4 a g a bes a8 ([g]) f4 g2 \breathe
        \break

          g4 (a) bes (c) bes a c8 ([bes a c]) bes2 \breathe

          bes4 (a) g
        \break
          a bes2 \breathe

          g4 a bes (c) bes a bes a g
        \break
          a4 c (bes8 [a] bes4.) \breathe

          a8 bes4 c d c bes a
        \break
          bes4 \breathe

          a4 bes8 ([c bes a])

          \once \override HorizontalBracketText.text = "Un."
          \startGroup
          g8 ([f \stopGroup g a ]) bes4 \breathe

          g4 a a
        \break
          a4 (bes) a8 ([g] f4) g2 \breathe

          g4 a bes c bes c d (c)
        \break
          bes4 (a) g a c8 ([bes a c] bes4.) \breathe

          a8 bes4 c d (ees8 [f])
        \break
          d4 (c) \breathe

        bes4 (a) c bes8 ([a]) bes2 \breathe

        bes4 (c bes a) g8 ([f] g4)
      \break
        a8 ([bes] a4) c4 (bes8 [a] bes4) \breathe

        \textMark "rit."
        bes4 a g f g c
      \break
        bes4 a2 g2. \bar "|."

      }
      \new Voice = "ison" \relative c'
      {
        \ison
        \clef treble

        r2 r4 r r r r
        \ison_right
        g'4 r4 r r r2

        r4 r r
        \ison_zero
        f4
        r4 r r
        \ison_right g2

        r4 r r r r r r r r2 r4 r r
        r4 r2 r4 r r r r r r r r
        r4 r r r r r r r r r r
        r4 r r r r
        \ison_right
        g4 r4

        r4 \ison_zero f4 r4
        r4 r r r \ison_right g2

        r4 r r r r r r r
        r r r r r r r r r r r r
        r r r r r r r r r r r r r
        r r r r r r r r r

        \ison_right
        f4

        r4 r r r2
        \override NoteColumn.force-hshift = #-0.5
        g2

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
  systems-per-page = 11
}