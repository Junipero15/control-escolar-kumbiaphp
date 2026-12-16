<?php
class AulasController extends AppController
{
    public function index()
    {
        $this->aulas = (new Aulas)->find();
    }

    public function ver($id)
    {
        $this->aula = (new Aulas)->find($id);
    }

    public function crear()
    {
        $this->aula = new Aulas();

        if (Input::hasPost('aula')) {
            $this->aula = new Aulas(Input::post('aula'));
            if ($this->aula->save()) {
                Flash::valid('Aula guardada correctamente.');
                return Redirect::to("aulas/ver/{$this->aula->id}");
            } else {
                Flash::error('Error al guardar el aula.');
            }
        }
    }

    public function editar($id)
    {
        $this->aula = (new Aulas)->find($id);

        if (Input::hasPost('aula')) {
            if ($this->aula->update(Input::post('aula'))) {
                Flash::valid('Aula actualizada correctamente.');
                return Redirect::to("aulas/ver/{$this->aula->id}");
            } else {
                Flash::error('Error al actualizar.');
            }
        }
    }
}