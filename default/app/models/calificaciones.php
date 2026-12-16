<?php
class Calificaciones extends ActiveRecord
{
    public function initialize()
    {
        $this->belongs_to('inscripcion', 'model: Inscripciones', 'fk: inscripcion_id');
    }

    public function before_save()
    {
        if ($this->calificacion < 0 || $this->calificacion > 100) {
            Flash::error('La calificación debe estar en un rango de 0 a 100.');
            return 'cancel';
        }
    }
}