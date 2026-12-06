\include "common.ly"

\layout {
  \context {
    \Score
    \override NonMusicalPaperColumn.line-break-permission = ##f
  }
}

\markup \fill-line {
  \null
  \center-column {
    \fontsize #4 \bold "Resurrectional Kontakion"
    "Tone 1"
  }
  \right-column {
    \fontsize #8 \bold "F21"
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

        a2 bes2 (c2) a4 a4 bes4 c4 d2 d2 \bar "|"
        c4 c c bes2 bes4 bes a2 \bar "||"

        a4 a bes2 (c2) a4 a4 bes4 c4 d2 d2 \bar "|"
        c4 c bes2 a2 \bar "||"

        bes2 (c2) a4 a a4 bes4 c4 d2 \bar "|"
        c4 c s2 bes2 s2 bes s2 a1 \bar "|."

      }
      \new Voice = "alto" \relative c'
      {
        \voiceTwo
        \cadenzaOn

        f2 g2 (a2) f4 f4 g4 a4 bes2 bes2 \bar "|"
        a4 a a g2 g4 g f2 \bar "||"

        f4 f g2 (a2) f4 f4 g4 a4 bes2 bes2 \bar "|"
        a4 a g2 f2 \bar "||"

        g2 (a2) f4 f f4 g4 a4 bes2 \bar "|"
        a4 a s2 g2 s2 g s2 f1 \bar "|."
      }
    >>

    \new Lyrics \lyricsto "soprano"
    {
        AS GOD
          \once \override LyricText.self-alignment-X = #LEFT
        THOU_DIDST_RISE_FROM THE TOMB IN GLO -- RY,
        RAIS -- ING THE WORLD
      \break
        WITH THY -- SELF.

        HU -- MAN NA --
          \once \override LyricText.self-alignment-X = #LEFT
        TURE_PRAISES_THEE_AS_GOD,
        FOR DEATH HAS
      \break
        VAN -- ISHED!
          \once \override LyricText.self-alignment-X = #LEFT
        ADAM_EXULTS, O MAS -- TER!

        EVE
          \once \override LyricText.self-alignment-X = #LEFT
        REJOICES_FOR_SHE_IS_FREED
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        FROM_BONDAGE AND CRIES TO THEE:
          \once \override LyricText.self-alignment-X = #LEFT
        THOU_ART_THE_GIVER_OF_RESURRECTION
      \break
        TO ALL, O CHRIST!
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

        c2 e2 (f2) c4 c4 c4 f4 f2 f2 \bar "|"
        f4 f f e2 e4 e4 c2 \bar "||"

        c4 c e2 (f) <f c>4 <f c> f4 f f2 f2 \bar "|"
        f4 f e2 c2 \bar "||"

        e2 (f) <f c>4 <f c> <f c> f4 f f2 \bar "|"
        f4 f s2 e2 s2 e s2 c1 \bar "|."

      }

      \new Voice = "bass" \relative c
      {
        \key f \major
        \voiceTwo
        \cadenzaOn
        \omit Staff.TimeSignature

        f2 c (f) f4 f f f <bes bes,>2 <bes bes,> \bar "|"
        f4 f f c2 c4 c f2 \bar "||"

        f4 f c2 (f) f4 f f f <bes bes,>2 <bes bes,> \bar "|"
        f4 f c2 f2 \bar "||"

        c2 (f) f4 f f f f <bes bes,>2 \bar "|"
        f4 f s2 c2 s2 c s2 f1 \bar "|."
      }
    >>

  >>
}

\pageBreak
\markup \fill-line {
  \null
  \center-column {
    \fontsize #4 \bold "Resurrectional Kontakion"
    "Tone 2"
  }
  \right-column {
    \fontsize #8 \bold "F22"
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

        a2 s2 a4 a4 bes4 s2 c2 (bes2) a2 \bar "|"

        \break
        a4 a4 g2 g4 s2 g4 s2 g4 s2 f2 \bar "|"

        \break
        g4 s2 a2 s2 a4 a4 s2 bes4 c2 s2 bes2 s2 a2 \bar "|"

        \break
        a4 a4 s2 a2 a4 s2 g4 a4 s2 bes2 s2 a4 (bes4) a2 (g2) f1 \bar "|."

      }
      \new Voice = "alto" \relative c'
      {
        \voiceTwo
        \cadenzaOn

        f2 s2 f4 f4 f4 s2 f1 ~ f2 \bar "|"

        f4 f4 e2 e4 s2 e4 s2 e4 s2 c2 \bar "|"

        e4 s2 f2 s2 f4 f4 s2 f4 f2 s2 f2 s2 f2 \bar "|"

        f4 f4 s2 f2 f4 s2 f4 f4 s2 f2 s2 f2 f1 s1 \bar "|."
      }
    >>

    \new Lyrics \lyricsto "soprano" {
        HELL
          \once \override LyricText.self-alignment-X = #LEFT
        BECAME_AFRAID_O_AL -- MIGHT -- Y SAV -- IOR,

          \once \override LyricText.self-alignment-X = #LEFT
        SEEING_THE_MIRACLE_OF_THY_RE -- SUR -- REC -- TION FROM THE TOMB!

        THE DEAD
          \once \override LyricText.self-alignment-X = #LEFT
        AROSE!_CREATION,_WITH_ADAM,_BEHELD_THIS AND RE -- JOICED WITH THEE!

          \once \override LyricText.self-alignment-X = #LEFT
        AND_THE_WORLD,_O MY SAV -- IOR, PRAIS -- ES THEE FOR -- EV -- ER.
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

        c2 s2 c4 c4 d4 s2 ees2 (d2) c2 \bar "|"

        c4 c4 bes2 bes4 s2 bes4 s2 bes4 s2 a2 \bar "|"

        bes4 s2 c2 s2 c4 c4 s2 d4 ees2 s2 d2 s2 c2 \bar "|"

        c4 c4 s2 c2 c4 s2 bes4 c4 s2 d2 s2 c4 (d) c2. (bes4) a1 \bar "|."
      }

      \new Voice = "bass" \relative c
      {
        \key f \major
        \voiceTwo
        \cadenzaOn
        \omit Staff.TimeSignature

        f2 s2 f4 f4 bes4 s2 a2 (bes2) f2 \bar "|"

        f4 f4 c2 c4 s2 c4 s2 c4 s2 f2 \bar "|"

        c4 s2 f2 s2 f4 f4 s2 bes4 a2 s2 bes2 s2 f2 \bar "|"

        f4 f4 s2 f2 f4 s2 g4 f4 s2 bes2 s2 f4 (bes4) c2 (c,2) f1 \bar "|."
      }
    >>

  >>
}

\paper {
  systems-per-page = 6
  print-page-number = ##f
  ragged-bottom = ##t
}