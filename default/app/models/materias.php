<?php
class Materias extends  ActiveRecord
{
    public function initialize()
    {
        $this->has_many('grupos', 'model: Grupos', 'fk: materia_id');
        $this->belongs_to('carrera', 'model: Carreras', 'fk: carrera_id');
    }
}

