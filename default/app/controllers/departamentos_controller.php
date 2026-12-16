<?php
class DepartamentosController extends AppController
{
    public function index()
    {
        $this->departamentos = (new Departamentos)->find();
    }

    public function ver($id)
    {
        $this->departamento = (new Departamentos)->find($id);
    }

    public function crear()
    {
        $this->departamento = new Departamentos();

        if (Input::hasPost('departamento')) {
            $this->departamento = new Departamentos(Input::post('departamento'));
            if ($this->departamento->save()) {
                Flash::valid('Departamento guardado correctamente.');
                return Redirect::to("departamentos/ver/{$this->departamento->id}");
            } else {
                Flash::error('Error al guardar el departamento.');
            }
        }
    }

    public function editar($id)
    {
        $this->departamento = (new Departamentos)->find($id);

        if (Input::hasPost('departamento')) {
            if ($this->departamento->update(Input::post('departamento'))) {
                Flash::valid('Departamento actualizado correctamente.');
                return Redirect::to("departamentos/ver/{$this->departamento->id}");
            } else {
                Flash::error('Error al actualizar.');
            }
        }
    }
}