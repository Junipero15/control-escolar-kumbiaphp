<?php
class CarrerasController extends AppController
{
    public function index()
    {
        $this->carreras = (new Carreras)->find();
    }

    public function ver($id)
    {
        $this->carrera = (new Carreras)->find($id);
    }

    public function crear()
    {
        $this->carrera = new Carreras();

        if (Input::hasPost('carrera')) {
            $this->carrera = new Carreras(Input::post('carrera'));
            if ($this->carrera->save()) {
                Flash::valid('Carrera guardada correctamente.');
                return Redirect::to("carreras/ver/{$this->carrera->id}");
            } else {
                Flash::error('Error al guardar la carrera.');
            }
        }
    }

    public function editar($id)
    {
        $this->carrera = (new Carreras)->find($id);

        if (Input::hasPost('carrera')) {
            if ($this->carrera->update(Input::post('carrera'))) {
                Flash::valid('Carrera actualizada correctamente.');
                return Redirect::to("carreras/ver/{$this->carrera->id}");
            } else {
                Flash::error('Error al actualizar.');
            }
        }
    }
}