object escenario {
  var metrostotales = 20
  method tamaño() {
    return metrostotales
  }
  method cambiarTamaño(nuevoTamaño) {
    metrostotales = nuevoTamaño
  }
}
//creo los objetos de los participantes inciales
object taylor{
    var energia=3
    method energia(){
      return energia
    }
  var costo = 1
    method calidadMusical() = 5 + costo
    method ocupacionEscenario() = 10* costo
    method ensayar() {
      costo = costo*2
    }
}

object morat{
  var integrantes = ['juan','pablo','simon','martin']
  method calidadMusical()=integrantes.size()*2

  method ocupacionEscenario()= integrantes.map({nombre => nombre.length()}).sum()

  method ensayar(){
    integrantes=integrantes.filter({nombre => nombre.length()<=5})
  }
  var energia=0
  method energia(){
    return energia
  }
}
object silvio{
  method calidadMusical()=10
  method ocupacionEscenario()=1
  method ensayar(){
    //no le afecta
  }
  var energia=0
  method energia(){
    return energia
  }
}
object djtotote {
    var energia=3
    method energia(){
      return energia
    }
    method calidadMusical() = 7 + energia
    method ocupacionEscenario() = 3
    method ensayar() {
        energia = energia + 1
    }
}
// Clases para participantes
class ConBanda {
    var costo
    var energia = 0
    method energia(){
      return energia
    }
    method iniciar(costoInicial) {
        costo = costoInicial
    }
    method calidadMusical() = 5 + costo
    method ocupacionEscenario() = 10 * costo
    method ensayar() {
        costo = costo * 2
    }
}

class Grupo {
    var integrantes
    var energia = 0
    method energia(){
      return energia
    }
    method iniciar(integrantesIniciales) {
        integrantes = integrantesIniciales
    }
    method calidadMusical() = integrantes.size() * 2
    method ocupacionEscenario() = integrantes.map({nombre => nombre.length()}).sum()
    method ensayar() {
        integrantes = integrantes.filter({nombre => nombre.length() <= 5})
    }
}

class Solitario {
    var nombre = ""
    var espacio = 0
    var energia = 0
    method energia(){
      return energia
    }
    method iniciar(nombreiniciar, espacioiniciar) {
        nombre = nombreiniciar
        espacio = espacioiniciar
    }
    method calidadMusical() = 10
    method ocupacionEscenario() = 1
    method ensayar() {
        // No le afecta
    }
    
}

// Jurados
object mozart {
    var tope = 10
    method puntuar(participante) {
        const puntos = participante.calidadMusical() * 2
        if (puntos > tope) {
            return tope
        } else {
            return puntos
        }
    }
    method ajuste() {
        tope = tope - 2
    }
}

object anuel {
  var animo = "entusiasmado"
  var entusiasmo = 3
  method puntuar(participante) {
    const base = participante.ocupacionEscenario() * 0.1
    var bonus = 0
    if (animo == "enojado") {
      bonus = 1
    }
    if (animo == "entusiasmado") {
      bonus = entusiasmo
    }
    if (animo == "efusivo") {
      bonus = 10
    }
    return base + bonus
    }
  method ajuste() {
    if (animo == "entusiasmado") {
      entusiasmo = entusiasmo - 1
      }
  }
  method buenasNoticias() {
    if (animo == "enojado") {
      animo = "entusiasmado"
        entusiasmo = 5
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

object juradoQueEsDJ {
  method puntuar(participante) {
    return participante.energia() * 2
  }
  method ajuste() {
        // No le afecta
    }
}

object juradoNuevo1 {
  method puntuar(participante) { return participante.calidadMusical() * 2 }
  method ajuste() { }
}
object juradoNuevo2 {
  method puntuar(participante) { return participante.energia() + 5 }
  method ajuste() { }
}
object juradoNuevo3 {
  method puntuar(participante) { return participante.ocupacionEscenario() }
  method ajuste() { }
}

// Programa de talentos
object programaTalentos {
    var participantes = []
    var jurados = []
    var escenarioActual = escenario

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
        return jurados.map({j => j.puntuar(participante)}).sum()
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
    method ajusteJurado() {
        jurados.forEach({j => j.ajuste()})
    }
    method buenasNoticias(jurado) {
        jurados.forEach({j => j.buenasNoticias()})
    }
}

// //