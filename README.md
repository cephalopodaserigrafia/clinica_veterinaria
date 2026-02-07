#  Sistema de Gestión: Clínica Veterinaria

Este proyecto consiste en el diseño y despliegue de una base de datos relacional robusta para una clínica veterinaria. 
Implementa la gestión integral de pacientes, propietarios, personal médico y registros de atención.

##  Tecnologías y Entorno de Trabajo
* **Motor de Base de Datos:** MySQL.
* **Gestor de GUI:** MySQL Workbench (Modelado y ejecución de scripts).
* **Terminales:** Git Bash y Windows PowerShell (Gestión de repositorio y comandos).
* **Control de Versiones:** GitHub.

## Modelo de Datos
El sistema se estructura en 4 entidades principales con integridad referencial:
* **Dueños:** Registro de clientes y contacto.
* **Mascotas:** Relacionadas directamente con un dueño (1:N).
* **Profesionales:** Personal médico con especialidades.
* **Atención:** Registro histórico de consultas, vinculando mascotas y médicos.



##  Funcionalidades Destacadas
1. **Consultas con JOIN:** Cruce de datos eficiente para obtener historiales médicos.
2. **Funciones de Agregación:** Reportes de productividad por profesional.
3. **Control de Transacciones:** Garantía de atomicidad en el registro simultáneo de datos mediante `START TRANSACTION`.
4. **Mantenimiento:** Scripts preparados para actualizaciones masivas y eliminación controlada.
