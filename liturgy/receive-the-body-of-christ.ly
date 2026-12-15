\include "../common.ly"

#(set-global-staff-size 24)

\header {
  title    = "Receive the Body of Christ"
  composer = "Valaam Chant"
}

\score {
  <<
    \new Staff <<
      \new Voice = "melody" \relative c' { \melody
        g'2. (f4) e2 e e e f4 (g) f (e) d2 (e4 f) g1 \bar "|" \break
        g2 a g4 (f) e (f) g (f) e2 d c1 a'2 g (d4 e f g8 [f]) e1 \bar "||"
      }
      \new Voice = "ison" \relative c' { \ison
        c2 r4 r2 r r r r4 r r r r2 r4 r r1
        r2 r r4 r r r r r r a2 r
        \ison_right
        c1 \ison_zero d2 r r4 r r r8 r \ison_align c1 \bar "||"
      }
    >>

    \new Lyrics \lyricsto "melody" {
      \override LyricText.font-name = #"Pochaevsk"
      \override LyricText.font-size = #+2

      Тѣ -- ло хри -- сто -- во, при -- и -- ми -- те
      ис -- то -- чни -- ка без -- смерт -- на -- го вку -- си -- те.
    }
    \new Lyrics \lyricsto "melody" {
      \override LyricText.font-size = #-3
      TE -- LO CHRI  -- STO -- VO, PRI -- EE -- MI -- TEH
      EE -- STO -- CHNI -- KA BEZ -- SMET -- NA -- GO VKOO -- SI -- TE.
    }
  >>
}

\score {
  <<
    \new Staff <<
      \new Voice = "melody" \relative c' { \melody
        g'2. (f4) e2 e f4 (g f e) d2 e4 (f) g1 \bar "|" \break
        g2 (a g4 f) e (f) g (f e2 d2) c1 a'2 a g d4 (e f) g8 ([f]) e1 \bar "||"
      }
      \new Voice = "ison" \relative c' { \ison
        c2 r4 r4 r2 r r4 r r r r2 r4 r r1
        r2 r r4 r r r r r a2 r2
        \ison_right
        c1
        \ison_zero
        d2 r2 r r4 r r r
        \ison_align
        c1 \bar "||"
      }
    >>

    \new Lyrics \lyricsto "melody" {
      Re -- ceive the Bo -- dy of Christ, taste the foun -- tain of im -- mor -- tal -- it -- y.
    }
  >>
}

\score {
  <<
    \new Staff <<
      \new Voice = "melody" \relative c' { \melody
      g'2 g4 (f) e2 d c
      g'2 g4 (f) e2 d c
      g'2 g4 (f) e1 d c \bar "|."
      }
      \new Voice = "ison" \relative c' { \ison
      c2 r4 r r2 r r
      r2 r4 r r2 r r
      r2 r4 r
      \ison_align
      a1 r
      \ison_right
      c \bar "|."
      }
    >>

    \new Lyrics \lyricsto "melody" {
      A -- le -- lu -- i -- a,
      A -- le -- lu -- i -- a,
      A -- le -- lu -- i -- a.
    }
  >>
}


\layout {
  ragged-last = ##f % not much to pad so looks bad
}
