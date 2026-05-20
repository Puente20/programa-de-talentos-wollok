# Programacion orientada a objetos

## Programa de talentos

### El ganador:

El objetivo central es obtener el ganador del certámen, que es el participante que más puntaje reciba del jurado. 
Los artistas actúan un el escenario del programa, que tiene en principio una superficie de 20 m2.
Cualquier artista tienen que poder inscribirse como participante del programa y darse de baja en cualquier momento. La composición del jurado también puede cambiar, pero cuando lo hace se van todos los que estaban y entran todos integrantes nuevos. 

### Los integrantes del jurado tiene diferentes criterios de valoración:

Hay algunos que se fijan en la calidad musical. Dan tantos puntos como el doble de la calidad musical del artista, pero nunca más de un tope propio de cada miembro del jurado. Por ejemplo, hay un tal "Mozart" que tiene 10 como tope.
Hay otros que se fijan en el uso del escenario. Los puntos con los que valora son la decima parte del porcentaje de ocupación que hace el artista del escenario del programa, más un bonus según como esté de ánimo. Si está enojado, el bonus es sólo 1. Pero si está entusiasmado, entre 1 y 5 según el nivel de entusiasmo.

### Los participantes son numerosos y diferentes, pero se puede identificar a:

- Con banda. Es un artista que viene acompañado de su banda, que puede ser costosa. La calidad es 5 más el costo de su banda. Ocupa tantos m2 como 10 veces el costo de su banda. Por ejemplo, está Taylor Swift, cuya banda inicialmente cuesta 1.

- Grupos. Son grupos formados por varios músicos, de los que sólo se conoce su nombre. Su calidad musical es el doble de la cantidad de integrantes. El lugar que ocupa son los m2 equivalentes a la sumatoria del largo de los nombres de los integrantes. Por ejemplo, está Morat, formado por Juan, Pablo, Simón y Martín. 

- Solitarios: Son artistas que hacen solos su show. Su calidad es siempre 10 y el lugar que ocupan si bien puede ser diferente entre un artista y otro, nunca cambia. Por ejemplo, está Silvio Rodriguez, que ocupa 1m2 de escenario.

- Otros: Inventa tu estilo de músico favorito, que también pueda participar del programa, pero que lo haga a su manera. 

### Entrenamiento

En el programa hay un momento en el que se hace un ensayo general, en el que a todos los participantes inscriptos le sucede algo.

- Cuando un músico con banda ensaya, el costo de su banda se duplica.

- Cuando un grupo ensaya, se van del grupo los que tengan nombre de más de 5 caracteres.

- A los músicos solitarios ensayar no les afecta.

- Inventale una forma de ensayar a los otros artistas, que haga que cambie la valoración de algún posible integrante del jurado.

### Eventos especiales

Contemplar los siguientes eventos especiales que pueden suceder en el transcurso del programa:

El programa decide reemplazar su escenario por otro con tamaño diferente.

El jurado recibe un ajuste. Eso hace que sus integrantes se vean afectados:

- Los que se fijan en la valoración, disminuyen su maximo de valoración en 2 unidades.

- Los que se fijan en el escenario, baja en un 1 su nivel de entusiasmo, cuando está entusiasmado, y si estuviera enojado no le pasa nada.

Le llegan buenas noticias a uno de los jurados que se fijan en el escenario, que altera su estado de animo:

- Si está enojado pasa a estar entusiasmado, con nivel 5. 

- Si ya estuviera entusiasmado pasa a un nuevo estado "Efusivo"

- Y si se da el caso de recibir noticias estando ya efusivo, vuelve a estar enojado. Importante: Definir un comportamiento apropiado para contemplar qué hace alguien estado efusivo en el resto del programa. 

### Pruebas

Hacer tests del puntaje de algún integrante del jurado y del ganador del programa de talentos, en diferentes situaciones:

- Inicialmente
- Luego de un ensayo general
- Luego de los eventos especiales

### Integrantes

1. Tomás Puente de la Fuente
2. Martín Aristia
3. Andrés Fonseca
4. Tomás Vera
