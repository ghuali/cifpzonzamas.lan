<?php


if (Campo::val('modo') == 'ajax')
    define('BOTON_ENVIAR',"<button onclick=\"fetchJSON('/aulas/".Campo::val('oper')."/". Campo::val('id') ."?modo=ajax','formulario');return false\" class=\"btn btn-primary\">". Idioma::lit('enviar'.Campo::val('oper'))."</button>");
else
    define('BOTON_ENVIAR',"<button type=\"submit\" class=\"btn btn-primary\">". Idioma::lit('enviar'.Campo::val('oper'))."</button>");

class CursoController
{

    static $oper,$id,$paso,$nombre,$numero,$letra,$planta;


    static function pintar()
    {
        $contenido = '';





        self::inicializacion_campos();

        switch(Campo::val('oper'))
        {
            case 'cons':
                $contenido = self::cons();
            break;
            case 'modi':
                $contenido = self::modi();
            break;
            case 'baja':
                $contenido = self::baja();
            break;
            case 'alta':
                $contenido = self::alta();
            break;
            default:
                $contenido = self::listado();
                $volver = '';
            break;
        }

      

        if (Campo::val('modo') != 'ajax')
        {
            $h1cabecera = "<h1>Horario del Centro</h1>";
        }

      
        return "
        <div class=\"container contenido\">
        <section class=\"page-section curso\" id=\"curso\">
            {$h1cabecera}
            {$contenido}
        </section>
        </div>
        
        ";


    }

    static function inicializacion_campos()
    {
        self::$paso      = new Hidden(['nombre' => 'paso']);
        self::$oper      = new Hidden(['nombre' => 'oper']);
        self::$id        = new Hidden(['nombre' => 'id']);
        self::$nombre    = new Text(['nombre' => 'nombre']);
        self::$numero = new Text(['nombre' => 'numero']);
        self::$letra  = new Text(['nombre' => 'letra']);
        self::$planta     = new Text(['nombre' => 'planta']);

        Formulario::cargar_elemento(self::$paso);
        Formulario::cargar_elemento(self::$oper);
        Formulario::cargar_elemento(self::$id);
        Formulario::cargar_elemento(self::$numero);
        Formulario::cargar_elemento(self::$nombre);
        Formulario::cargar_elemento(self::$letra);
        Formulario::cargar_elemento(self::$planta);

    }


    static function formulario($boton_enviar='',$errores=[],$mensaje_exito='',$disabled='')
    {
        Formulario::disabled($disabled);

        Campo::val('paso','1');

        return Formulario::pintar('/curso/',$boton_enviar,$mensaje_exito);

    }

    static function sincro_form_bbdd($registro)
    {
        Formulario::sincro_form_bbdd($registro);
    }


    static function cons()
    {
        $aula = new Aula();
        $registro = $aula->recuperar(Campo::val('id'));

        self::sincro_form_bbdd($registro);

        return self::formulario('',[],''," disabled=\"disabled\" ");
    }

    static function baja()
    {
        $boton_enviar = BOTON_ENVIAR;
        $errores = [];
        $mensaje_exito='';
        $disabled =" disabled=\"disabled\" ";
        if(!Campo::val('paso'))
        {
            $aula = new Aula();
            $registro = $aula->recuperar(Campo::val('id'));

            self::sincro_form_bbdd($registro);

        }
        else
        {

            $aula= new Aula();

            $datos_actualizar = [];
            $datos_actualizar['fecha_baja'] = date('Ymd');

            $aula->actualizar($datos_actualizar,Campo::val('id'));

            $mensaje_exito = '<p class="centrado alert alert-success" >' . Idioma::lit('operacion_exito') .  '</p>';

            $boton_enviar = '';
        }

        return self::formulario($boton_enviar,$errores,$mensaje_exito,$disabled);
    }

    static function modi()
    {
        $boton_enviar = BOTON_ENVIAR;
        $errores = [];
        $mensaje_exito='';
        $disabled='';
        if(!Campo::val('paso'))
        {
            $aula = new Aula();
            $registro = $aula->recuperar(Campo::val('id'));


            self::sincro_form_bbdd($registro);

        }
        else
        {

            $numero_errores = Formulario::validacion();

            if(!$numero_errores)
            {
                $aula = new Aula();

                $datos_actualizar = [];
                $datos_actualizar['nombre']    = Campo::val('nombre');
                $datos_actualizar['numero'] = Campo::val('numero');
                $datos_actualizar['letra']     = Campo::val('letra');
                $datos_actualizar['planta']  = Campo::val('planta');

                $aula->actualizar($datos_actualizar,Campo::val('id'));

                $mensaje_exito = '<p class="centrado alert alert-success" >' . Idioma::lit('operacion_exito') .  '</p>';

                $disabled =" disabled=\"disabled\" ";
                $boton_enviar = '';
            }


        }

        return self::formulario($boton_enviar,$errores,$mensaje_exito,$disabled);
    }

    static function alta()
    {

        /*
            ,nick          VARCHAR(255) NOT NULL
            ,nombre        VARCHAR(255)
            ,apellidos     VARCHAR(255)
            ,email         VARCHAR(255)
            ,password      VARCHAR(255)
        */
        $boton_enviar = BOTON_ENVIAR;
        $errores = [];
        $mensaje_exito='';
        $disabled='';
        if(Campo::val('paso'))
        {

            $numero_errores = Formulario::validacion();

            if(!$numero_errores)
            {
                $nueva_aula = [];
                $nueva_aula['nombre']    = Campo::val('nombre');
                $nueva_aula['numero'] = Campo::val('numero');
                $nueva_aula['letra']     = Campo::val('letra');
                $nueva_aula['planta']  = Campo::val('plamta');

                $aula = new Aula();
                $aula->insertar($nueva_aula);

              
                $mensaje_exito = '<p class="centrado alert alert-success" >' . Idioma::lit('operacion_exito') .  '</p>';

                $disabled =" disabled=\"disabled\" ";
                $boton_enviar = '';
            }


        }

        return self::formulario($boton_enviar,$errores,$mensaje_exito,$disabled);

    }


    static function listado()
    {
        if(is_numeric(Campo::val('pagina')))
        {
            $pagina = Campo::val('pagina');
            $offset = LISTADO_TOTAL_POR_PAGINA * $pagina;
        }
        else{
            $offset = '0';
        }
        $pagina++;

        $aula = new Aula();

        $datos_consulta = $aula->get_rows([
             'wheremayor' => [
                'fecha_baja' => date('Ymd')
            ]
            ,'limit'  => LISTADO_TOTAL_POR_PAGINA
            ,'offset' => $offset
        ]);


        


        $listado_aula= '';
        $total_registros = 0;
        foreach($datos_consulta as $indice => $registro)
        {

            $botonera = "
                <a onclick=\"fetchJSON('/curso/cons/{$registro['id']}?modo=ajax')\" data-bs-toggle=\"modal\" data-bs-target=\"#ventanaModal\" class=\"btn btn-secondary\"><i class=\"bi bi-search\"></i></a>
                <a onclick=\"fetchJSON('/curso/modi/{$registro['id']}?modo=ajax')\" data-bs-toggle=\"modal\" data-bs-target=\"#ventanaModal\" class=\"btn btn-primary\"><i class=\"bi bi-pencil-square\"></i></a>
                <a href=\"/curso/baja/{$registro['id']}\" class=\"btn btn-danger\"><i class=\"bi bi-trash\"></i></a>
            ";

            $listado_aula .= "
                <tr>
                    <th style=\"white-space:nowrap\" scope=\"row\">{$botonera}</th>
                    
                    <td>{$registro['nombre']}</td>
                    <td>{$registro['numero']}</td>
                    <td>{$registro['letra']}</td>
                    <td>{$registro['planta']}</td>
                    <td>". fmto_fecha($registro['fecha_alta']) . "</td>
                    <td>". fmto_fecha($registro['fecha_baja']) . "</td>
                </tr>
            ";

            $total_registros++;
        }


        $barra_navegacion = Template::navegacion($total_registros,$pagina);


        return "
            <table class=\"table\">
            <thead>
                <tr>
                <th scope=\"col\">#</th>
                <th scope=\"col\">Nombre</th>
                <th scope=\"col\">numero</th>
                <th scope=\"col\">letra</th>
                <th scope=\"col\">planta</th>
                <th scope=\"col\">Fecha Alta</th>
                <th scope=\"col\">Fecha Baja</th>

                </tr>
            </thead>
            <tbody>
            {$listado_aula}
            </tbody>
            </table>
            {$barra_navegacion}
            <a href=\"/curso/alta\" class=\"btn btn-primary\"><i class=\"bi bi-file-earmark-plus\"></i> Alta aula</a>
            ";

    }



}