% calc.pl - Calculadora de consola simple con manejo de errores (SWI-Prolog)
% Uso:
% ?- start_calculator.
% Escribe expresiones como: 2+3*4, (5-2)/3, 2^3, etc. Escribe 'salir' para terminar.

:- module(calc, [start_calculator/0]).

start_calculator :-
    writeln('Calculadora Prolog (escribe "salir" para terminar).'),
    loop.

loop :-
    write('> '), flush_output(current_output),
    catch(read_line_to_codes(user_input, Codes), _, fail),
    string_codes(S0, Codes),
    normalize_space(atom(S), S0),         % quita espacios extras
    ( S = 'salir' ->
        writeln('Adiós.'), !
    ;
      ( S = '' ->
          writeln('No ingresaste nada. Intenta otra vez.'), loop
      ;
        % Intentar convertir a término Prolog (ej: 2+3*4 -> Term)
        ( catch(atom_to_term(S, Term, _), _, fail) ->
            % Verificar que Term sea una expresión aritmética evaluable.
            % Evaluamos con 'is' y atrapamos errores (división por cero, etc.)
            catch(Value is Term,
                  Error,
                  (print_message(error, Error), fail)),
            % Si llegamos aquí Value es un número.
            format('Resultado: ~w~n', [Value]),
            loop
        ;
            writeln('Entrada inválida. Escribe una expresión aritmética válida (ej: 2+3*(4-1)).'),
            loop
        )
      )
    ).
