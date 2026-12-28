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
      "DRAFT"
      ""
    }
  }
  oddFooterMarkup  = #my_footer
  evenFooterMarkup = #my_footer
}

\score {
  <<
    \transpose d g,
    \new Staff <<
      \new Voice = "soprano" \relative c'' {
        \key c \major
        \voiceOne
        \cadenzaOn
        \omit Staff.TimeSignature
        \omit Rest


        d4 f f e r4 f2 r4 e4 r4 d1 \bar "|"
        r4 d4 r4 e8 ([f]) r4 g4 g r4 g8 ([f]) e ([f]) r4
        \break
        g4 r4  f2 (e4 f e d e2 d4) d1 \bar "||"

        r4 d4 f f r4 e r4 f (e4) d1 \bar "|"
        \break
        d4 (e8 [f]) r4 g4 r4 g r4 g r4 g8 ([f]) e ([f]) r4 g4 r4 f2 (e4 f e d e2 d4) d1 \bar "||"

        \break
        % On 12 Verses
        d4 f  r4 e r4 f r4 e4 r4 d1 \bar "|"
        r4 d4 (e8 [f]) r4 g4 r4 g8 ([f]) r4 e4 r4 f2 (e4 f e) d (e2 d4) d1 \bar "||"

        \break
        d4 f r4 e (f) r4 e4 r4 d1 \bar "|"
        r4 d4 (e8 [f]) r4 g4 r4 g r4 g8 ([f]) e8 ([f]) g4 r4 g r4 f2 (e4 f e d e2 d1) \bar "||"

        \break
        % On 10 Verses
        d4 f f e r4 f e4 d1 \bar "|"
        r4 d4 (e8 [f]) r4 g4
        \break
        g8 ([f]) r4 e4 r4 f2 (e4 f e d e2 d1) \bar "||"

        r4 d4 f r4 f r4 e r4 f e4 d1 \bar "|"
        \break
        d4 (e8 [f]) r4 g4 r4  g8 ([f]) r4 e ([f]) g4 r4 f2 (e4 f e d e2 d4) d1 \bar "||"

        % On 8 Verses
        r4 d4 f r4 f r4 e r4 f r4 e4 r4 d1 \bar "|"
        \break
        d4 (e8 [f]) r4 g4 r4 g8 ([f]) r4 e4 r4 f2 (e4 f e d e2 d1) \bar "||"

        r4 d4 f r2 f4 e r2 f4 e4 d1 \bar "|"
        \break
        d4 (e8 [f]) r4 g4 r4 g r4 g8 ([f]) r4 e8 ([f]) r4 g4 r4 f2 (e4 f e) d r4 e2 (d4) r4 d1 \bar "||"

        % On 6 Verses
        r4 d4 f
        \break
        f f r4 e r4 f f e4 r4 d1 \bar "|"
        r4 d4 (e8 [f]) r4 g4 r4 g r4 g r4 g8 ([f]) e ([f]) r4 g4
        \break
        f2 (e4 f e d e2 d4) d1 \bar "||"

        r4 d4 f f r4 e r4 f f e4 r4 d1 \bar "|"
        \break
        d4 r4 e8 ([f]) r4 g4 g g8 ([f]) r4 e8 ([f] g4) r4 f2 (e4 f) e r4 d r4 e2 (d4) r4 d1 \bar "||"

        % Rejoice...
        \break
        d4 f r2 f4 r4 f4 r2 e4 f f e4 r4 d1 \bar "|"
        r4 d4 (e8 [f]) r4 g4 r4 g r4 g r4 g8 ([f]) e ([f]) r4 g4
        \break
        f2 (e4 f e d e2 d4) d1 \bar "||"

        r4 d4 f f e f e4 d1 \bar "|"
        r4 d4 r4 e8 ([f]) r4 g4 r4 g8 ([f]) e4
        \break
        f2 (e4 f e d e2 d4) d1 \bar "||"

        r4 d4 r4 f r4 e r4 f (e4) d1 \bar "|"
        r4 d4 r4 e8 ([f]) g4 r4 g8 ([f]) e ([f]) r4 g4
        \break
        f2 (e4) f (e) r4
        \caesura
        r4 d (e2 d4) d1 \bar "|."
      }
      \new Voice = "alto" \relative c' {
        \voiceTwo
        \cadenzaOn
        \omit Rest

        d'4 d d d r4 d2 r4 d4 r4 s1
        r4 d4 r4 d r4 c c r4 c c r4
        c r4 c1 ~ c (d4) s1

        r4 d4 d d r4 d r4 d2 s1
        d2 r4 c r4 c r4 c r4 c c r4 c r4 c1 ~ c (d4) s1

        % On 12 Verses
        d4 d r4 d r4 d r4 d4 r4 s1
        r4 d2 r4 c r4 c r4 c r4 c1 (c4) c2. (d4) s1

        d4 d r4 d2 r4 d r4 s1
        r4 d2 r4 c r4 c r4 c c c r4 c r4 c1 ~ c (s1)

        % On 10 Verses
        d4 d d d r4 d4 d s1
        r4 d2 r4 c
        c r4 c r4 c1 ~ c (s1)

        % d4 d d d d2 s1
        % d2 c c c c c c c1 ~ c (d4) s1

        % On 10 Verses
        % On 8 Verses
        % On 6 Verses
        % Rejoice...

      }
    >>

    \new Lyrics \lyricsto "soprano"
    {
        In
          \once \override LyricText.self-alignment-X = #LEFT
        Thy_kingdom_re -- mem -- ber us O Lord,
        when Thou com -- est in -- to Thy king -- dom.

        Bless --
          \once \override LyricText.self-alignment-X = #LEFT
        ed_are_the poor in spi -- rit,
        for theirs is the king -- dom of heav -- en.

        \mark \markup \with-color #chant_red { On 12 Verses }

        Bless -- ed are they that mourn,
        for they shall be com -- for -- ted.

        Bless -- ed are the meek,
        for they shall in -- her -- it the earth.

        \mark \markup \with-color #chant_red { On 10 Verses }

        Bless --
          \once \override LyricText.self-alignment-X = #LEFT
        ed_are_they_that_hunger_and_thirst af -- ter right -- eous -- ness,
        for they shall be filled.

        Bless -- ed are the mer -- ci -- ful,
        for they shall ob -- tain mer -- cy.

        \mark \markup \with-color #chant_red { On 8 Verses }

        Bless -- ed are the pure in heart,
        for they shall see God.

        Bless -- ed are the peace -- mak -- ers
        for they shall be called the child -- ren of God

        \mark \markup \with-color #chant_red { On 6 Verses }

        Bless --
          \once \override LyricText.self-alignment-X = #LEFT
        ed_are_they
          \once \override LyricText.self-alignment-X = #LEFT
        which_are
          \once \override LyricText.self-alignment-X = #RIGHT
        persecuted for right -- eous -- ness sake,
        for theirs is the king -- dom of hea -- ven.

        Bless --
          \once \override LyricText.self-alignment-X = #LEFT
        ed_are_ye_when_men_shall_revile
         you and per -- se -- cute you,
        and shall
          \once \override LyricText.self-alignment-X = #LEFT
        say_all_manner_of_evil a -- gainst you false -- ly for My sake.

        Re -- joice and be ex -- ceed -- ing -- ly glad,
        for great is your re -- ward in hea -- ven.

        Glo --
          \once \override LyricText.self-alignment-X = #LEFT
        ry_to_the Father and to the Son
        and to the Ho -- ly Spi -- rit;

        Both now and ev -- er
        and un -- to a -- ges of a -- ges. A -- men.
    }

    \transpose d g,
    \new Staff <<
      \new Voice = "tenor" \relative c' {
        \key c \major
        \cadenzaOn
        \voiceOne
        % \clef bass
        \clef "treble_8"
        \omit Staff.TimeSignature

        % d'4 a4 a a a2 a4 d1
        % d4 a4 g4 g g g g g1 ~ g (d'4) d1

        % On 12 Verses
        % On 10 Verses
        % On 8 Verses
        % On 6 Verses
        % Rejoice...
      }

      \new Voice = "bass" \relative c {
        \key f \major
        \voiceTwo
        \cadenzaOn
        \omit Staff.TimeSignature

        % d'4 d d d d2 d4 d1
        % d4 d c c c c c c1 ~ c (d4) d1

        % On 12 Verses
        % On 10 Verses
        % On 8 Verses
        % On 6 Verses
        % Rejoice...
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
        \fontsize #8 \bold "D9"
        "Valaam Melody"
      }
    }
    \if \should-print-page-number \fill-line {
      \null
      \line { D9 - \fromproperty #'page:page-number-string }
    }
  }

  evenHeaderMarkup = \markup {
    \if \should-print-page-number \fill-line {
      \line { D9 - \fromproperty #'page:page-number-string }
      \null
    }
  }
}
