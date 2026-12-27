# 👵 ARA 5490 · Planificador · Abuelos y Nietos

[![CI](https://github.com/allyxzs/ara5490/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5490/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5490/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5490/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5490/)

## Acerca de
Agente local-first y trilingüe para **Abuelos y Nietos** en el rol de **Planificador**. Planifica tareas, plazos, presupuesto y cuenta regresiva.

- 👵 Metas de abuelos y nietos
- 👵 Kit de abuelos y nietos
- 👵 Calendario de abuelos y nietos
- 👵 Favoritos de abuelos y nietos

## Captura
![ARA 5490 screenshot](docs/screenshot.png)

## Demostración
![ARA 5490 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Ningún dato de niños sale de este dispositivo; contenido educativo según seguridad infantil.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5490.cr` with specs in `spec/ara5490_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
