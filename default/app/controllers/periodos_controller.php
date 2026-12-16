<?php
class PeriodosController extends AppController
{
    public function index()
    {
        $this->periodos = (new Periodos)->find();
    }

    public function ver($id)
    {
        $this->periodo = (new Periodos)->find($id);
    }

    public function crear()
    {
        $this->periodo = new Periodos();

        if (Input::hasPost('periodo')) {
            $this->periodo = new Periodos(Input::post('periodo'));
            if ($this->periodo->save()) {
                Flash::valid('Periodo guardado correctamente.');
                return Redirect::to("periodos/ver/{$this->periodo->id}");
            } else {
                Flash::error('Error al guardar el periodo.');
            }
        }
    }

    public function editar($id)
    {
        $this->periodo = (new Periodos)->find($id);

        if (Input::hasPost('periodo')) {
            if ($this->periodo->update(Input::post('periodo'))) {
                Flash::valid('Periodo actualizado correctamente.');
                return Redirect::to("periodos/ver/{$this->periodo->id}");
            } else {
                Flash::error('Error al actualizar.');
            }
        }
    }
}