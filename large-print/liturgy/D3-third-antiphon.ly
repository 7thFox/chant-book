\include "common.ly"

#(set-global-staff-size 28)

\layout {
  \context {
    \Score
    \override NonMusicalPaperColumn.line-break-permission = ##f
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

        a4 a d2 a4 (b) c2 (bes) \bar "|"
        bes4 bes a2 a \bar "||"

        a4 a a a a a d2 (a4 b) c2 (bes) \bar "|"
        bes4 bes a2 a \bar "||"

        % on 12
        a4 a a d2 a4 (b) c2 (bes) \bar "|"
        bes4 bes bes bes a2. a4 a2 \bar "||"

        a4 a d2 a4 (b) c2 (bes) \bar "|"
        bes4 bes a2 a4 a4 a2 \bar "||"

        % on 10
        a4 a a a d2 a4 (b) c2 (bes) \bar "|"
        bes4 bes a2 \bar "||"

        a4 a d2 a4 (b) c2 (bes) \bar "|"
        bes4 bes a2 a \bar "||"

        % on 8
        a4 a d2 a4 (b) c2 (bes) \bar "|"
        bes4 bes a2 \bar "||"

        a4 a d2 a4 (b) c2 (bes) \bar "|"
        bes4 bes bes a2 a4 a2 \bar "||"

        % on 6
        a4 a a d2 a4 b c2 (bes) \bar "|"
        bes4 bes bes a2 a2 \bar "||"

        a4 a a d2 a4 b c2 (bes) \bar "|"
        bes4 bes bes a2 a4 a a a2 \bar "||"

        % REJOICE...
        a4 a d2 a4 b c2 (bes) \bar "|"
        bes4 bes bes bes a2 a2 \bar "||"

        a4 a a d2 (a4 b) c2 (bes) \bar "||"
        bes4 bes bes a2 a4 a a2 \bar "|."
      }
      \new Voice = "alto" \relative c' {
        \voiceTwo
        \cadenzaOn

        f4 f f2 f e (<g e>)  \bar "|"
        <g e>4 <g e>4 f2 f2 \bar "||"

        f4 f f f f f f1 e2 (<g e>)  \bar "|"
        <g e>4 <g e>4 f2 f2 \bar "||"

        % on 12
        f4 f f f2 f e (<g e>)  \bar "|"
        <g e>4 <g e>4 <g e>4 <g e>4 f2. f4 f2 \bar "||"

        f4 f f2 f e (<g e>)  \bar "|"
        <g e>4 <g e>4 f2 f4 f f2 \bar "||"

        % on 10
        f4 f f f f2 f e (<g e>)  \bar "|"
        <g e>4 <g e>4 f2 \bar "||"

        f4 f f2 f e (<g e>)  \bar "|"
        <g e>4 <g e>4 f2 f \bar "||"

        % on 8
        f4 f f2 f e (<g e>)  \bar "|"
        <g e>4 <g e>4 f2 \bar "||"

        f4 f f2 f e (<g e>)  \bar "|"
        <g e>4 <g e>4 <g e>4 f2 f4 f2 \bar "||"

        % on 6
        f4 f f f2 f4 f4 e2 (<g e>)  \bar "|"
        <g e>4 <g e>4  <g e>4 f2 f2 \bar "||"

        f4 f f f2 f4 f4 e2 (<g e>)  \bar "|"
        <g e>4 <g e>4 <g e>4 f2 f4 f f f2 \bar "||"

        % REJOICE...
        f4 f f2 f4 f e2 (<g e>)  \bar "|"
        <g e>4 <g e>4 <g e>4 <g e>4 f2 f2 \bar "||"

        f4 f f f1 e2 (<g e>)  \bar "||"
        <g e>4 <g e>4 <g e>4 f2 f4 f f2 \bar "|."

      }
    >>

    \new Lyrics \lyricsto "soprano" {

        \once \override LyricText.self-alignment-X = #LEFT
        IN_THY_KINGDOM_REMEM -- BER US O LORD,
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        WHEN_THOU_COMEST_INTO THY KING -- DOM.

        BLESS -- ED ARE
      \break
          THE POOR IN SPI -- RIT,
          \once \override LyricText.self-alignment-X = #LEFT
        FOR_THEIRS_IS_THE_KINGDOM
      \break
          OF HEAV -- EN.

      \mark \markup \with-color #chant_red { On 12 Verses }
        BLESS -- ED ARE THEY THAT MOURN,
        FOR THEY
      \break
          SHALL BE COM -- FOR -- TED.

        BLESS -- ED ARE THE MEEK,
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        FOR_THEY_SHALL IN -- HER -- IT THE EARTH.

      \mark \markup \with-color #chant_red { On 10 Verses }
          \once \override LyricText.self-alignment-X = #LEFT
        BLESSED_ARE_THEY
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        THAT_HUNGER_AND THIRST FOR RIGHT -- EOUS -- NESS,
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        FOR_THEY_SHALL BE FILLED.

          \once \override LyricText.self-alignment-X = #LEFT
        BLESSED_ARE THE
        MER -- CI --
      \break
        FUL,
          \once \override LyricText.self-alignment-X = #LEFT
        FOR_THEY_SHALL_OB -- TAIN MER -- CY.

        \mark \markup \with-color #chant_red { On 8 Verses }
          \once \override LyricText.self-alignment-X = #LEFT
        BLESSED_ARE
      \break
        THE PURE IN HEART,
          \once \override LyricText.self-alignment-X = #LEFT
        FOR_THEY_SHALL SEE
        GOD.

      \break
          \once \override LyricText.self-alignment-X = #LEFT
        BLESSED_ARE THE PEACE -- MAK -- ERS
          \once \override LyricText.self-alignment-X = #LEFT
        FOR_THEY_SHALL_BE
      \break
        CALLED THE SONS OF GOD

      \mark \markup \with-color #chant_red { On 6 Verses }
          \once \override LyricText.self-alignment-X = #LEFT
        BLESSED_ARE_THEY_WHICH_ARE
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        PERSECUTED FOR RIGHT -- EOUS -- NESS SAKE,
          \once \override LyricText.self-alignment-X = #LEFT
        FOR_THEIRS_IS
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        THE_KINGDOM OF HEA -- VEN.

          \once \override LyricText.self-alignment-X = #LEFT
        BLESSED_ARE_YE_WHEN_MEN
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        SHALL_REVILE_YOU
        AND PER -- SE -- CUTE YOU,
          \once \override LyricText.self-alignment-X = #LEFT
        AND_SHALL_SAY
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        ALL_MANNER_OF_EVIL_AGAINST YOU FALSE -- LY FOR MY SAKE

      \break
      \once \override LyricText.self-alignment-X = #LEFT
        REJOICE_AND_BE EX -- CEED -- ING -- LY GLAD,
          \once \override LyricText.self-alignment-X = #LEFT
        FOR_GREAT_IS_YOUR
      \break
        RE -- WARD IN HEA -- VEN.

          \once \override LyricText.self-alignment-X = #LEFT
        GLORY_TO_THE_FATHER_AND_TO_THE
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        SON_AND_TO_THE HOLY SPI -- RIT

          \once \override LyricText.self-alignment-X = #LEFT
        BOTH_NOW_AND_EVER
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        AND_UNTO_AGES OF A -- GES. A -- MEN.
    }

    \new Staff <<

      \new Voice = "tenor" \relative c' {
        \key f \major
        \cadenzaOn
        \voiceOne
        \clef bass
        \omit Staff.TimeSignature

        c4 c a2 a4 (d4) g,2 (c2) \bar "|"
        c4 c4 c2 c2 \bar "||"

        c4 c c c c c a2. (d4) g,2 (c2) \bar "|"
        c4  c c2 c2 \bar "||"

        % on 12
        c4 c c a2 a4 (d4) g,2 (c2) \bar "|"
        c4 c c c4 c2. c4 c2 \bar "||"

        c4 c a2 a4 (d4) g,2 (c2) \bar "|"
        c4 c4 c2 c4 c c2 \bar "||"

        % on 10
        c4 c c c a2 a4 (d4) g,2 (c2) \bar "|"
        c4 c4 c2 \bar "||"

        c4 c a2 a4 (d4) g,2 (c2) \bar "|"
        c4 c4 c2 c2 \bar "||"

        % on 8
        c4 c a2 a4 (d4) g,2 (c2) \bar "|"
        c4 c4 c2 \bar "||"

        c4 c a2 a4 (d4) g,2 (c2) \bar "|"
        c4 c c4 c2 c4 c2 \bar "||"

        % on 6
        c4 c c a2 a4 d4 g,2 (c2) \bar "|"
        c4 c4 c c2 c2 \bar "||"

        c4 c c a2 a4 d4 g,2 (c2) \bar "|"
        c4 c c4 c2 c4 c c c2 \bar "||"

        % REJOICE...
        c4 c a2 a4 d4 g,2 c2 \bar "|"
        c4 c4 c c c2 c2 \bar "||"


        c4 c c a2. (d4) g,2 (c2) \bar "||"
        c4 c c4 c2 c4 c c2 \bar "|."
      }

      \new Voice = "bass" \relative c {
        \key f \major
        \voiceTwo
        \clef bass
        \cadenzaOn
        \omit Staff.TimeSignature

        f4 f4 d2 d4 (g4) c,1 \bar "|"
        c4 c4 f2 f2 \bar "||"

        f4 f f f f f4 d2. (g4) c,1 \bar "|"
        c4 c4 f2 f2 \bar "||"

        % on 12
        f4 f f4 d2 d4 (g4) c,1 \bar "|"
        c4 c c c4 f2. f4 f2 \bar "||"

        f4 f4 d2 d4 (g4) c,1 \bar "|"
        c4 c4 f2 f4 f f2 \bar "||"

        % on 10
        f4 f f4 f d2 d4 (g4) c,1 \bar "|"
        c4 c4 f2 \bar "||"

        f4 f4 d2 d4 (g4) c,1 \bar "|"
        c4 c4 f2 f2 \bar "||"

        % on 8
        f4 f4 d2 d4 (g4) c,1 \bar "|"
        c4 c4 f2 \bar "||"

        f4 f4 d2 d4 (g4) c,1 \bar "|"
        c4 c c4 f2 f4 f2 \bar "||"

        % on 6
        f4 f f4 d2 d4 g4 c,1 \bar "|"
        c4 c c4 f2 f2 \bar "||"

        f4 f f4 d2 d4 g4 c,1 \bar "|"
        c4 c c4 f2 f4 f f f2 \bar "||"

        % REJOICE...
        f4 f4 d2 d4 g4 c,1 \bar "|"
        c4 c4 c c f2 f2 \bar "||"

        f4 f f4 d2. (g4) c,1 \bar "||"
        c4 c c4 f2 f4 f f2 \bar "|."
      }
    >>

  >>
}

\paper {
  systems-per-page = 5

  oddHeaderMarkup = \markup {
    \if \on-first-page \fill-line {
      \null
      \center-column {
        \fontsize #4 \bold "The Third Antiphon"
        "The Beatitudes"
      }
      \right-column {
        \fontsize #8 \bold "D3"
      }
    }
    \if \should-print-page-number \fill-line {
      \null
      \line { D3 - \fromproperty #'page:page-number-string }
    }
  }

  evenHeaderMarkup = \markup {
    \if \should-print-page-number \fill-line {
      \line { D3 - \fromproperty #'page:page-number-string }
      \null
    }
  }
}
