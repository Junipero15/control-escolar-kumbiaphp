<?php
class Docentes extends ActiveRecord
{
    public function initialize()
    {
        $this->belongs_to('departamento', 'model: Departamentos', 'fk: departamento_id');
        $this->has_many('grupos', 'model: Grupos', 'fk: docente_id');
    }

    public function saveWithFoto($data)
    {
        if (!$this->save($data)) {
            return false;
        }

        if (isset($_FILES['foto']) && $_FILES['foto']['error'] === UPLOAD_ERR_OK) {
            $nombreFoto = $this->uploadFoto('foto');
            if ($nombreFoto === false) {
                return false;
            }
            $this->foto = $nombreFoto;
            return $this->update();
        }

        return true;
    }

    public function uploadFoto($field)
    {
        $archivo = Upload::factory($field, 'image');
        $archivo->setExtensions(['jpg', 'jpeg', 'png']);

        if ($archivo->isUploaded()) {
            return $archivo->saveRandom();
        }

        return false;
    }
}