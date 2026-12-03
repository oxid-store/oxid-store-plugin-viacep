# ViaCEP: instruções de integração

Plugin OxidStore do tipo `address`. Consulta um CEP brasileiro e devolve o endereço.
Use este arquivo ao programar o storefront.

## Rota

`GET /api/v1/storefront/address/{cep}` (pública). Aceita `01310100` ou `01310-100`.

Resposta `200`:

```json
{
  "zip": "01310-100",
  "street": "Avenida Paulista",
  "complement": "de 612 a 1510 - lado par",
  "neighborhood": "Bela Vista",
  "city": "São Paulo",
  "state": "SP"
}
```

| Status | Significado |
| :--- | :--- |
| `404` | CEP não encontrado ou sem 8 dígitos, ou nenhum plugin `address` ativo |
| `400` | Caracteres inválidos no CEP, ou falha na consulta ao ViaCEP |

## Regras para o front-end

1. Consulte somente quando o CEP tiver 8 dígitos.
2. Descarte a resposta se o CEP do campo já mudou.
3. Deixe todos os campos editáveis. Em qualquer erro, siga com o preenchimento manual.
4. `street` e `neighborhood` vêm vazios em cidades com CEP único. Não apague o que o cliente digitou.
5. `complement` do ViaCEP descreve a faixa de numeração. Não o use como complemento do cliente.
6. Não chame `viacep.com.br` direto do navegador. Use a rota da loja.

## Exemplo

```ts
async function lookupCep(value: string) {
  const cep = value.replace(/\D/g, '')
  if (cep.length !== 8) return null
  const res = await fetch(`/api/v1/storefront/address/${cep}`)
  return res.ok ? res.json() : null
}
```
