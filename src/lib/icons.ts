/**
 * Icônes de l'interface — jeu officiel ENFLESH (34 symboles, grille 24 px,
 * trait 2 px, terminaisons arrondies, currentColor).
 *
 * Les noms historiques sont conservés pour éviter un remplacement massif
 * des usages existants dans App.tsx.
 */
import { createElement } from 'react'
import type { ReactElement } from 'react'

type IconProps = {
  size?: number
  className?: string
}

const spriteUrl = '/bibliotheque/02-icones/interface/enflesh-icones-sprite.svg#'

function icon(symbol: string) {
  return function EnfleshIcon({ size = 24, className }: IconProps): ReactElement {
    return createElement(
      'svg',
      {
        className: className ? `ef-icon ${className}` : 'ef-icon',
        width: size,
        height: size,
        viewBox: '0 0 24 24',
        'aria-hidden': true,
        focusable: 'false',
      },
      createElement('use', { href: `${spriteUrl}ef-icon-${symbol}` })
    )
  }
}

export const ArrowRight = icon('arrow-right')
export const ExternalLink = icon('external-link')
export const BookOpen = icon('education')
export const ChevronLeft = icon('arrow-left')
export const Check = icon('check')
export const Clock = icon('info')
export const Minimize2 = icon('minus')
export const Maximize2 = icon('plus')
export const Monitor = icon('device')
export const Download = icon('download')
export const DownloadIcon = icon('download')
export const Settings = icon('tools')
export const Github = icon('external-link')
export const Home = icon('grid')
export const LockKeyhole = icon('alert')
export const Moon = icon('moon')
export const Play = icon('arrow-right')
export const LogOut = icon('arrow-right')
export const Sun = icon('sun')
export const TrendingUp = icon('arrow-up-right')
export const UserRound = icon('user')
