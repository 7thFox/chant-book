\include "common.ly"

\layout {
  \context {
    \Score
    \override NonMusicalPaperColumn.line-break-permission = ##f
  }
}

\paper {
  my_footer = \markup {
    \fill-line {
      \fontsize #-1 \italic "Rev. 2026-12-22"
      ""
    }
  }
  oddFooterMarkup  = #my_footer
  evenFooterMarkup = #my_footer
}

\markup \fill-line {
  \null
  \center-column {
    \fontsize #4 \bold "Resurrectional Troparion"
    "Tone 5"
  }
  \right-column {
    \fontsize #8 \bold "F5"
  }
}

\score {
  <<
    \new Staff <<
      \new Voice = "soprano" \relative c''
      {
        \key f \major
        \voiceOne
        \cadenzaOn
        \omit Staff.TimeSignature
        \omit Rest

        bes4 bes2 bes4 bes c2 a2 \bar "|"
        c4 c4 c4 c2 bes2 \bar "|"
        bes2 bes4 bes4 r2 g4 r4 a2. (g4) f2 \bar "||"

        bes4 bes2 bes4 bes c2 a4 a4 a2 \bar "|"
        c4 c4 c4 c2 bes2 \bar "|"
        bes2 g4 a2. g4 f2 \bar "||"

        bes4 r4 bes4 r2 bes2 bes4 bes4 r2 g4 g4 a4 (g4) f1 \bar "|."
      }
      \new Voice = "alto" \relative c''
      {
        \voiceTwo
        \cadenzaOn
        \omit Rest

        g4 g2 g4 g4 a2 f2 \bar "|"
        a4 a4 a4 a2 g2 \bar "|"
        g2 g4 g4 r2 e4 r4 f2. (e4) d2 \bar "||"

        g4 g2 g4 g4 a2 f4 f f2 \bar "|"
        a4 a4 a4 a2 g2 \bar "|"
        g2 e4 f2. e4 d2 \bar "||"

        g4 r4 g4 r2 g2 g4 g r2 e4 e f (e) d1 \bar "|."
      }
    >>

    \new Lyrics \lyricsto "soprano"
    {
        The Word,
          \once \override LyricText.self-alignment-X = #LEFT
        Who_with_the_Father_and_the_Spirit,_hath_no be -- gin -- ning,
          \once \override LyricText.self-alignment-X = #LEFT
        And_Who_for_our
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        salvation_was_born_of a Vir -- gin,
        Let
          \once \override LyricText.self-alignment-X = #LEFT
        us_faithful_believers hymn and wor -- ship.
      \break

        For He
          \once \override LyricText.self-alignment-X = #LEFT
        was_pleased_to_ascend the cross in the flesh,
        And to en -- dure death,
      \break
        And to raise the dead,
        By His glor -- i -- ous res -- ur -- rec -- tion.
    }


    \new Staff <<

      \new Voice = "tenor" \relative c'
      {
        \key f \major
        \cadenzaOn
        \voiceOne
        \clef bass
        % \clef "treble_8"
        \omit Staff.TimeSignature
        \omit Rest

        <e c>4 <e c>2 <e c>4 <e c>4 <c f>2 c2 \bar "|"
        <c f>4 <c f> <c f> <c f>2 <e c>2 \bar "|"
        <e c>2 <e c>4 <e c>4 r2 c4 r4 c1 a2 \bar "||"

        <e' c>4 <e c>2 <e c>4 <e c>4 <c f>2 c4 c c2 \bar "|"
        <c f>4 <c f> <c f> <c f>2 <e c>2 \bar "|"
        <e c>2 c4 c2. c4 a2 \bar "||"

        <e' c>4 r4 <e c>4 r2 c2 c4 c4 r2 c4 c4 c4 (<cis a>4) <d a>1 \bar "||"
      }

      \new Voice = "bass" \relative c
      {
        \key f \major
        \voiceTwo
        \cadenzaOn
        \omit Rest

        c4 c2 c4 c f2 f2 \bar "|"
        f4 f4 f4 f2 c2 \bar "|"
        c2 c4 c4 r2 c4 r4 f2. (c4) d2 \bar "||"

        c4 c2 c4 c f2 f4 f f2 \bar "|"
        f4 f4 f4 f2 c2 \bar "|"
        c2 c4 f2. c4 d2 \bar "||"

        f4 r4 f4 r2 e2 f4 f4 r2 c4 c4 a2 d1 \bar "|."
      }
    >>

  >>
}

\pageBreak

\markup \fill-line {
  \null
  \center-column {
    \fontsize #4 \bold "Resurrectional Troparion"
    "Tone 6"
  }
  \right-column {
    \fontsize #8 \bold "F6"
  }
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

        a4 a4 bes4 c2 c2 bes2 \bar "|"
        g4 a bes bes bes a bes2 (a2) g2 \bar "||"

        a4 r2 a4 bes4 r2 c2 c4 c4 bes2 \bar "|"
        g4 (a) bes r2 bes4 bes a r2 bes2 (a2) g2 \bar "||"

        a4 a4 a4 bes4 c2 c4 c4 bes2 \bar "|"
        g4 a bes bes bes a bes2 a2 g2 \bar "||"

        a2 a4 bes4 c2 c4 c4 c4 bes2 \bar "|"
        g2 g4 (a4) bes4 (a4 bes2) a4 a4 g1 \bar "|."

      }
      \new Voice = "alto" \relative c'
      {
        \voiceTwo
        \cadenzaOn
        \omit Rest

        f4 f4 g4 a2 a2 g2 \bar "|"
        e4 f4 g4 g4 g4 f4 g2 (f2) e2 \bar "||"

        f4 r2 f4 g4 r2 a2 a4 a4 g2 \bar "|"
        e4 f4 g4 r2 g4 g4 f4 r2 g2 (f2) e2 \bar "||"

        f4 f4 f4 g4 a2 a4 a4 g2 \bar "|"
        e4 f4 g4 g4 g4 f4 g2 f2 e2 \bar "||"

        f2 f4 g4 a2 a4 a a g2 \bar "|"
        e2 e4 (f4) g4 (f4 g2) f4 f4 e1 \bar "|."
      }
    >>

    \new Lyrics \lyricsto "soprano" {
          \once \override LyricText.self-alignment-X = #LEFT
        The_angelic_powers_were in Thy sep -- ul -- chre,
        And the guards be -- came as dead men,

      \break
        And Ma -- ry stood by the grave,
        Seek -- ing Thy most pure bod -- y,

          \once \override LyricText.self-alignment-X = #LEFT
        Thou_hast_captured
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        hell_without be -- ing tempt -- ed by it:
        Thou didst meet the Vir -- gin, grant -- ing life.

      \break
        Thou that hast ris -- en from the dead,
        O Lord, Glo -- ry to Thee.
    }

    \new Staff <<

      \new Voice = "tenor" \relative c'
      {
        \key f \major
        \cadenzaOn
        \voiceOne
        % \clef "treble_8"
        \clef bass
        \omit Staff.TimeSignature
        \omit Rest

        c4 c4 c4 c2 c4 (d4) d2 \bar "|"
        c4 s4 s4 s4 c4 c4 c1 c2 \bar "||"

        c4 r2 c4 c4 r2 c2 c4 d4 d2 \bar "|"
        c2 c4 r2 c4 c4 c4 r2 c1 c2 \bar "||"

        c4 c4 c4 c4 c2 c4 d4 d2 \bar "|"
        c4 s4 s4 s4 c4 c4 c2 c2 c2 \bar "||"

        c2 c4 c4 c2 c4 c4 d4 d2 \bar "|"
        c2 c2 c1 c4 c4 c1 \bar "|."
      }

      \new Voice = "bass" \relative c
      {
        \key f \major
        \voiceTwo
        \cadenzaOn
        \omit Staff.TimeSignature
        \omit Rest

        f4 f4 f4 f2 f4 (d4) g2 \bar "|"
        c,4 s4 s4 s4 c4 f4 e2 (f2) c2 \bar "||"

        f4 r2 f4 f4 r2 f2 f4 d4 g2 \bar "|"
        c,2 c4 r2 c4 c4 f4 r2 e2 (f) c2 \bar "||"

        f4 f4 f4 f4 f2 f4 d4 g2 \bar "|"
        c,4 s4 s4 s4 c4 f4 e2 f2 c2 \bar "||"

        f2 f4 f4 f2 f4 f4 d4 g2 \bar "|"
        c,2 c2 c4 (f4 e2) f4 f4 c1 \bar "|."
      }
    >>

  >>
}

\paper {
  systems-per-page = 6
  print-page-number = ##f
  ragged-bottom = ##t
}