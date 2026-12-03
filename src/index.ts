// Plugin OxidStore do tipo `address`: consulta um CEP brasileiro no ViaCEP.

interface LookupInput {
  zip: string
}

interface ViaCepResponse {
  erro?: boolean | string
  cep: string
  logradouro: string
  complemento: string
  bairro: string
  localidade: string
  uf: string
}

export function lookup_address(): number {
  const input: LookupInput = JSON.parse(Host.inputString())
  const cep = input.zip.replace(/[\s-]/g, '')
  // A validação estrita também impede que a entrada altere o caminho da URL.
  if (!/^\d{8}$/.test(cep)) return notFound()

  const res = Http.request({ url: `https://viacep.com.br/ws/${cep}/json/`, method: 'GET' })
  if (res.status !== 200) throw new Error(`ViaCEP respondeu HTTP ${res.status}`)

  const data: ViaCepResponse = JSON.parse(res.body)
  if (data.erro) return notFound()

  Host.outputString(
    JSON.stringify({
      zip: data.cep,
      street: data.logradouro,
      complement: data.complemento,
      neighborhood: data.bairro,
      city: data.localidade,
      state: data.uf,
    }),
  )
  return 0
}

function notFound(): number {
  Host.outputString('null')
  return 0
}
