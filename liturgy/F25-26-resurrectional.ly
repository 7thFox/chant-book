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
    \fontsize #4 \bold "Resurrectional Kontakion"
    "Tone 5"
  }
  \right-column {
    \fontsize #8 \bold "F25"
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

        bes2 bes4 bes4 c2 a2 \bar "|"
        c4 c4 c2 bes2 \bar "|"
        bes4 bes4 bes2 bes4 bes4 g4 a2. (g4) f2 \bar "||"


        bes4 bes4 bes2 bes4 bes4 c2. a4 a2 \bar "|"
        c4 c4 c2 c4 c4 bes2 \bar "||"

        c4 c4 bes2 a2 g2 a4 (g4) f1 \bar "|."

      }
      \new Voice = "alto" \relative c''
      {
        \voiceTwo
        \cadenzaOn
        \omit Rest

        g2 g4 g4 a2 f2 \bar "|"
        a4 a4 a2 g2 \bar "|"
        g4 g g2 g4 g e f2. (e4) d2 \bar "||"

        g4 g g2 g4 g a2. f4 f2 \bar "|"
        a4 a a2 a4 a g2 \bar "||"

        a4 a g2 f e f4 (e) d1 \bar "|."
      }
    >>

    \new Lyrics \lyricsto "soprano"
    {
        Thou
          \once \override LyricText.self-alignment-X = #LEFT
        didst_descend_into_hell,_O my Sav -- ior,
          \once \override LyricText.self-alignment-X = #LEFT
        Shattering_its_gates_as Al -- might -- y;
      \break
        Res -- ur -- rect --
          \once \override LyricText.self-alignment-X = #LEFT
        ing_the_dead as Cre -- at -- or,

        And de -- stroy -- ing the sting of death.
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        Thou_hast_delivered_Adam_from_the_curse,
          O Lov -- er of man,
          \once \override LyricText.self-alignment-X = #LEFT
        And_we_all_cry to Thee:
      \break
        O Lord, save us!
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

        <e c>2 <e c>4 <e c>4 <f c>2 c2 \bar "|"
        <f c>4 <f c>4 <f c>2 <e c>2 \bar "|"
        <e c>4 <e c>4 <e c>2 <e c>4 <e c>4 c4 c1 a2 \bar "||"

        <e' c>4 <e c>4 <e c>2 <e c>4 <e c>4 <f c>2. c4 c2 \bar "|"
        <f c>4 <f c>4 <f c>2 <f c>4 <f c>4 <e c>2 \bar "||"

        <f c>4 <f c>4 c2 c c c4 (cis) <d a>1 \bar "|."
      }

      \new Voice = "bass" \relative c
      {
        \key f \major
        \voiceTwo
        \cadenzaOn
        \omit Rest

        c2 c4 c4 f2 f2 \bar "|"
        f4 f f2 c2 \bar "|"
        c4 c c2 c4 c4 c4 f2. (c4) d2 \bar "||"

        c4 c4 c2 c4 c4 f2. f4 f2 \bar "|"
        f4 f f2 f4 f4 c2 \bar "||"

        f4 f e2 f c f4 (a) d,1 \bar "|."
      }
    >>

  >>
}

\pageBreak

\markup \fill-line {
  \null
  \center-column {
    \fontsize #4 \bold "Resurrectional Kontakion"
    "Tone 6"
  }
  \right-column {
    \fontsize #8 \bold "F26"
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
        % \omit Rest

        a4 a4 a4 bes4 c2 c4 c4 bes2 \bar "|"
        g4 g4 a4 bes4 bes4 r2 a4 r2 bes2 a2 r2 g2 \bar "||"

        a4 a4 r2 bes4 r2 c2 c2 r2 bes2 \bar "|"
        g4 g4 a bes bes a bes2 a2 g1 \bar "|."

      }
      \new Voice = "alto" \relative c'
      {
        \voiceTwo
        \cadenzaOn
        \omit Rest

        f4 f4 f4 g4 a2 a4 a4 g2 \bar "|"
        e4 e f4 g4 g4 r2 f4 r2 g2 f2 r2 e2 \bar "||"

        f4 f4 r2 g4 r2 a2 a2 r2 g2 \bar "|"
        e4 e f4 g4 g4 f4 g2 f2 e1 \bar "|."
      }
    >>

    \new Lyrics \lyricsto "soprano" {

        When Christ God, the Giv -- er of Life,
        raised all the
          \once \override LyricText.self-alignment-X = #LEFT
        dead_from_the_valleys_of_misery
      \break
        with His might -- y hand,

          \once \override LyricText.self-alignment-X = #LEFT
        He_bestowed_resurrection on the hu -- man race.
      \break
        He is the
          \once \override LyricText.self-alignment-X = #LEFT
        Savior_of_all,_the_Resurrection,_the_Life, and the God of all.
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

        c4 s4 s4 c4 c2 c4 d4 d2 \bar "|"
        c4 s4 s4 s4 c4 r2 c4 r2 c2 c2 r2 c2 \bar "||"

        c4 c4 r2 c4 r2 c2 d2 r2 d2 \bar "|"
        c4 s4 s4 s4 c4 c4 c2 c2 c1 \bar "|."
      }

      \new Voice = "bass" \relative c
      {
        \key f \major
        \voiceTwo
        \cadenzaOn
        \omit Staff.TimeSignature
        \omit Rest

        f4 s4 s4 f4 f2 f4 d4 g2 \bar "|"
        c,4 s4 s4 s4 c4 r2 f4 r2 e2 f2 r2 c2 \bar "||"

        f4 f4 r2 f4 r2 f2 d2 r2 g2 \bar "|"
        c,4 s4 s4 s4 c4 f4 e2 f2 c1 \bar "|."
      }
    >>

  >>
}

\paper {
  systems-per-page = 6
  print-page-number = ##f
  ragged-bottom = ##t
}