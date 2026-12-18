import { describe, expect, it } from 'vitest'
import sprite from '../../public/bibliotheque/02-icones/interface/enflesh-icones-sprite.svg?raw'
import iconIndex from '../../public/bibliotheque/02-icones/interface/enflesh-icones.json'
import iconsSource from '../lib/icons.ts?raw'

const spriteSymbols = [...sprite.matchAll(/<symbol id="ef-icon-([a-z0-9-]+)"/g)].map(match => match[1])
const usedSymbols = [...iconsSource.matchAll(/icon\('([a-z0-9-]+)'\)/g)].map(match => match[1])

describe('jeu d’icônes officiel ENFLESH', () => {
  it('contient les 45 symboles du sprite et de l’index', () => {
    expect(spriteSymbols).toHaveLength(45)
    expect(iconIndex).toHaveLength(45)
    expect(new Set(spriteSymbols)).toEqual(new Set(iconIndex))
  })

  it('déclare chaque symbole sur la grille 24 px avec le trait officiel', () => {
    const symbols = [...sprite.matchAll(/<symbol id="ef-icon-([a-z0-9-]+)"([^>]*)>/g)]
    expect(symbols).toHaveLength(45)
    for (const [, name, attributes] of symbols) {
      expect(attributes, name).toContain('viewBox="0 0 24 24"')
      expect(attributes, name).toContain('fill="none"')
      expect(attributes, name).toContain('stroke="currentColor"')
      expect(attributes, name).toContain('stroke-width="2"')
      expect(attributes, name).toContain('stroke-linecap="round"')
      expect(attributes, name).toContain('stroke-linejoin="round"')
    }
  })

  it('n’utilise dans l’application que des symboles officiels existants', () => {
    expect(usedSymbols.length).toBeGreaterThan(0)
    const missing = usedSymbols.filter(symbol => !spriteSymbols.includes(symbol))
    expect(missing).toEqual([])
  })

  it('utilise les nouvelles icônes dédiées au parcours et à la navigation', () => {
    expect(usedSymbols).toEqual(expect.arrayContaining(['home', 'lock', 'logout', 'chart', 'calendar']))
  })
})
