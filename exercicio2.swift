func filtrarArray(array: [Int], filtro: (Int) -> Bool) -> [Int] {
    var resultado: [Int] = []
    for elemento in array {
        if filtro(elemento) {
            resultado.append(elemento)
        }
    }
    return resultado
}

let numeros = [10, 15, 20, 25, 30]
let numerosPares = filtrarArray(array: numeros) { numero in
    return numero % 2 == 0
}

class ProcessadorDeDados {
    var limite = 18
    
    lazy var filtrarComLimite: ([Int]) -> [Int] = { [weak self] array in
        guard let self = self else { return [] }
        return filtrarArray(array: array) { $0 > self.limite }
    }
}