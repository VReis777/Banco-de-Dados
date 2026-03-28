create table professor(
	id serial primary key,
	nome varchar(100) not null,
	titulacao varchar(50) not null
);

create table disciplina (
	id serial primary key,
	nome varchar(100) not null,
	carga_horaria int not null,
    professor_id int not null 
    references professor(id) on delete set null
);

create table aluno (
	id serial primary key,
	nome varchar(100) not null,
	email varchar(150) not null unique 
);

create table matricula(
 aluno_id int not null references aluno(id)
 	on delete cascade,
 disciplina_id int not null references disciplina(id)
 	on delete cascade,
 nota decimal(4,2),
 data_matricula date not null default current_date,
 primary key(aluno_id, disciplina_id)
 );