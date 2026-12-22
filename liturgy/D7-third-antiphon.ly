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
        bes4 bes4 bes4 bes4 c2. g4 g4 a2. a2 \bar "||"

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
        In_Thy_kingdom
          \once \override LyricText.self-alignment-X = #RIGHT
        remember us O Lord,
        when thou com --
          \once \override LyricText.self-alignment-X = #LEFT
        est_into Thy
      \break
        king -- dom.

          \once \override LyricText.self-alignment-X = #LEFT
        Blessed_are_the_poor in spi -- rit,
          \once \override LyricText.self-alignment-X = #LEFT
        for_theirs_is the king -- dom of
      \break
        heav -- en.

        \mark \markup \with-color #chant_red { On 12 Verses }

          \once \override LyricText.self-alignment-X = #LEFT
        Blessed_are_they that mourn,
        for they shall be com -- for -- ted.
      \break

          \once \override LyricText.self-alignment-X = #LEFT
        Blessed_are the meek,
        for they shall in -- her -- it the earth.

        \mark \markup \with-color #chant_red { On 10 Verses }

          \once \override LyricText.self-alignment-X = #LEFT
        Blessed_are
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        they_that_hunger_and_thirst
        after right -- eous -- ness,
        for they shall
      \break
        be filled.

          \once \override LyricText.self-alignment-X = #LEFT
        Blessed_are the
        mer -- ci -- ful,
        for they shall ob -- tain mer -- cy.
      \break

        \mark \markup \with-color #chant_red { On 8 Verses }
          \once \override LyricText.self-alignment-X = #LEFT
        Blessed_are the pure in heart,
        for they shall see God.

        Bless -- ed are
      \break
        the peace -- mak -- ers
        for they
          \once \override LyricText.self-alignment-X = #LEFT
        shall_be_called the child -- ren of God

      \break
        \mark \markup \with-color #chant_red { On 6 Verses }
          \once \override LyricText.self-alignment-X = #LEFT
        Blessed_are_they_which_are_persecuted for right -- eous -- ness sake,
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        for_theirs_is the king -- dom of hea -- ven.

          \once \override LyricText.self-alignment-X = #LEFT
        Blessed_are_ye_when_men_shall
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        revile_you and per -- se -- cute you,
          \once \override LyricText.self-alignment-X = #LEFT
        and_shall_say_all_manner_of_evil
      \break
        a -- gainst you
        false -- ly for My sake.

        Re -- joice and be ex -- ceed -- ing -- ly glad,
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        for_great_is_your_reward in hea -- ven.

        Glo --
          \once \override LyricText.self-alignment-X = #LEFT
        ry_to_the_Father_and_to
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        the_Son_and_to_the Holy Spi -- rit;

          \once \override LyricText.self-alignment-X = #LEFT
        Both_now_and_ever_and_unto_ages
        \break
         of a -- ges. A -- men.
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

        % Rejoice...
        c4 c2 c4 c c d2 d4 d d1 \bar "|"
        d4 d c1 c1 \bar "||"

        c2 c4 c c d2. d2 \bar "|"

        d4 d s2 c2. c4 s2 c4 c1 \bar "|."
      }

      \new Voice = "bass" \relative c {
        \key f \major
        \voiceTwo
        \cadenzaOn
        \omit Staff.TimeSignature

        f4 f4 d2. d4 f1 \bar "|"
        f4 f d2 d4 d g2. g2 \bar "||"

        d4 d g2. g2 \bar "|"
        g4 g c,2 c4 c f2. f2 \bar "||"

        % On 12 Verses
        d4 d g1 \bar "|"
        g4 c,2 c4 c f2. f4 f1 \bar "||"

        d4 d g2. \bar "|"
        g4 c,2 c4 c f2. f4 f f1 \bar "||"

        % On 10 Verses
        d4 d d g2. g4 g1 \bar "|"
        g4 c,2 c4 c f1 \bar "||"

        d4 d g2. g4 g1 \bar "|"
        g4 c,2 c4 c c f2. f1 \bar "||"

        % On 8 Verses
        d4 d g2. g4 g1 \bar "|"
        g4 c,2 c4 c f1 \bar "||"

        d4 d d d g2. g4 g1 \bar "|"
        g4 c,2 c4 c f2. f4 f f1 \bar "||"

        % On 6 Verses
        d4 d g2. g4 g g1 \bar "|"
        g4 g c,2. c4 c f2. f1 \bar "||"

        d4 d d g2. g4 g g1 \bar "|"
        g4 g g g c,2. c4 c f2. f2 \bar "||"

        % Rejoice...
        f4 f2 f4 f f d2 d4 d d1 \bar "|"
        d4 d f1 f1 \bar "||"

        f2 f4 f f d2. d2 \bar "|"
        d4 d s2 f2. f4 s2 f4 f1 \bar "|."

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
