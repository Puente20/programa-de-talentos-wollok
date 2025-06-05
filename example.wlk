/* participantes: 

clases a crear: (creo que deberian ser clases , porque podría ir mas de 1 artista por tipo)
- con banda: Es un artista que viene acompañado de su banda, que puede ser costosa.
  La  calidad es 5 más el costo de su banda. Ocupa tantos m2 como 10 veces el costo de su banda. Por ejemplo, está Taylor Swift, cuya banda inicialmente cuesta 1.

- Grupos: Son grupos formados por varios músicos, de los que sólo se conoce su nombre.
  Su calidad musical es el doble de la cantidad de integrantes. El lugar que ocupa son los m2 equivalentes a la sumatoria del largo de los nombres de los integrantes. Por ejemplo, está Morat, formado por Juan, Pablo, Simón y Martín.

- Solitarios: Son artistas que hacen solos su show.
  Su calidad es siempre 10 y el lugar que ocupan si bien puede ser diferente entre un artista y otro, nunca cambia. Por ejemplo, está Silvio Rodriguez, que ocupa 1m2 de escenario.

- Otros: Inventa tu estilo de músico favorito. Va a participar del programa, 
  debe hacerlo a su manera.
*/

// clase con banda
class ConBanda {
  var nombre 
  var costoBanda
  var calidad
  var metrosocupados 

  new(nombre, costoBanda) {
    var nombre = nombre
    var costoBanda = costoBanda
    var calidad = 5 + costoBanda
    var metrosocupados = 10 * costoBanda
    var participantes.add(ConBanda.new(nombre, costoBanda))
  }
}

// clase grupos
class Grupos {
  var nombre
  var integrantes = []
  var calidad
  var metrosocupados

  new(nombre, integrantes) {
    var nombre = nombre
    var integrantes = integrantes
    var calidad = 2 * integrantes.size()
    var metrosocupados = integrantes.map((x) => x.size()).sum()
    var participantes.add(Grupos.new(nombre, costoBanda))
  }
}

// clase solitarios
class solitarios{
  var nombre
  const calidad
  var metrosocupados
  
  new(nombre,metrosocupados){
    var nombre = nombre
    const calidad = 5
    var metrosocupados = metrosocupados
    var participantes.add(solitarios.new(nombre, costoBanda))
  }
}

// otra clsae
Class ...
//

//agrego a taylor Swift

ConBanda.new("Taylor Swift", 1)

//agrego a Morat
Grupos.new("Morat", ["Juan", "Pablo", "Simón", "Martín"])

//agrego a Silvio Rodriguez
solitarios.new("Silvio Rodriguez", 1)

/* 
El objetivo central es obtener el ganador del certámen, que es el participante que más puntaje reciba del jurado. 
Los artistas actúan un el escenario del programa, que tiene en principio una superficie de 20 m2.
Cualquier artista tienen que poder inscribirse como participante del programa y darse de baja en cualquier momento. La composición del jurado también puede cambiar, pero cuando lo hace se van todos los que estaban y entran todos integrantes nuevos.
*/

//defino al ganador

object ganador {
  var ganador
  var jurado = []
  var participantes = []
  var puntaje
  
  method decidir ganador(){
    participantes.map((x) => { jurado.map((y) => falta aca seguir )) }
    
    
  }
  

  
}

//defino al jurado
object jurado {
  var jurados = []
  method agregarjurado(j1,j2,j3,j4,j5){
    jurados.clear()
    jurados.add(j1)
    jurados.add(j2)
    jurados.add(j3)
    jurados.add(j4)
    jurados.add(j5)
  }
}
//alta y baja de los participantes
object participantes {
  var participantes = []
  
  method alta(participante) {
    participantes.add(participante)
  }
  
  method baja(participante) {
    participantes.remove(participante)
  }
  
  method listado() {
    return participantes
  }
}

//"Por ejemplo, hay un tal "Mozart" que tiene 10 como tope."
object j1 {
  method puntuar(participante) {
    // lógica para puntuar al participante
    participante.map(x => {
      var puntaje = (2 * x.calidad).min(10)
      return puntaje
    })
    
  }
}
object j2 {
  method puntuar(participante) {
    // lógica para puntuar al participante
    
  }
}