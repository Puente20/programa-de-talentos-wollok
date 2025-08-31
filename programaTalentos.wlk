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
  method ajuste(){}
}
class JuradoCalidadMusical inherits Jurado{
  var property tope
  override method valorar(artista) {
    return (2 * artista.calidadMusical()).min(tope)
  }
  override method ajuste(){
    tope-=2
  }
}
class JuradoUsoEscenario inherits Jurado{
  var property animo
  override method valorar(artista) {
    var porcentajeOcupacion = artista.ocupacionEscenario() / escenario.tamaño() * 100
    return (porcentajeOcupacion / 10) + animo.bonus()
  }
  override method ajuste(){
    if (animo.estaEntusiasmado()){
      animo.bajarEntusiasmo()
    }
  }
  method buenasNoticias(){
    if(animo.estaEnojado()){
      animo=entusiasmado
      entusiasmado.cambiarEntusiasmo(5)
    }
    else if (animo.estaEntusiasmado()){
      animo=efusivo
    }
    else if(animo.estaEfusivo()){
      animo=enojado
    }
  }
}
object enojado{
  method estaEnojado()=true
  method estaEntusiasmado()=false
  method estaEfusivo()=false
  method bonus()=1
}
object entusiasmado{
  var property nivelEntusiasmo=3
  method cambiarEntusiasmo(nuevoNivel){
    nivelEntusiasmo=nuevoNivel
  }
  method estaEntusiasmado()=true
  method estaEfusivo()=false
  method estaEnojado()=false
  method bajarEntusiasmo(){
    nivelEntusiasmo-=1
    return nivelEntusiasmo
  }
  method bonus()=nivelEntusiasmo
}
object efusivo{
  const nivelEntusiasmo=10
  method estaEfusivo()=true
  method estaEntusiasmado()=false
  method estaEnojado()=false
  method bonus()=2*nivelEntusiasmo
}
object mozart inherits JuradoCalidadMusical(tope=10){
}
object beethoven inherits JuradoCalidadMusical(tope=20){
}
object jackson inherits JuradoUsoEscenario(animo=entusiasmado){
}
const badBunny = new JuradoUsoEscenario(animo=enojado)
const deiV = new JuradoUsoEscenario(animo=efusivo)
const anuel = new JuradoCalidadMusical (tope=30)
class Participantes{
    method calidadMusical() { }
    method ocupacionEscenario() { }
    method ensayar() { }
}
class ConBanda inherits Participantes{
    var costo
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
    override method calidadMusical() = integrantes.size() * 2
    override method ocupacionEscenario() = integrantes.map({nombre => nombre.length()}).sum()
    override method ensayar() {
        integrantes = integrantes.filter({nombre => nombre.length() <= 5})
    }
}
object morat inherits Grupo(integrantes = ["Juan", "Pablo", "Simón", "Martín"]) {
}

class Solitario inherits Participantes{
    var ocupacionEscenario
    override method calidadMusical() = 10
    override method ocupacionEscenario() = ocupacionEscenario
    override method ensayar() {
        // No le afecta
    }
}
object silvio inherits Solitario(ocupacionEscenario=1){
}
class DJ inherits Participantes {
    var property beatsPorMinuto
    var property luces
    var property energia
    override method calidadMusical() = beatsPorMinuto / 20 + luces
    override method ocupacionEscenario() = 3 + luces
    override method ensayar() {
        beatsPorMinuto = beatsPorMinuto + 5
        luces = luces + 1
        energia = energia + 3
    }
}
object marshmello inherits DJ(beatsPorMinuto=120, luces=5,energia=2) {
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
            return participantes.max({c => self.puntaje(c)})
        }
    }
    method ensayoGeneral() {
        participantes.forEach({p => p.ensayar()})
    }
    method ajuste() {
        jurados.forEach({j => j.ajuste()})
    }
}