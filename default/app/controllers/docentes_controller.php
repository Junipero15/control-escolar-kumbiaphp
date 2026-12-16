<?php
class DocentesController extends AppController
{
    public function index()
    {
        $this->docentes = (new Docentes)->find();
    }

    public function ver($id)
    {
        $this->docente = (new Docentes)->find($id);
    }

    public function crear()
    {
        $this->docente = new Docentes();

        if (Input::hasPost('docente')) {
            $this->docente = new Docentes();
            if ($this->docente->saveWithFoto(Input::post('docente'))) {
                Flash::valid('Docente guardado');
                return Redirect::to("docentes/ver/{$this->docente->id}");
            } else {
                Flash::error('Error al guardar docente');
            }
        }
    }

    public function editar($id)
    {
        $this->docente = (new Docentes)->find($id);

        if (Input::hasPost('docente')) {
            if ($this->docente->saveWithFoto(Input::post('docente'))) {
                Flash::valid('Docente se actualizó correctamente');
                return Redirect::to("docentes/ver/{$this->docente->id}");
            } else {
                Flash::error('Error al actualizar');
            }
        }
    }
}