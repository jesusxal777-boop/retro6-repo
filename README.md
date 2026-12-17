# Retro6 · repositorio iPaStore

Repositorio JSON para el iPaStore de **Retro6**, el emulador de iOS 6 para Android.

URL del repositorio:

```
https://jesusxal777-boop.github.io/retro6-repo/repo.json
```

En Retro6 también aparece como repositorio incluido: la app lo carga de aquí al abrir
iPaStore y usa la copia que lleva dentro del APK solo si no hay conexión.

## Apps

| App | Origen | Licencia | Descarga |
| --- | --- | --- | --- |
| BuzzBee | PortQuarry | Apache-2.0 | `apps/BuzzBee.ipa`, alojada en este repositorio |
| HN Reader | [ios6-apps/ios6-hnreader](https://github.com/ios6-apps/ios6-hnreader) | MIT | Release oficial en GitHub |
| Reddit Reader | [ios6-apps/ios6-redditreader](https://github.com/ios6-apps/ios6-redditreader) | MIT | Release oficial en GitHub |
| Tumbler | [ios6-apps/ios6-tumbler](https://github.com/ios6-apps/ios6-tumbler) | MIT | Release oficial en GitHub |
| 9to5Mac | [boykisserdev/9to5mac-magazine](https://github.com/boykisserdev/9to5mac-magazine) | GPL-3.0 | Release oficial en GitHub |

Las cinco son armv7, piden iOS 6.0 como mínimo, no están cifradas y funcionan sin cuentas ni
servidores propios. Cada entrada lleva el SHA-256 del archivo comprobado; Retro6 rechaza la
descarga si no coincide.

## Formato

El formato es el que entiende Retro6 (ver `docs/RETRO6.md` en el proyecto): un objeto con
`name`, `identifier`, `description` y `apps`. Cada app necesita `name` e `ipa`; el resto de
campos (`bundleID`, `version`, `minOS`, `developer`, `license`, `description`, `size`, `icon`,
`sha256`) son opcionales.

Retro6 no aloja apps de Apple ni IPAs descifradas. Para añadir una app a este repositorio,
edita `repo.json`, sube los cambios y el iPaStore la mostrará en la siguiente recarga.
