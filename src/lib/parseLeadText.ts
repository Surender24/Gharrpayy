export function parseLeadText(text: string) {
  const lines = text.split("\n")
  const data: any = {}

  lines.forEach(line => {
    const [key, value] = line.split(":")
    if (key && value) {
      data[key.trim().toLowerCase()] = value.trim()
    }
  })

  return data
}