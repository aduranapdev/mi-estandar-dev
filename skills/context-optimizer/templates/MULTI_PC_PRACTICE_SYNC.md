# Patrón Multi-PC (Casa ↔ Trabajo): `.practice/` como Repo Privado Anidado

Cuando trabajas en un repositorio corporativo o compartido (por ejemplo en **Odoo.sh** o GitHub de empresa), no debes subir notas personales, ejercicios ni archivos `HANDOFF.md` al repositorio del trabajo.

## Cómo configurarlo en cualquier proyecto nuevo

1. Asegúrate de que el `.gitignore` del proyecto principal ignore `.practice/`:
   ```gitignore
   .practice/
   ```
2. Crea un repositorio **Privado** vacío en tu GitHub personal (ej. `<proyecto>-contexto-privado`) y vincúlalo únicamente dentro de `.practice/`:
   ```powershell
   git clone https://github.com/<tu-usuario>/<proyecto>-contexto-privado.git .practice
   ```
3. Coloca dentro de `.practice/`:
   - `CONTEXTO_PROYECTO.md` *(Estable: reglas de negocio y checklist de bloques)*.
   - `HANDOFF.md` *(Vivo: se sobrescribe al cerrar cada jornada con el commit `HEAD` real y el siguiente paso)*.
   - `1-llegar.ps1` *(hace `git pull --ff-only` del código principal + `git -C .practice pull` + actualiza `mi-estandar-dev`)*.
   - `2-salir.ps1` *(verifica candado de remoto privado, avisa si dejaste commits de código sin subir y hace `git -C .practice push`)*.
