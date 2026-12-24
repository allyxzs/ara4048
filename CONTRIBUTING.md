# Contribuindo · ARA 4048 Chronicler

Obrigado pelo interesse em contribuir com o Chronicler.

## Antes de começar

- Leia `docs/guide.md` e `examples/scenarios.md`.
- Preserve o modelo local-first: sem conta e sem envio de dados ao servidor.
- Atualize os três idiomas (EN/PT/ES) quando mudar textos.

## Mapa de arquivos

- `index.html` — experiência web
- `src/ara4048.cr` — núcleo Crystal
- `src/demo.cr` — demonstração executável
- `spec/ara4048_spec.cr` — especificações Crystal
- `tests/run.mjs` — verificações Node
- `docs/` — guia, banner, screenshot e demo

## Desenvolvimento

```sh
crystal run src/demo.cr -- pt
crystal spec
node tests/run.mjs
```

## Commits

- Faça commits pequenos e descritivos.
- Execute `crystal spec` e `node tests/run.mjs` antes de enviar.
- Atualize `CHANGELOG.md` quando o comportamento mudar.

Ao contribuir, você concorda com a licença MIT deste repositório.
