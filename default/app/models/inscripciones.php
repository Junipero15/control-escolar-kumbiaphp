<?php
class Inscripciones extends  ActiveRecord
{
    public function initialize()
    {
        $this->has_many('calificaciones', 'model: Calificaciones', 'fk: inscripcion_id');
        $this->belongs_to('alumno', 'model: Alumnos', 'fk: alumno_id');
        $this->belongs_to('grupo', 'model: Grupos', 'fk: grupo_id');


    }
    public function before_save()
    {
        if (empty($this->fecha_baja)) {
            $this->fecha_baja = null;
        }
    }
}

