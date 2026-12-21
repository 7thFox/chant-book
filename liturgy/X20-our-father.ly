\include "common.ly"

\paper {

  oddHeaderMarkup = \markup {
    \if \on-first-page \fill-line {
      \null
      \center-column {
        \fontsize #4 \bold "The Lord's Prayer"
      }
      \right-column {
        \fontsize #8 \bold "X20"
        "N. Rimsky-Korsakov"
      }
    }
    \if \should-print-page-number \fill-line {
      \null
      \line { X20 - \fromproperty #'page:page-number-string }
    }
  }

  evenHeaderMarkup = \markup {
    \if \should-print-page-number \fill-line {
      \line { X20 - \fromproperty #'page:page-number-string }
      \null
    }
  }
}

\paper {
  my_footer = \markup {
    \fill-line {
      \fontsize #-1 \italic "Rev. 2026-12-20"
      % "DRAFT"
      ""
    }
  }
  oddFooterMarkup  = #my_footer
  evenFooterMarkup = #my_footer
}

\layout {
  ragged-last = ##f
}
\paper {
  systems-per-page = 5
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

        a2 a1 a1 \bar "|"

        a4 a a2 (g4 f) g1 \bar "|"
        g4 g a2 g4 f1 \bar "|"
        f4 f f2 (g4 a) bes1 \bar "|"
        bes4 bes bes2. g2 a1 \bar "|"

        a4 a a2 g4 f g1 \bar "|"
        g4 g a2 (g4) f1 \bar "|"
        f4 f f2 (g4 a) bes1 \bar "|"
        bes4 bes bes1 (g2) g f1 \bar "|."

      }
      \new Voice = "alto" \relative c'
      {
        \voiceTwo
        \cadenzaOn

        f2 f1 f1

        c4 c c2. (d4) e1
        e4 e f2 e4 d1
        d4 d d2 (e4 f) g1
        g4 g g2 (f4) e2 f1
        c4 c c2 c4 d e1
        e4 e f2 (e4) d1
        d4 d d2 (e4 f) g1
        g4 g g2 (f e) e2 c1


      }
    >>

    \new Lyrics \lyricsto "soprano" {

        Our Fa -- ther,
          \once \override LyricText.self-alignment-X = #LEFT
        Who_art_in the hea -- vens,
          \once \override LyricText.self-alignment-X = #LEFT
        hol-low-ed_be_Thy_name,
      \break
        Thy king -- dom come;
          \once \override LyricText.self-alignment-X = #LEFT
        Thy_will_be_done,_on_earth_as_it_is in
      \break
        hea -- ven;
          \once \override LyricText.self-alignment-X = #LEFT
        Give_us_this_day our dai -- ly bread.
        And for -- give
      \break
        us our debts,
          \once \override LyricText.self-alignment-X = #LEFT
        as_we_forgive our debt -- ors,
          \once \override LyricText.self-alignment-X = #LEFT
        and_lead_us_not_into
      \break
        temp -- ta -- tion,
          \once \override LyricText.self-alignment-X = #LEFT
        but_deliver_us_from the e -- vil one.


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

        c2 c1 c1
        f,4 f f2 (g4) a c1
        c4 c c2 c4 a1
        a4 a a2 (c) d1
        d4 d d2. c2 c1
        f,4 f f2 g4 a c1
        c4 c c2. a1
        a4 a a2 (c) d1
        d4 d d1 (c2) bes2 a1
      }

      \new Voice = "bass" \relative c
      {
        \voiceTwo
        \cadenzaOn
        \omit Staff.TimeSignature

        f2 f1 f1
        f4 f f2 (e4 d) c1
        c4 c f2 c4 d1
        d4 d d2 (c4 <a a'>4) <g g'>1
        <a a'>4 <a a'> <a a'>2. c2 f1
        f4 f f2 e4 d c1
        c4 c f2 (c4) d1
        d4 d d2 (c4 <a a'>) <g g'>1
        <g g'>4 <g g'> <g g'>1 (c2) c f1
      }
    >>

  >>
}

\pageBreak


\markup \fontsize #3 { \vspace #1 "Slovonic:"}
\markup {
  \override #'(line-width . 41)
  \override #'(font-name . "Pochaevsk")
  \fontsize #2
  \column
  {
    \vspace #0.5
    \wordwrap { \concat { \underline {Ѿ }че} на́шъ, }
    \vspace #0.5
    \wordwrap { иже єси на небесѣ́хъ, }
    \vspace #0.5
    \wordwrap { да свѧти́тсѧ и́мѧ Твое́, да прїидетъ \concat {\underline {ца} рствїе} Твое́, }
    \vspace #0.5
    \wordwrap { да будетъ волѧ Твоѧ́, ѧко на \concat {небе \underline {си}} и на земли́. }
    \vspace #0.5
    \wordwrap { Хлѣ́бъ на́шъ насущный \underline да́ждъ на́мъ дне́сь: }
    \vspace #0.5
    \wordwrap { и ѡста́ви на́мъ до́лги \concat { \underline {на́}шѧ,} }
    \vspace #0.5
    \wordwrap { ѧкоже и мы ѡставлѧ́емъ должникѡ́мъ \concat { \underline {на́}шимъ:} }
    \vspace #0.5
    \wordwrap { и не введи́ на́съ во \concat { иску \underline {ше́}нїе} }
    \vspace #0.5
    \wordwrap { но изба́ви насъ ѿ \concat {лу \underline {ка́}вагѡ.} }
    \vspace #0.5
  }
  \hspace #8
  \override #'(line-width . 42)
  \column
  {
    \vspace #0.5
    \wordwrap { \concat {\underline {Ot} -che} nash, }
    \vspace #0.75
    \wordwrap { i-zhe ye-si na ne-be-sek }
    \vspace #0.75
    \wordwrap { da svya-tit-sya i-mya tvo-ye da pri-i-det \underline tsar - svi-ye tvo-ye }
    \vspace #0.75
    \wordwrap { da bu-det vol-ya tvo-ya ya-ko na \concat { ne-be- \underline {si}} i na zem-li }
    \vspace #1.25
    \wordwrap { kleb nash na-sush-ni \underline dazd nam dnes }
    \vspace #1.25
    \wordwrap { i o-sta-vi nam dol-gi \concat { \underline {na}-shya,} }
    \vspace #0.75
    \wordwrap { ya-ko-zhe i mi o-stav-le-em dolz-ni-kom \concat { \underline {na}-shim} }
    \vspace #1.0
    \wordwrap { i ne ve-di nas vo \concat { is-ku- \underline {sheh} -ni-ye } }
    \vspace #0.75
    \wordwrap { no iz-ba-vi nas ot \concat { lu- \underline {ka}-va-go} }
    \vspace #0.75
  }
}


\markup \fontsize #3 { \vspace #2 "Romanian:"}
\markup {
  \override #'(line-width . 42)
  \column
  {
    \vspace #0.5 \wordwrap {
      Tatăl nostru, care ești în ceruri,
    } \vspace #0.5 \wordwrap {
      Sfințească-se numele Tău;
    } \vspace #0.5 \wordwrap {
      Vie împărăția Ta,
    } \vspace #0.5 \wordwrap {
      Facă-se voia Ta,
    } \vspace #0.5 \wordwrap {
      Precum în cer și pe pământ.
    } \vspace #0.5 \wordwrap {
      Pâinea noastră cea de-a pururea
    } \vspace #0.5 \wordwrap {
      Dă-ne-o nouă astăzi.
    } \vspace #0.5 \wordwrap {
      Și ne iartă nouă greșelile noastre,
    } \vspace #0.5 \wordwrap {
      Precum și noi iertăm greșiților noștri.
    } \vspace #1.1 \wordwrap {
      Și nu ne duce pe noi în ispită,
    } \vspace #0.5 \wordwrap {
      Ci ne izbăvește de cel viclean.
    }
    % Ta-tăl nos-tru, ca-re ești în ce-ruri,
    % Sfin-țeas-că-se nu-me-le Tău;
    % Vi-e îm-pă-ră-ți-a Ta,
    % Fa-că-se vo-ia Ta,
    % Pre-cum în cer și pe pă-mânt.
    % Pâi-nea noas-tră cea de-a pu-ru-rea
    % Dă-ne-o no-uă as-tăzi.
    % Și ne iar-tă no-uă gre-șe-li-le noas-tre,
    % Pre-cum și noi ier-tăm gre-și-ți-lor noș-tri.
    % Și nu ne du-ce pe noi în is-pi-tă,
    % Ci ne iz-bă-veș-te de cel vi-clean.
  }
  \hspace #8
  \override #'(line-width . 48)
  \column
  {
    \vspace #0.5 \wordwrap {
      \concat {\underline{Ta}-tel}
      \concat {\underline{nos}-\underline{tru},}
      \concat{\underline{ka}-re} yesh in
      \concat {\underline {che}- \underline {ru},}
    } \vspace #0.5 \wordwrap {
      \concat {Sfin- \underline {tya}-ka-se} \concat{\underline{nu}-meh-le} \concat{\underline{teh};}
    } \vspace #0.5 \wordwrap {
      \concat{\underline{Vi}-eh} em-pa-ra-tsi-ah \concat{\underline{tah},}
    } \vspace #0.5 \wordwrap {
      \concat{\underline{Fa}-ka-se} vo-yah \concat{\underline{tah},}
    } \vspace #0.5 \wordwrap {
      Pre-koom in \concat{\underline{cher}} \underline{shi} peh \concat{pa-\underline{munt}.}
    } \vspace #0.5 \wordwrap {
      \concat{\underline{Peh}-ne} \concat{\underline{nos}-\underline{tra}} cha deh \concat{pu-ru-\underline{ra}}
    } \vspace #0.5 \wordwrap {
      \concat{\underline{Deh}-ne-oh} no-uh \concat{\underline{ahs}-\underline{tuhz}.}
    } \vspace #0.5 \wordwrap {
      Shi ne \concat{\underline{yar}-ta} \concat{\underline{no}-a} gre-sheh-li-leh \concat{\underline{nos}-tri,}
    } \vspace #0.5 \wordwrap {
      Pre-koom shi no \concat{yer-\underline{tehm}} \concat{gre-\underline{shi}-ti-lor} \concat{\underline{nos}-\underline{tri}.}
    } \vspace #0.5 \wordwrap {
      Shi nu ne du-che pe \concat{\underline{noy}} in \concat{ees-\underline{pi}-\underline{tuh},}
    } \vspace #0.5 \wordwrap {
      Chi ne \concat{iz-ba-\underline{vesh}-teh} deh \underline{chel} \concat{\underline{vil}-\underline{klahn}.}
    }
  }
}
\markup {
}