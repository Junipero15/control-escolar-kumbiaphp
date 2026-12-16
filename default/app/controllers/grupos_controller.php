<?php
class GruposController extends AppController
{
    public function index()
    {
        $this->grupos = (new Grupos)->find();
    }

    public function ver($id)
    {
        $this->grupo = (new Grupos)->find($id);
    }

    public function crear()
    {
        $this->grupo = new Grupos();

        if (Input::hasPost('grupo')) {
            $this->grupo = new Grupos(Input::post('grupo'));
            if ($this->grupo->save()) {
                Flash::valid('Grupo registrado correctamente.');
                return Redirect::to("grupos/ver/{$this->grupo->id}");
            } else {
                Flash::error('No se pudo guardar el grupo.');
            }
        }
    }

    public function editar($id)
    {
        $this->grupo = (new Grupos)->find($id);

        if (Input::hasPost('grupo')) {
            if ($this->grupo->update(Input::post('grupo'))) {
                Flash::valid('Grupo actualizado correctamente.');
                return Redirect::to("grupos/ver/{$this->grupo->id}");
            } else {
                Flash::error('No se pudieron actualizar los datos.');
            }
        }
    }
}