<?php
class MateriasController extends AppController
{
    public function index()
    {
        $this->materias = (new Materias)->find();
    }

    public function ver($id)
    {
        $this->materia = (new Materias)->find($id);
    }

    public function crear()
    {
        $this->materia = new Materias();

        if (Input::hasPost('materia')) {
            $this->materia = new Materias(Input::post('materia'));
            if ($this->materia->save()) {
                Flash::valid('Materia guardada correctamente.');
                return Redirect::to("materias/ver/{$this->materia->id}");
            } else {
                Flash::error('Error al guardar la materia.');
            }
        }
    }

    public function editar($id)
    {
        $this->materia = (new Materias)->find($id);

        if (Input::hasPost('materia')) {
            if ($this->materia->update(Input::post('materia'))) {
                Flash::valid('Materia actualizada correctamente.');
                return Redirect::to("materias/ver/{$this->materia->id}");
            } else {
                Flash::error('Error al actualizar.');
            }
        }
    }
}