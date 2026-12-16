<?php
class Periodos extends  ActiveRecord
{
    public function initialize()
    {
        $this->has_many('grupos', 'model: Grupos', 'fk: periodo_id');
    }
}

