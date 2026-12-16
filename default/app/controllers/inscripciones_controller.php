<?php
class InscripcionesController extends AppController
{
    public function index()
    {
        $this->inscripciones = (new Inscripciones)->find();
    }

    public function ver($id)
    {
        $this->inscripcion = (new Inscripciones)->find($id);
    }

    public function crear()
    {
        $this->inscripcion = new Inscripciones();

        if (Input::hasPost('docente')) {
            $this->inscripcion = new Inscripciones();
            if ($this->inscripcion->saveWithFoto(Input::post('inscripcion'))) {
                Flash::valid('inscripcion guardada');
                return Redirect::to("inscripciones/ver/{$this->inscripcion->id}");
            } else {
                Flash::error('Error al guardar inscripcion');
            }
        }
    }

    public function editar($id)
    {
        $this->inscripcion = (new Inscripciones)->find($id);

        if (Input::hasPost('docente')) {
            if ($this->inscripcion->saveWithFoto(Input::post('inscripcion'))) {
                Flash::valid('inscripcion se actualizó correctamente');
                return Redirect::to("docentes/ver/{$this->inscripcion->id}");
            } else {
                Flash::error('Error al actualizar');
            }
        }
    }
}