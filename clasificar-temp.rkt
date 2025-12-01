#lang racket

;; Clasificador de temperatura simple (consola)
;; <= 15  -> minima
;; 16-25  -> ambiente
;; >= 26  -> alta

(define MINIMA-LIMITE 15)
(define AMBIENTE-LIMITE 25)

(define (clasificar-temp t)
  (cond
    ((not (number? t)) (error 'clasificar-temp "Temperatura no es un numero"))
    ((<= t MINIMA-LIMITE) 'minima)
    ((<= t AMBIENTE-LIMITE) 'ambiente)
    (else 'alta)))

(define (leer-texto prompt)
  (display prompt)
  (flush-output)
  (read-line))

(define (main-loop)
  (display "Clasificador de temperatura (escribe 'salir' para terminar)\n")
  (let loop ()
    (let ((s (leer-texto "Ingrese temperatura: ")))
      (cond
       ((equal? s #f)
        (display "Adios.\n"))
       ((string-ci=? (string-trim s) "salir")
        (display "Adios.\n"))
       (else
        (with-handlers ((exn:fail?
                         (lambda (e)
                           (display (exn-message e))
                           (display "\n")
                           (loop))))
          (let ((trim (string-trim s))
                (n    (string->number (string-trim s))))
            (unless (number? n)
              (error 'input (format "Valor no numerico: ~a" trim)))
            (display (format "Temperatura ~a -> clasificacion: ~a\n" n (clasificar-temp n)))
            (loop))))))))

;; Ejecutar solo si el archivo se carga directamente
(when (equal? (current-load-relative-directory) #f)
  (main-loop))
