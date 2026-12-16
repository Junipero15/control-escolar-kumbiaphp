<?php
class CalificacionesController extends AppController
{
    public function index()
    {
        $this->calificaciones = (new Calificaciones)->find();
    }

    public function ver($id)
    {
        $this->calificacion = (new Calificaciones)->find($id);
    }

    public function crear()
    {
        $this->calificacion = new Calificaciones();

        if (Input::hasPost('calificacion')) {
            $this->calificacion = new Calificaciones(Input::post('calificacion'));
            if ($this->calificacion->save()) {
                Flash::valid('Calificación registrada correctamente.');
                return Redirect::to("calificaciones/ver/{$this->calificacion->id}");
            } else {
                Flash::error('No se pudo guardar la calificación.');
            }
        }
    }

    public function editar($id)
    {
        $this->calificacion = (new Calificaciones)->find($id);

        if (Input::hasPost('calificacion')) {
            if ($this->calificacion->update(Input::post('calificacion'))) {
                Flash::valid('Calificación actualizada correctamente.');
                return Redirect::to("calificaciones/ver/{$this->calificacion->id}");
            } else {
                Flash::error('No se pudieron actualizar los datos.');
            }
        }
    }
}

