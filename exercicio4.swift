protocol Desenhavel {
    var area: Double { get }
    func desenhar()
}

extension Desenhavel {
    func imprimirDescricao() {
        print("forma geometrica com area total de \(area)")
    }
}

struct Circulo: Desenhavel {
    var raio: Double
    var area: Double {
        return Double.pi * raio * raio
    }
    
    func desenhar() {
        print("desenhando circulo de raio \(raio)")
    }
}

struct Retangulo: Desenhavel {
    var largura: Double
    var altura: Double
    var area: Double {
        return largura * altura
    }
    
    func desenhar() {
        print("desenhando retangulo de \(largura) x \(altura)")
    }
}

func renderizarFormas(formas: [Desenhavel]) {
    for forma in formas {
        forma.desenhar()
        forma.imprimirDescricao()
    }
}