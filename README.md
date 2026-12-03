# OxidStore plugin: ViaCEP

Plugin `address` para o [OxidStore](https://github.com/oxid-store/oxid-store). Preenche o endereço do cliente a partir do CEP usando o [ViaCEP](https://viacep.com.br). Escrito em TypeScript com o Extism JS PDK.

**Requisito:** uma versão do OxidStore com suporte ao tipo de plugin `address`.

## Build

Precisa só do Docker (x86_64):

```bash
./build.sh
```

## Instalação

1. Abra o Admin em `/admin/plugins`.
2. Envie `dist/viacep.oxid`.
3. Ative o plugin.

```bash
curl http://localhost:5150/api/v1/storefront/address/01310100
```

## Integração no storefront

Veja [AGENTS.md](AGENTS.md). Ele vai dentro do pacote `.oxid` e é opcional em qualquer plugin.
