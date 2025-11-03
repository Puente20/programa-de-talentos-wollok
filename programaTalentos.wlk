object programaDeTalentos{
  var participantes = []
  var jurados = []
  method jurados() = jurados
  method puntaje(participante){
    return jurados.map({j => j.valorar(participante)}).sum()
  }
  method ganador(){
    if(participantes.isEmpty()){
      throw self.error("No hay participantes en el programa")
    } else {
      return participantes.max({p => self.puntaje(p)})
    }
  }
  method inscribir(participante){
    participantes.add(participante)
  }
  method darseDeBaja(participante){
    participantes.filter({p => p != participante})
  }
  method cambiarJurado(nuevos){
    jurados.clear()
    jurados.addAll(nuevos)
  }
  method ensayoGeneral(){
    participantes.forEach({p =>p.ensayar()})
  }
  method cambiarEscenario(tamañoNuevo){
    escenario.cambiarTamaño(tamañoNuevo)
  }
  method juradosIniciales(){
    jurados = [mozart, beethoven, anuel]
  }
  method ajuste(){
    jurados.forEach({j => j.ajuste()})
  }
}

object escenario{
  var tamaño = 20
  method tamaño() = tamaño
  method cambiarTamaño(tamañoNuevo){
    tamaño = tamañoNuevo
  }
}

class JuradoCalidadMusical{
  var tope
  method tope() = tope
  method valorar(artista){
    return (2 * artista.calidadMusical()).min(tope)
    // Devuelve mínimo entre tope y puntaje
  }
  method ajuste(){
    tope -= 2
  }
}

const mozart = new JuradoCalidadMusical (tope = 10)
const beethoven = new JuradoCalidadMusical(tope=20)
const anuel = new JuradoCalidadMusical (tope=30)
class JuradoUsoEscenario{
  var property animo
  method valorar(artista){
    return artista.ocupacionEscenario()/10 + animo.bonus()
  }
  method ajuste(){
    if (animo.estaEntusiasmado()){
      animo.bajarEntusiasmo()
    } 
  }
  method buenasNoticias(){
    if (animo.estaEnojado()){
      animo = entusiasmado
      entusiasmado.cambiarEntusiasmo(5)
    } else if (animo.estaEntusiasmado()){
      animo = efusivo
    } else if (animo.estaEfusivo()){
      animo = enojado
    }
  }
}


object enojado{
  method bonus() = 1
  method estaEnojado() = true
  method estaEntusiasmado() = false
  method estaEfusivo() = false
}

object entusiasmado{
  var nivelEntusiasmo = 2
  method nivelEntusiasmo() = nivelEntusiasmo // getter
  method bonus() = nivelEntusiasmo
  method estaEnojado() = false
  method estaEntusiasmado() = true
  method estaEfusivo() = false
  method bajarEntusiasmo() {
    nivelEntusiasmo -= 1
    return nivelEntusiasmo
  }
  method cambiarEntusiasmo(valor){
    nivelEntusiasmo = valor
  }
}

object efusivo{
  const nivelEntusiasmo = 10
  method nivelEntusiasmo() = nivelEntusiasmo // getter
  method estaEnojado() = false
  method estaEntusiasmado() = false
  method estaEfusivo() = true
  method bonus() = 2 * nivelEntusiasmo
}


class ConBanda{
  var property costo 
  method calidadMusical(){
    return 5 + costo
  }
  method ocupacionEscenario(){
    return 10 * costo
  }
  method ensayar(){
    return 2 * costo
  }
}

const taylor = new ConBanda(costo = 1)

class Grupo{
  var integrantes = []
  var cantidadIntegrantes = integrantes.size()
  method calidadMusical(){
    return 2 * cantidadIntegrantes
  }
  method ocupacionEscenario(){
    return integrantes.map({nombre => nombre.length()}).sum()
  }
  method ensayar(){
    integrantes.filter({i => i.length() <= 5})
  }
}

const morat = new Grupo(integrantes = ["Juan", "Pablo", "Simon", "Martin"])

class Solitarios{
  const lugarQueOcupa
  // El lugar que ocupa no varía
  method ocupacionEscenario() = lugarQueOcupa
  method calidadMusical() = 10
  method ensayar() {} // No le afecta
}

const silvio = new Solitarios (lugarQueOcupa = 1)

class DJ{
  var property beatsPorMinuto
  var property luces
  var property energia
  method calidadMusical() = beatsPorMinuto/20 + luces
  method ocupacionEscenario() = 3 + luces
  method ensayar(){
    beatsPorMinuto += 5
    luces += 1
    energia += 10

  }
}

const marshmello = new DJ (beatsPorMinuto = 20, luces = 10, energia = 5)


