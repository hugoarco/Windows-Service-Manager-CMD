# Copyright (c) 2026 Hugo Arco
function identificacionusuarios {

    $usuariosvalidos = @(
        "Hugo"
    )

    $eleccionusuario = Read-Host ("Introduzca el usuario valido ")

    if ($usuariosvalidos -contains $eleccionusuario) {
        Write-Host ("El usuario esta en el sistema") -ForegroundColor Green
    }
    else {
        Write-Host ("El usuario no esta en el sistema") -ForegroundColor Yellow
        exit
    }
}

function menu {
    Clear-Host
    $opcionmenu = 0
    while ($opcionmenu -ne 8) {
        Write-Host ("Opciones del menu")
        Write-Host ("1. Listar todos los servicios")
        Write-Host ("2. Listar servicios activos (Running)")
        Write-Host ("3. Listar servicios detenidos (Stopped)")
        Write-Host ("4. Iniciar un servicio")
        Write-Host ("5. Detener un servicio")
        Write-Host ("6. Reiniciar un servicio")
        Write-Host ("7. Buscar un servicio por nombre")
        Write-Host ("8. Salir")
        $opcionmenu = Read-Host ("Introduzca el numero del menu")

        switch ($opcionmenu) {
            1 { ListarTodosLosServicios }
            2 { ListarServiciosActivos }
            3 { ListarServiciosDetenidos }
            4 { IniciarServicio }
            5 { DetenerServicio }
            6 { ReiniciarServicio }
            7 { BuscarServicio }
            8 { Salir }
            Default { Write-Host ("Opcion no valida") -ForegroundColor Red }
        }
    }
}

function ListarTodosLosServicios {
    $sino = Read-Host ("El usuario desea listar todos los servicios si o no ")

    if ($sino -eq "Si") {
        Write-Host ("Listando todos los servicios...") -ForegroundColor Green
        sc query
    }
    else {
        Write-Host ("No se listan los servicios") -ForegroundColor Red
    }
}

function ListarServiciosActivos {
    $sino = Read-Host ("El usuario desea listar los servicios activos si o no ")

    if ($sino -eq "Si") {
        Write-Host ("Listando servicios activos...") -ForegroundColor Green
        sc query | findstr "SERVICE_NAME STATE" | findstr "RUNNING"
    }
    else {
        Write-Host ("No se listan los servicios activos") -ForegroundColor Red
    }
}

function ListarServiciosDetenidos {
    $sino = Read-Host ("El usuario desea listar los servicios detenidos si o no ")

    if ($sino -eq "Si") {
        Write-Host ("Listando servicios detenidos...") -ForegroundColor Green
        sc query | findstr "SERVICE_NAME STATE" | findstr "STOPPED"
    }
    else {
        Write-Host ("No se listan los servicios detenidos") -ForegroundColor Red
    }
}

function IniciarServicio {
    $sino = Read-Host ("El usuario desea iniciar un servicio si o no ")

    if ($sino -eq "Si") {
        $servicio = Read-Host ("Introduzca el nombre del servicio a iniciar")
        Write-Host ("Iniciando el servicio $servicio...") -ForegroundColor Green
        net start $servicio
    }
    else {
        Write-Host ("No se inicia el servicio") -ForegroundColor Red
    }
}

function DetenerServicio {
    $sino = Read-Host ("El usuario desea detener un servicio si o no ")

    if ($sino -eq "Si") {
        $servicio = Read-Host ("Introduzca el nombre del servicio a detener")
        Write-Host ("Deteniendo el servicio $servicio...") -ForegroundColor Green
        net stop $servicio
    }
    else {
        Write-Host ("No se detiene el servicio") -ForegroundColor Red
    }
}

function ReiniciarServicio {
    $sino = Read-Host ("El usuario desea reiniciar un servicio si o no ")

    if ($sino -eq "Si") {
        $servicio = Read-Host ("Introduzca el nombre del servicio a reiniciar")
        Write-Host ("Reiniciando el servicio $servicio...") -ForegroundColor Green
        net stop $servicio
        Start-Sleep -Seconds 2
        net start $servicio
    }
    else {
        Write-Host ("No se reinicia el servicio") -ForegroundColor Red
    }
}

function BuscarServicio {
    $sino = Read-Host ("El usuario desea buscar un servicio por nombre si o no ")

    if ($sino -eq "Si") {
        $servicio = Read-Host ("Introduzca parte del nombre del servicio a buscar")
        Write-Host ("Buscando servicios que coincidan con '$servicio'...") -ForegroundColor Green
        sc query | findstr /i $servicio
    }
    else {
        Write-Host ("No se busca el servicio") -ForegroundColor Red
    }
}

function Salir {
    $salirsino = Read-Host ("El usuario desea salir del script si o no ")

    if ($salirsino -eq "Si") {
        Write-Host ("El usuario desea permanecer en el script") -ForegroundColor Cyan
    }
    else {
        Write-Host ("Ok, el usuario se quiere salir del script") -ForegroundColor Red
        exit
    }
}


identificacionusuarios
menu
