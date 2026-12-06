\include "common.ly"

\layout {
  \context {
    \Score
    \override NonMusicalPaperColumn.line-break-permission = ##f
  }
}

\paper {
    oddFooterMarkup = \markup {
    \fill-line {
      ""
      \italic "DRAFT"
      ""
    }
  }

  evenFooterMarkup = \markup {
    \fill-line {
      ""
      \italic "DRAFT"
      ""
    }
  }
}

\score {
  <<
    \new Staff <<
      \new Voice = "soprano" \relative c'' {
        \key f \major
        \voiceOne
        \cadenzaOn
        \omit Staff.TimeSignature

        a4 a4 a2. a4 a1 \bar "|"
        a4 a a2 a4 a4 bes2. bes2 \bar "||"

        a4 a4 bes2. bes2 \bar "|"
        bes4 bes4 c2 g4 g4 a2. a2 \bar "||"

        % On 12 Verses
        a4 a4 bes1 \bar "|"
        bes4 c2 g4 g4 a2. a4 a1 \bar "||"

        a4 a4 bes2. \bar "|"
        bes4 c2 g4 g4 a2. a4 a4 a1 \bar "||"

        % On 10 Verses
        a4 a4 a4 bes2. bes4 bes1 \bar "|"
        bes4 c2 g4 g4 a1 \bar "||"

        a4 a4 bes2. bes4 bes1 \bar "|"
        bes4 c2 g4 g4 g4 a2. a1 \bar "||"

        % On 8 Verses
        a4 a4 bes2. bes4 bes1 \bar "|"
        bes4 c2 g4 g4 a1 \bar "||"

        a4 a4 a4 a4 bes2. bes4 bes1 \bar "|"
        bes4 c2 g4 g a2. a4 a4 a1 \bar "||"

        % On 6 Verses
        a4 a4 bes2. bes4 bes4 bes1 \bar "|"
        bes4 bes4 c2. g4 g4 a2. a1 \bar "||"

        a4 a4 a4 bes2. bes4 bes4 bes1 \bar "|"
        bes4 bes4 bes4 bes4 c2. c4 c4 c2. c2 \bar "||"

        % Rejoice...
        a4 a2 a4 a4 a4 a2 a4 a4 a1 \bar "|"
        a4 a4 a1 a1 \bar "||"

        a2 a4 a4 a4 a2. a2 \bar "|"
        a4
        a4 s2 a2. a4 s2 a4 a1 \bar "|."
      }
      \new Voice = "alto" \relative c' {
        \voiceTwo
        \cadenzaOn

        f4 f4 f2. f4 f1 \bar "|"
        f4 f4 f2 f4 f4 g2. g2 \bar "||"

        f4 f4 g2. g2 \bar "|"
        g4 g4 e2 e4 e f2. f2 \bar "||"

        % On 12 Verses
        f4 f4 g1 \bar "|"
        g4 e2 e4 e f2. f4 f1 \bar "||"

        f4 f4 g2. \bar "|"
        g4 e2 e4 e f2. f4 f4 f1 \bar "||"

        % On 10 Verses
        f4 f4 f4 g2. g4 g1 \bar "|"
        g4 e2 e4 e f1 \bar "||"

        f4 f4 g2. g4 g1 \bar "|"
        g4 e2 e4 e e f2. f1 \bar "||"

        % On 8 Verses
        f4 f4 g2. g4 g1 \bar "|"
        g4 e2 e4 e f1 \bar "||"

        f4 f4 f f g2. g4 g1 \bar "|"
        g4 e2 e4 e f2. f4 f f1 \bar "||"

        % On 6 Verses
        f4 f4 g2. g4 g g1 \bar "|"
        g4 g e2. e4 e f2. f1 \bar "||"

        f4 f f4 g2. g4 g g1 \bar "|"
        g4 g g g e2. e4 e f2. f2 \bar "||"

        % Rejoice...
        f4 f2 f4 f f f2 f4 f f1 \bar "|"
        f4 f4 f1 f1 \bar "||"

        f2 f4 f4 f4 f2. f2 \bar "|"
        f4 f4 s2 f2. f4 s2 f4 f1 \bar "|."
      }
    >>

    \new Lyrics \lyricsto "soprano"
    {
          \once \override LyricText.self-alignment-X = #LEFT
        IN_THY_KINGDOM
          \once \override LyricText.self-alignment-X = #RIGHT
        REMEMBER US O LORD,
        WHEN THOU COM --
          \once \override LyricText.self-alignment-X = #LEFT
        EST_INTO THY
      \break
        KING -- DOM.

          \once \override LyricText.self-alignment-X = #LEFT
        BLESSED_ARE_THE_POOR IN SPI -- RIT,
          \once \override LyricText.self-alignment-X = #LEFT
        FOR_THEIRS_IS THE KING -- DOM OF
      \break
        HEAV -- EN.

        \mark \markup \with-color #chant_red { On 12 Verses }

          \once \override LyricText.self-alignment-X = #LEFT
        BLESSED_ARE_THEY THAT MOURN,
        FOR THEY SHALL BE COM -- FOR -- TED.
      \break

          \once \override LyricText.self-alignment-X = #LEFT
        BLESSED_ARE THE MEEK,
        FOR THEY SHALL IN -- HER -- IT THE EARTH.

        \mark \markup \with-color #chant_red { On 10 Verses }

          \once \override LyricText.self-alignment-X = #LEFT
        BLESSED_ARE
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        THEY_THAT_HUNGER_AND_THIRST
        AFTER RIGHT -- EOUS -- NESS,
        FOR THEY SHALL
      \break
        BE FILLED.

          \once \override LyricText.self-alignment-X = #LEFT
        BLESSED_ARE THE
        MER -- CI -- FUL,
        FOR THEY SHALL OB -- TAIN MER -- CY.
      \break

        \mark \markup \with-color #chant_red { On 8 Verses }
          \once \override LyricText.self-alignment-X = #LEFT
        BLESSED_ARE THE PURE IN HEART,
        FOR THEY SHALL SEE GOD.

        BLESS -- ED ARE
      \break
        THE PEACE -- MAK -- ERS
        FOR THEY
          \once \override LyricText.self-alignment-X = #LEFT
        SHALL_BE_CALLED THE CHILD -- REN OF GOD

      \break
        \mark \markup \with-color #chant_red { On 6 Verses }
          \once \override LyricText.self-alignment-X = #LEFT
        BLESSED_ARE_THEY_WHICH_ARE_PERSECUTED FOR RIGHT -- EOUS -- NESS SAKE,
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        FOR_THEIRS_IS THE KING -- DOM OF HEA -- VEN.

          \once \override LyricText.self-alignment-X = #LEFT
        BLESSED_ARE_YE_WHEN_MEN_SHALL
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        REVILE_YOU AND PER -- SE -- CUTE YOU,
          \once \override LyricText.self-alignment-X = #LEFT
        AND_SHALL_SAY_ALL_MANNER_OF_EVIL
      \break
        A -- GAINST YOU
        FALSE -- LY FOR MY SAKE

        RE -- JOICE AND BE EX -- CEED -- ING -- LY GLAD,
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        FOR_GREAT_IS_YOUR_REWARD IN HEA -- VEN.

        GLO --
          \once \override LyricText.self-alignment-X = #LEFT
        RY_TO_THE_FATHER_AND_TO
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        THE_SON_AND_TO_THE HOLY SPI -- RIT

          \once \override LyricText.self-alignment-X = #LEFT
        BOTH_NOW_AND_EVER_AND_UNTO_AGES
        \break
         OF A -- GES. A -- MEN.
    }

    \new Staff <<

      \new Voice = "tenor" \relative c' {
        \key f \major
        \cadenzaOn
        \voiceOne
        \clef bass
        % \clef "treble_8"
        \omit Staff.TimeSignature

        c4 c4 d2. d4 c1 \bar "|"
        c4 c4 d2 d4 d4 d2. d2 \bar "||"

        d4 d4 d2. d2 \bar "|"
        d4 d4 c2 c4 c4 c2. c2 \bar "||"

        % On 12 Verses
        d4 d4 d1 \bar "|"
        d4 c2 c4 c4 c2. c4 c1 \bar "||"

        d4 d4 d2. \bar "|"
        d4 c2 c4 c4 c2. c4 c c1 \bar "||"

        % On 10 Verses
        d4 d4 d d2. d4 d1 \bar "|"
        d4 c2 c4 c4 c1 \bar "||"

        d4 d4 d2. d4 d1 \bar "|"
        d4 c2 c4 c4 c c2. c1 \bar "||"

        % On 8 Verses
        d4 d4 d2. d4 d1 \bar "|"
        d4 c2 c4 c4 c1 \bar "||"

        d4 d d d4 d2. d4 d1 \bar "|"
        d4 c2 c4 c4 c2. c4 c c1 \bar "||"

        % On 6 Verses
        d4 d4 d2. d4 d d1 \bar "|"
        d4 d c2. c4 c4 c2. c1 \bar "||"

        d4 d d4 d2. d4 d d1 \bar "|"
        d4 d d d c2. c4 c4 c2. c2 \bar "||"
      }

      \new Voice = "bass" \relative c {
        \key f \major
        \voiceTwo
        \cadenzaOn
        \omit Staff.TimeSignature
      }
    >>

  >>
}

\paper {
  systems-per-page = 6

  oddHeaderMarkup = \markup {
    \if \on-first-page \fill-line {
      \null
      \center-column {
        \fontsize #4 \bold "The Third Antiphon"
        "The Beatitudes"
      }
      \right-column {
        \fontsize #8 \bold "D7"
      }
    }
    \if \should-print-page-number \fill-line {
      \null
      \line { D7 - \fromproperty #'page:page-number-string }
    }
  }

  evenHeaderMarkup = \markup {
    \if \should-print-page-number \fill-line {
      \line { D7 - \fromproperty #'page:page-number-string }
      \null
    }
  }
}
