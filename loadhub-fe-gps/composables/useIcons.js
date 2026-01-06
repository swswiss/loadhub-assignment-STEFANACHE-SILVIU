export function useIcons() {
  const iconModules = import.meta.glob('../assets/*.svg', {
    eager: true,
    import: 'default'
  })

  return Object.fromEntries(
    Object.entries(iconModules).map(([path, mod]) => {
      const name = path.split('/').pop().replace('.svg', '')
      return [name, mod]
    })
  )
}
