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
      \new Voice = "soprano" \relative c' {
        \key f \major
        \voiceOne
        \cadenzaOn
        \omit Staff.TimeSignature

        a'4 a4 g a2 a2 \bar "||"

        a4 a bes2 (c) a4 (bes) c d2 \bar "|"
        c4 c4 bes2 bes4 bes a2 \bar "||"

        a4 a a bes2 c a4 (bes) c d2 \bar "|"
        c4 c c bes2 a \bar "||"

        a4 a bes2 c2 a4 bes c d2 \bar "|"
        c4 c c c bes2 a \bar "||"

        a4 a bes2 (c) a4 a a bes c d2 \bar "|"
        c4 c bes2 a \bar "||"

        a4 a a bes2 (c) a4 (bes c) d2 d \bar "|"
        c4 c bes1 a \bar "|."
      }
      \new Voice = "alto" \relative c' {
        \voiceTwo
        \cadenzaOn

        f4 f e f2 f2 \bar "||"

        f4 f g2 (a) f4 (g) a bes2
        a4 a g2 g4 g f2

        f4 f f g2 a f4 (g) a bes2
        a4 a a g2 f2

        f4 f g2 a f4 g a bes2
        a4 a a a g2 f

        f4 f g2 (a) f4 f f g a bes2
        a4 a g2 f

        f4 f f g2 (a) f4 (g a) bes2 bes
        a4 a g1 f


      }
    >>

    \new Lyrics \lyricsto "soprano" {

          \once \override LyricText.self-alignment-X = #LEFT
        Glory_to_the_Father,_and_to_the_Son,_and_to_the
        Ho -- ly Spi -- rit.
      \break


        Praise the Lord, O my soul,
          \once \override LyricText.self-alignment-X = #LEFT
        I_will_praise_the_Lord as long
      \break
        as I live;


        I will
        sing prais -- es to my God,
        while I have be -- ing.
      \break


          \once \override LyricText.self-alignment-X = #LEFT
        Put_not_your_trust in
        princ -- es in sons of men
          \once \override LyricText.self-alignment-X = #LEFT
        in_whom_there
      \break
        is no sal -- va -- tion.


          \once \override LyricText.self-alignment-X = #LEFT
        When_his_breath
        de -- parts he re -- turns
      \break
        to his earth;
          \once \override LyricText.self-alignment-X = #LEFT
        On_that_very_day_his plans per -- ish.


      \break
        The Lord will reign for -- ev -- er;
          \once \override LyricText.self-alignment-X = #LEFT
      \break
        Thy_God,_O_Zion,_to_all_gen -- er -- a -- tions.
    }

    \new Staff <<

      \new Voice = "tenor" \relative c' {
        \key f \major
        \cadenzaOn
        \voiceOne
        \clef bass
        % \clef "treble_8"
        \omit Staff.TimeSignature

        c4 c c c2 c2 \bar "||"

        c4 c e2 (f) f f4 f2
        f4 f e2 e4 e c2

        c4 c c e2 f f f4 f2
        f4 f f e2 c

        c4 c e2 f f4 f f f2
        f4 f f f e2 c

        c4 c e2 (f) f4 f f f f f2
        f4 f e2 c

        c4 c c e2 (f) f2. f2 f
        f4 f e1 c1

      }

      \new Voice = "bass" \relative c {
        \key f \major
        \voiceTwo
        \cadenzaOn
        \omit Staff.TimeSignature

        f4 f c f2 f2 \bar "||"

        f4 f c2 (f) f f4 bes2
        f4 f c2 c4 c f2

        f4 f f c2 f2 f f4 bes2
        f4 f f c2 f2

        f4 f c2 f f4 f f bes2
        f4 f f f c2 f

        f4 f c2 (f) f4 f f f f bes2
        f4 f c2 f

        f4 f f c2 (f) f2. bes2 bes
        f4 f c1 f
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
        \fontsize #4 \bold "The Second Antiphon"
        "Psalm 145"
      }
      \right-column {
        \fontsize #8 \bold "C1-B"
        % "Bishop Nikanor"
      }
    }
    \if \should-print-page-number \fill-line {
      \null
      \line { C1-B - \fromproperty #'page:page-number-string }
    }
  }

  evenHeaderMarkup = \markup {
    \if \should-print-page-number \fill-line {
      \line { C1-B - \fromproperty #'page:page-number-string }
      \null
    }
  }
}