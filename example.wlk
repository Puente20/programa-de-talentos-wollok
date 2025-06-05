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
    var m2 = 10 * costoBanda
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
  }
}

// otras clsaes