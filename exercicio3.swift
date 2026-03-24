struct ResultadoOperacao<T, E> {
    var sucesso: T?
    var erro: E?
    
    init(sucesso: T) {
        self.sucesso = sucesso
        self.erro = nil
    }
    
    init(erro: E) {
        self.sucesso = nil
        self.erro = erro
    }
}

func converterParaInteiros(strings: [String]) -> [ResultadoOperacao<Int, String>] {
    var resultados: [ResultadoOperacao<Int, String>] = []
    
    for string in strings {
        if let valorConvertido = Int(string) {
            resultados.append(ResultadoOperacao(sucesso: valorConvertido))
        } else {
            resultados.append(ResultadoOperacao(erro: "falha na conversao da string: '\(string)'"))
        }
    }
    
    return resultados
}