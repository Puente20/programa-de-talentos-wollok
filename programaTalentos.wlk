object escenario {
  var metrostotales = 20
  method tamaño() {
    return metrostotales
  }
  method cambiarTamaño(nuevoTamaño) {
  metrostotales = nuevoTamaño
  }
}
class Jurado{
  method valorar(artista){}
}
class JuradoCalidadMusical inherits Jurado{
  var tope
  override method valorar(artista) {
    return (2 * artista.calidadMusical()).min(tope)
  }
  method ajuste(){
    tope=tope-2
  }
}
class Juradousoescenario inherits Jurado{
  var animo
  var nivelEntusiasmo
  method bonus() {
    if (animo == "enojado") return 1
    else if (animo == "entusiasmado") return nivelEntusiasmo
    else if (animo == "efusivo") return 10
    else return 
  }
  override method valorar(artista) {
    var porcentajeOcupacion = artista.ocupacionEscenario() / escenario.tamaño() * 100
    return (porcentajeOcupacion / 10) + self.bonus()
  }
  method ajuste() {
    if (animo == "entusiasmado") {
      nivelEntusiasmo = nivelEntusiasmo - 1
     }
     // Si está enojado, no hace nada
  }
  method buenasNoticias() {
    if (animo == "enojado") {
      animo = "entusiasmado"
      nivelEntusiasmo = 5
    } 
    else {
      if (animo == "entusiasmado") {
        animo = "efusivo"} 
      else {
        if (animo == "efusivo") {
          animo = "enojado"
        }
      }
    }
  }
  }
object mozart inherits JuradoCalidadMusical(tope=10){
}
object beethoven inherits JuradoCalidadMusical(tope=20){
}
object jackson inherits Juradousoescenario(animo="entusiasmado", nivelEntusiasmo=3){
}
const badBunny = new Juradousoescenario(animo="enojado", nivelEntusiasmo=1)
const deiV = new Juradousoescenario(animo="efusivo", nivelEntusiasmo=10)
const anuel = new JuradoCalidadMusical (tope=30)
class Participantes{
    method calidadMusical() { }
    method ocupacionEscenario() { }
    method ensayar() { }
}
class ConBanda inherits Participantes{
    var costo
    var energia = 0
    method energia(){
      return energia
    }
    override method calidadMusical() = 5 + costo
    override method ocupacionEscenario() = 10 * costo
    override method ensayar() {
        costo = costo * 2
    }
}
object taylor inherits ConBanda(costo=1){
}

class Grupo inherits Participantes{
    var integrantes
    var energia = 0
    method energia(){
      return energia
    } 
    override method calidadMusical() = integrantes.size() * 2
    override method ocupacionEscenario() = integrantes.map({nombre => nombre.length()}).sum()
    override method ensayar() {
        integrantes = integrantes.filter({nombre => nombre.length() <= 5})
    }
}
object morat inherits Grupo(integrantes = ["Juan", "Pablo", "Simón", "Martín"]) {
}

class Solitario inherits Participantes{
    var espacioOcupado
    var energia = 0
    method energia(){
      return energia
    }
    override method calidadMusical() = 10
    override method ocupacionEscenario() = 1
    override method ensayar() {
        // No le afecta
    }
}
object silvio inherits Solitario(espacioOcupado=1){
}
class DJ inherits Participantes {
    var beatsPorMinuto
    var luces
    var energia = 0
    method energia() {
        return energia
    }
    override method calidadMusical() = beatsPorMinuto / 10 + luces
    override method ocupacionEscenario() = 3 + luces
    override method ensayar() {
        beatsPorMinuto = beatsPorMinuto + 20
        luces = luces + 1
    }
}
object marshmello inherits DJ(beatsPorMinuto=120, luces=5) {
}
object programaTalentos {
    var participantes = []
    var jurados = []
    var escenarioActual = escenario

    method juradosIniciales() {
        self.cambiarJurado([mozart, beethoven, anuel])
    }
    method inscribir(participante) {
        participantes.add(participante)
    }
    method baja(participante) {
        participantes = participantes.filter({p => p != participante})
    }
    //se agregan como una lista ([j1,j2,j3])
    method cambiarJurado(nuevos) {
        jurados.clear()
        nuevos.forEach({j => jurados.add(j)})
    }
    method cambiarEscenario(nuevoTamaño) {
        escenarioActual.cambiarTamaño(nuevoTamaño)
    }
    method puntaje(participante) {
        return jurados.map({j => j.valorar(participante)}).sum()
    }
    method ganador() {
        if (participantes.isEmpty()) {
            return "No hay nadie inscripto"
        } else {
            return participantes.max({c => programaTalentos.puntaje(c)})
        }
    }
    method ensayoGeneral() {
        participantes.forEach({p => p.ensayar()})
    }
    method ajuste() {
        jurados.forEach({j => j.ajuste()})
    }
}