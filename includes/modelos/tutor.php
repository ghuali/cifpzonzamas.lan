<?php

class Tutor extends Base
{
    function __construct()
    {
        $this->tabla = 'tutores';
    }

    function get_horario($id)
    {
        
        $sql = "
        SELECT 
            t.nombre,
            t.email,
            t.antiguedad,
        FROM 
            tutores t
        WHERE t.id = '{$id}'
        ";
        
        $query = new Query($sql);

        $resultado = [];
        while ($registro = $query->recuperar()) {
            $resultado[] = $registro;
        }

        return $resultado;
    }
}