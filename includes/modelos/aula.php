<?php

class Tutor extends Base
{
    function __construct()
    {
        $this->tabla = 'aulas';
    }
    function obtenerAulacompleto()
    {
        $sql = "
        SELECT
            a.id,
            a.nombre,
            a.numero,
            a.letra,
            a.planta
        FROM aulas a
        ";

        $query = new Query($sql);

        $resultado = [];
        while ($registro = $query->recuperar()) {
            $resultado[] = $registro;
        }

        return $resultado;
    }
}