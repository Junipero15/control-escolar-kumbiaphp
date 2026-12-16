<?php
class Aulas extends  ActiveRecord
{
    public function initialize()
    {
        $this->has_many('grupos', 'model: Grupos', 'fk: aula_id');
    }
}

