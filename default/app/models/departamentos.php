<?php
class Departamentos extends  ActiveRecord
{
    public function initialize()
    {
        $this->has_many('docentes', 'model: Docentes', 'fk: departamentos_id');
    }
}

