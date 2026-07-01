

<h1 align = "center" > 🛠️ Windows Service Manager (CMD)</h1>

[![PowerShell](https://img.shields.io/badge/PowerShell-5.1+-blue?logo=powershell&logoColor=white)](https://docs.microsoft.com/en-us/powershell/)
[![Windows](https://img.shields.io/badge/Windows-10%20%7C%2011-0078D6?logo=windows&logoColor=white)](https://www.microsoft.com/windows)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)
[![Status](https://img.shields.io/badge/Status-Finished-brightgreen)]()
<br><br>
## 📖 Descripción

Script de PowerShell para la administración de servicios de Windows utilizando comandos CMD (`net start`, `net stop`, `sc query`, etc.). Incluye validación de usuario, menú interactivo, control de errores y colores para mejorar la experiencia de usuario.

Ideal para administradores de sistemas y técnicos de soporte que necesitan gestionar servicios en entornos Windows de forma rápida y eficiente.
<br><br>
## ⚙️ Funcionalidades

✅ **Listar todos los servicios** del sistema (con `sc query`)  
✅ **Listar servicios activos** (Running)  
✅ **Listar servicios detenidos** (Stopped)  
✅ **Iniciar un servicio** (con `net start`)  
✅ **Detener un servicio** (con `net stop`)  
✅ **Reiniciar un servicio** (detener + iniciar)  
✅ **Buscar un servicio por nombre** (coincidencia parcial)  
✅ **Validación de usuario** (solo usuarios autorizados)  
✅ **Menú interactivo** con colores  
✅ **Control de errores** con `try-catch`  
✅ **Salida controlada** con confirmación
<br><br>
## 📋 Requisitos

- Windows 10 / 11
- PowerShell 5.0 o superior
- Ejecutar como Administrador (para iniciar/detener/reiniciar servicios)
<br><br>
## 🚀 Cómo usarlo

1. Abre PowerShell como Administrador.
2. Ejecuta el script:
   ```powershell
   .\Windows-Service-Manager-CMD.ps1
Introduce el usuario autorizado (por defecto: Hugo).

Selecciona una opción del menú.

📂 Ejemplo de uso
powershell
===== MENU DE ADMINISTRACION DE SERVICIOS (CMD) =====
1. Listar todos los servicios
2. Listar servicios activos (Running)
3. Listar servicios detenidos (Stopped)
4. Iniciar un servicio
5. Detener un servicio
6. Reiniciar un servicio
7. Buscar un servicio por nombre
8. Salir
====================================================
Introduzca el numero de opcion: 4
Introduzca el nombre del servicio a iniciar: Spooler
El servicio 'Spooler' se ha iniciado correctamente
<br><br>

🛠️ Comandos utilizados
Función	Comando CMD	Descripción
<br><br>
Listar todos los servicios	sc query	Muestra todos los servicios del sistema.
<br><br>
Listar servicios activos	sc query | findstr "RUNNING"	Filtra servicios en ejecución.
<br><br>
Listar servicios detenidos	sc query | findstr "STOPPED"	Filtra servicios detenidos.
<br><br>
Iniciar servicio	net start <nombre>	Inicia un servicio específico.
<br><br>
Detener servicio	net stop <nombre>	Detiene un servicio específico.
<br><br>
Reiniciar servicio	net stop + net start	Reinicia un servicio.
<br><br>
Buscar servicio	sc query | findstr /i <nombre>	Busca servicios por nombre.
<br><br>
👤 Autor
Hugo Arco
Estudiante de SMR | Apasionado por la automatización, redes y administración de sistemas

<br><br>
📄 Licencia
Este proyecto está bajo la licencia MIT.
Consulta el archivo LICENSE para más información.
