<?php
class AlumnosController extends AppController
{
    public function index()
    {
        $this->alumnos = (new Alumnos)->find();
    }

    public function ver($id)
    {
        $this->alumno = (new Alumnos)->find($id);
    }

    public function crear()
    {
        $this->alumno = new Alumnos();

        if (Input::hasPost('alumno')) {
            $this->alumno = new Alumnos();
            if ($this->alumno->saveWithFoto(Input::post('alumno'))) {
                Flash::valid('Alumno guardado correctamente');
                return Redirect::to("alumnos/ver/{$this->alumno->id}");
            } else {
                Flash::error('Error al guardar alumno');
            }
        }
    }

    public function editar($id)
    {
        $this->alumno = (new Alumnos)->find($id);

        if (Input::hasPost('alumno')) {
            if ($this->alumno->saveWithFoto(Input::post('alumno'))) {
                Flash::valid('Alumno actualizado correctamente');
                return Redirect::to("alumnos/ver/{$this->alumno->id}");
            } else {
                Flash::error('Error al actualizar');
            }
        }
    }
}