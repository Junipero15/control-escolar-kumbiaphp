<?php
class Grupos extends ActiveRecord
{
    public function initialize()
    {
        $this->belongs_to('materia', 'model: Materias', 'fk: materia_id');
        $this->belongs_to('docente', 'model: Docentes', 'fk: docente_id');
        $this->belongs_to('periodo', 'model: Periodos', 'fk: periodo_id');
        $this->belongs_to('aula', 'model: Aulas', 'fk: aula_id');
        $this->has_many('inscripciones', 'model: Inscripciones', 'fk: grupo_id');
    }
}