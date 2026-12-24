\include "common.ly"

\paper {

  oddHeaderMarkup = \markup {
    \if \on-first-page \fill-line {
      \null
      \center-column {
        \override #'(font-name . "Pochaevsk")
        \fontsize #4 \bold "Съ на́ми бо́гъ"
        "God is with us"
      }
      \right-column {
        \fontsize #8 \bold "A1"
      }
    }
    \if \should-print-page-number \fill-line {
      \null
      \line { A1 - \fromproperty #'page:page-number-string }
    }
  }

  evenHeaderMarkup = \markup {
    \if \should-print-page-number \fill-line {
      \line { A1 - \fromproperty #'page:page-number-string }
      \null
    }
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

\layout {
  \context {
    \Score
    \override NonMusicalPaperColumn.line-break-permission = ##f
  }
}
\paper {
  systems-per-page = 6
}

\score {
  <<
    \new Staff  \with { \consists Merge_rests_engraver }
    <<
      \new Voice = "soprano" \relative c''
      {
        \autoBeamOff
        \key f \major
        \voiceOne
        \cadenzaOn
        \omit Staff.TimeSignature
        % \time 4/4

        \mark \markup \box "A"
        a2 a2 a2 r2 \bar "|"
        c8 c d ([c]) bes a a ([g]) g4  \bar "|"
        g8 a c ([bes]) a g bes2 a2  \bar "|"
        a8 a bes4 a8 a bes4 bes2  \bar "|"
        g8 g a4 g8 g a4 a4.  \bar "|"

        g8 a bes c4. bes8 a  \bar "|"
        g8  a bes c4. bes8 a2  \bar "|"
        bes4 bes a2 g a1 \bar "||"
        a8 a a4 g a2 \bar "||"

      }
      \new Voice = "alto" \relative c'
      {
        \autoBeamOff
        \voiceTwo
        % \cadenzaOn

        f2 e f r \bar "|"
        a8 a bes ([a]) g f f ([e]) e4 \bar "|"
        e8 f a ([g]) f e g2 f \bar "|"
        fis8 fis g4 fis8 fis g4 g2 \bar "|"
        e8 e f4 e8 e f4 f4. \bar "|"
        e8 f g a4. g8 f \bar "|"
        e8 f g a4. g8 f2 \bar "|"
        g4 g f2 e f1 \bar "||"

      }
    >>

    \new Lyrics \lyricsto "soprano" {
      \override LyricText.font-name = #"Pochaevsk"
      \override LyricText.font-size = #+2

        Съ_на́ -- ми бо́гъ,
        ра -- зꙋ -- мѣ́й -- те ꙗ҆ -- зы́ -- цы,
        ра -- зꙋ -- мѣ́й -- те ꙗ҆ -- зы́ -- цы,
      \break
        ра -- зꙋ -- мѣ́й -- те ꙗ҆ -- зы́ -- цы,
        ра -- зꙋ -- мѣ́й -- те ꙗ҆ -- зы́ -- цы,
        и҆ по -- ка -- рѧ́й --
      \break
        те -- сѧ,
        и҆ по -- ка -- рѧ́й -- те -- сѧ,
        ꙗ́ -- кѡ Съ_на́ -- ми бо́гъ.
        ꙗ́ -- кѡ Съ_на́ -- ми бо́гъ.
      }
      \new Lyrics \lyricsto "soprano" {
        SNA -- MI BOG,
        RA -- ZOO -- MYE -- TEH YA -- ZI -- TSI,
        RA -- ZOO -- MYE -- TEH YA -- ZI -- TSI,
        RA -- ZOO -- MYE -- TEH YA -- ZI -- TSI,
        RA -- ZOO -- MYE -- TEH YA -- ZI -- TSI,
        EE PO -- KAR -- YAJ -- TES -- YA,
        EE PO -- KAR -- YAJ -- TES -- YA,
        YA -- KO SNA -- MI BOG.
        YA -- KO SNA -- MI BOG.
    }


    \new Staff  \with { \consists Merge_rests_engraver }
    <<
      \new Voice = "tenor" \relative c'
      {
        \autoBeamOff
        \key f \major
        \voiceOne
        % \clef "treble_8"
        \clef bass
        \cadenzaOn
        \omit Staff.TimeSignature

        c2 c c r \bar "|"
        f8 f f4 c8 c c4 c \bar "|"
        c8 c c4 c8 c c2 c \bar "|"
        d8 d d4 d8 d d4 d2 \bar "|"
        c8 c c4 c8 c c4 c4. \bar "|"

        c8 c c f4. c8 c  \bar "|"
        c8 c c f4. c8 c2 \bar "|"

        d4 d c2 c c1 \bar "||"
        c8 c c4 c c2 \bar "||"

      }

      \new Voice = "bass" \relative c
      {
        \autoBeamOff
        \voiceTwo
        \cadenzaOn
        \omit Staff.TimeSignature

        f2 c f r \bar "|"
        f8 f f4 e8 f c4 c \bar "|"
        c8 c c4 c8 c c4 (d8 [e]) f2 \bar "|"
        d8 d g4 d8 d g4 g2 \bar "|"
        c,8 c f4 c8 c f4 f4. \bar "|"
        c8 f f f4. f8 f8 \bar "|"
        f8 f f f4. f8 f2 \bar "|"
        bes,4 bes c2 c f1 \bar "||"
        f8 f f4 c f2 \bar "||"

      }
    >>

  >>
}

\score {
  \layout { ragged-last = ##f }
  <<
    \new Staff  \with { \consists Merge_rests_engraver }
    <<
      \new Voice = "soprano" \relative c''
      {
        \autoBeamOff
        \key f \major
        \voiceOne
        \cadenzaOn
        \omit Staff.TimeSignature
        % \time 4/4

        \mark \markup \box "B"

        a4 a g2 a2 r2 \bar "|"
        c8 c d ([c]) bes ([a]) a ([g]) g4 \bar "|"
        g8 a c ([bes]) a ([g]) bes2 a2 \bar "|"
        a8 a bes4 a bes bes2 \bar "|"
        g8 g a4 g a a4. \bar "|"
        g8 a ([bes]) c4. bes8 a8 ([g]) \bar "|"
        a8 ([bes]) c4. bes8 a2 \bar "|"
        bes4 bes a2 g a1 \bar "||"
        a8 a a4 g a2 \bar "||"



      }
      \new Voice = "alto" \relative c'
      {
        \autoBeamOff
        \voiceTwo
        \cadenzaOn

        f4 f e2 f r \bar "|"
        a8 a bes ([a]) g ([f]) f ([e]) e4 \bar "|"
        e8 f a ([g]) f ([e]) g2 f \bar "|"

      }
    >>

    \new Lyrics \lyricsto "soprano" {
        God is with us:
        Un -- der -- stand ye na -- tions,
        Un -- der -- stand ye na -- tions,
      \break
        Un -- der -- stand ye na -- tions,
        Un -- der -- stand ye na -- tions,
        And sub -- mit your -- selves,
      \break
        Sub -- mit your -- selves:
        For God is with us.
        For God is with us.
    }


    \new Staff  \with { \consists Merge_rests_engraver }
    <<

      \new Voice = "tenor" \relative c'
      {
        \autoBeamOff
        \key f \major
        \voiceOne
        \clef "treble_8"
        % \clef bass
        \cadenzaOn
        \omit Staff.TimeSignature

      }

      \new Voice = "bass" \relative c
      {
        \autoBeamOff
        \voiceTwo
        \cadenzaOn
        \omit Staff.TimeSignature

      }
    >>

  >>
}

\score {
  <<
    \new Staff <<
      \new Voice = "soprano" \relative c''
      {
        \autoBeamOff
        \key f \major
        \voiceOne
        \cadenzaOn
        \omit Staff.TimeSignature
        % \time 4/4

        \textMark "Tone 1:"
        f,4 f f g2 (a) f4 f4 g a bes2 \bar "|"
        a4 a a4 g2 g4 g f1 \bar "||"
      }
      \new Voice = "alto" \relative c'
      {
        \autoBeamOff
        \voiceTwo
        % \cadenzaOn

      }
    >>

    \new Lyrics \lyricsto "soprano" {
        God is the Lord,
          \once \override LyricText.self-alignment-X = #LEFT
        and_hath_revealed
          \once \override LyricText.self-alignment-X = #RIGHT
        Himself un -- to us.
          \once \override LyricText.self-alignment-X = #LEFT
        Blessed_is_he
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        that_cometh_in the name of the Lord.
    }


    \new Staff <<

      \new Voice = "tenor" \relative c'
      {
        \autoBeamOff
        \key f \major
        \voiceOne
        \clef "treble_8"
        % \clef bass
        % \cadenzaOn
        % \omit Staff.TimeSignature

      }

      \new Voice = "bass" \relative c
      {
        \autoBeamOff
        \voiceTwo
        % \cadenzaOn
        % \omit Staff.TimeSignature

      }
    >>

  >>
}