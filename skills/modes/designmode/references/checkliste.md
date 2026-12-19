# Checkliste für jedes Mockup und jeden UI-Step

Quelle: `_alt/designmode` · [WCAG 2.2](https://www.w3.org/TR/WCAG22/)

**Lesbarkeit**
- Fließtext ≥ 16px, Zeilenhöhe 1.4–1.6
- Zeilenlänge ~45–75 Zeichen (`max-width: 65ch`)
- Höchstens 2 Schriftfamilien und ~5 Schriftgrößen aus fester Skala

**Kontrast (WCAG AA)**
- Text ≥ 4.5:1, großer Text (≥ 24px bzw. ≥ 18.5px fett) ≥ 3:1
- UI-Elemente und Icons ≥ 3:1
- Information nie **nur** über Farbe

**Bedienung**
- Klickflächen auf Touch ≥ 44×44px, sonst ≥ 24×24px
- Sichtbarer Fokus-Stil, kein `outline: none` ohne Ersatz
- Bei 320px Breite kein horizontales Scrollen

**Konsistenz**
- Abstände aus einer Skala (4/8/16/24/32)
- Farben und Größen als Variablen, keine verstreuten Hex-Werte
- Ein Hauptbutton-Stil pro Screen
