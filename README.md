# Parcial Final – Programación Declarativa

## Estudiante

* **Nombre:** Kelvin Rivas
* **Carnet:** 00083522
* **Asignatura:** Programación Declarativa

---

## Contenido del proyecto

Este proyecto contiene tres ejercicios desarrollados en **Prolog** y **Racket**, ejecutados por consola:

### 1. Calculadora en Prolog (`calc.pl`)

Una calculadora que funciona por consola. El programa:

* Solicita al usuario una expresión aritmética.
* Evalúa la expresión.
* Muestra el resultado.
* Maneja errores como:

  * Expresiones inválidas.
  * División entre cero.
* Permite salir escribiendo la palabra `salir`.

**Ejecución:**

```prolog
?- [calc].
?- start_calculator.
```

---

### 2. Clasificador de temperatura en Racket (`clasificar-temp.rkt`)

Programa que clasifica una temperatura ingresada por el usuario en tres tipos:

* **Mínima:** ≤ 15
* **Ambiente:** 16 – 25
* **Alta:** ≥ 26

El programa se ejecuta por consola, valida la entrada y muestra la clasificación.

**Ejecución:**

```bash
racket clasificar-temp.rkt
```

---

### 3. Base de conocimientos en Prolog (Avengers) (`avengers_kb.pl`)

Base de conocimientos que contiene información de los personajes principales de:

* *The Avengers (2012)*
* *Avengers: Age of Ultron (2015)*

Cada personaje incluye:

* Nombre
* Película
* Rol
* Alias
* Actor

**Ejecución y consultas:**

```prolog
?- [avengers_kb].

?- personaje(Nombre, 'Avengers (2012)', _, _, _).
?- personaje(Nombre, Pelicula, villano, Alias, Actor).
```

---

## Observaciones

Todos los programas han sido probados en consola. Cada uno incluye validaciones de errores y ejemplos de uso.

---

**Fecha de entrega:** 01 / 12 / 2025
