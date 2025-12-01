% avengers_kb.pl - Base de conocimiento (principalmente personajes principales)
% hecho: personaje(Nombre, Pelicula, Rol, Alias, Actor).

% Avengers (2012)
personaje(tony_stark, 'Avengers (2012)', heroe, 'Iron Man', 'Robert Downey Jr.').
personaje(steve_rogers, 'Avengers (2012)', heroe, 'Captain America', 'Chris Evans').
personaje(thor, 'Avengers (2012)', heroe, 'Thor', 'Chris Hemsworth').
personaje(bruce_banner, 'Avengers (2012)', heroe, 'Hulk', 'Mark Ruffalo').
personaje(natasha_romanoff, 'Avengers (2012)', heroe, 'Black Widow', 'Scarlett Johansson').
personaje(clint_barton, 'Avengers (2012)', heroe, 'Hawkeye', 'Jeremy Renner').
personaje(nick_fury, 'Avengers (2012)', lider, 'Nick Fury', 'Samuel L. Jackson').
personaje(loki, 'Avengers (2012)', villano, 'Loki', 'Tom Hiddleston').
personaje(phil_coulson, 'Avengers (2012)', agente, 'Phil Coulson', 'Clark Gregg').
personaje(maria_hill, 'Avengers (2012)', agente, 'Maria Hill', 'Cobie Smulders').
personaje(erik_selvig, 'Avengers (2012)', cientifico, 'Erik Selvig', 'Stellan Skarsgård').
personaje(chitauri, 'Avengers (2012)', alien, 'Chitauri', 'Chitauri (raza)').

% Avengers: Age of Ultron (2015)
personaje(tony_stark, 'Age of Ultron (2015)', heroe, 'Iron Man', 'Robert Downey Jr.').
personaje(steve_rogers, 'Age of Ultron (2015)', heroe, 'Captain America', 'Chris Evans').
personaje(thor, 'Age of Ultron (2015)', heroe, 'Thor', 'Chris Hemsworth').
personaje(bruce_banner, 'Age of Ultron (2015)', heroe, 'Hulk', 'Mark Ruffalo').
personaje(natasha_romanoff, 'Age of Ultron (2015)', heroe, 'Black Widow', 'Scarlett Johansson').
personaje(clint_barton, 'Age of Ultron (2015)', heroe, 'Hawkeye', 'Jeremy Renner').
personaje(james_rhodes, 'Age of Ultron (2015)', heroe, 'War Machine', 'Don Cheadle').
personaje(nick_fury, 'Age of Ultron (2015)', lider, 'Nick Fury', 'Samuel L. Jackson').
personaje(ultron, 'Age of Ultron (2015)', villano, 'Ultron', 'James Spader (voz)').
personaje(vision, 'Age of Ultron (2015)', heroe, 'Vision', 'Paul Bettany').
personaje(wanda_maximoff, 'Age of Ultron (2015)', mutante, 'Scarlet Witch', 'Elizabeth Olsen').
personaje(pietro_maximoff, 'Age of Ultron (2015)', mutante, 'Quicksilver', 'Aaron Taylor-Johnson').
personaje(baron_strucker, 'Age of Ultron (2015)', villano, 'Baron Strucker', 'Thomas Kretschmann').
personaje(helen_cho, 'Age of Ultron (2015)', cientifica, 'Helen Cho', 'Claudia Kim').
personaje(ubis_synthetics, 'Age of Ultron (2015)', organizacion, 'Proyecto sintetico', 'variado').

% Ejemplos de reglas útiles
% personajes_por_pelicula(Pelicula, Nombre).
personajes_por_pelicula(P, N) :- personaje(N, P, _, _, _).

% buscar por alias
personaje_por_alias(Alias, Nombre, Pelicula) :-
    personaje(Nombre, Pelicula, _, Alias, _).
