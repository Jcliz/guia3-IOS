enum Resolucao {
    case sd, hd, uhd
}

enum TipoMidia {
    case musica(titulo: String, artista: String, duracao: Int)
    case video(titulo: String, duracao: Int, resolucao: Resolucao)
    case podcast(titulo: String, host: String, episodio: Int)
}

func descreverMidia(midia: TipoMidia) {
    switch midia {
    case .musica(let titulo, let artista, let duracao):
        print("musica: '\(titulo)' por \(artista). duracao: \(duracao)s.")
    case .video(let titulo, let duracao, let resolucao):
        print("video: '\(titulo)'. duracao: \(duracao)s, resolucao: \(resolucao).")
    case .podcast(let titulo, let host, let episodio):
        print("podcast: '\(titulo)' apresentado por \(host). episodio: \(episodio).")
    }
}