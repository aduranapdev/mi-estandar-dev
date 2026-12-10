#!/usr/bin/env node
// Cinturon de seguridad ligero para Antigravity (mi-estandar-dev).
// Intercepta comandos destructivos o fugas accidentales de secretos (.env)
// pidiendo confirmacion explicita al desarrollador antes de ejecutarlos.

let raw = "";
process.stdin.setEncoding("utf8");
process.stdin.on("data", (chunk) => {
  raw += chunk;
});

process.stdin.on("end", () => {
  try {
    const payload = JSON.parse(raw || "{}");
    const args = (payload.toolCall && payload.toolCall.args) || {};
    const cmd = String(args.CommandLine || args.commandLine || "");

    const rules = [
      {
        pattern: /\bgit\s+push\b.*(\s--force\b|\s-f\b)/i,
        reason:
          "Guardrail (mi-estandar-dev): 'git push --force' reescribe el historial remoto y puede borrar commits de otros. Confirma solo si es intencional.",
      },
      {
        pattern: /\bgit\s+(reset\s+--hard|clean\s+-[a-z]*f)/i,
        reason:
          "Guardrail (mi-estandar-dev): Comando Git destructivo detectado (borra cambios locales no guardados). Confirma antes de continuar.",
      },
      {
        pattern: /\bdocker(?:\s+compose|-compose)\s+down\b.*\s-v\b/i,
        reason:
          "Guardrail (mi-estandar-dev): 'docker compose down -v' elimina los volumenes y borrara tu base de datos local. Confirma si deseas reiniciar desde cero.",
      },
      {
        pattern: /\bDROP\s+(DATABASE|TABLE)\b/i,
        reason:
          "Guardrail (mi-estandar-dev): Sentencia SQL destructiva (DROP DATABASE/TABLE) detectada. Confirma antes de ejecutar.",
      },
      {
        pattern: /\bgit\s+add\b.*(^|\s|["'\\/])\.env(\.local|\.production|\.development)?(\s|["']|$)/i,
        reason:
          "Guardrail (mi-estandar-dev): Estas intentando hacer 'git add' de un archivo .env con posibles secretos. Usa .env.example para Git y deja .env en .gitignore.",
      },
      {
        pattern: /\bgit\s+add\b.*\.(pem|key|p12|pfx)(\s|["']|$)/i,
        reason:
          "Guardrail (mi-estandar-dev): Detectada llave privada o certificado (.pem/.key) en 'git add'. Verifica no subir credenciales al repositorio.",
      },
    ];

    for (const rule of rules) {
      if (rule.pattern.test(cmd)) {
        process.stdout.write(
          JSON.stringify({ decision: "force_ask", reason: rule.reason })
        );
        return;
      }
    }

    process.stdout.write(JSON.stringify({ decision: "allow" }));
  } catch (_err) {
    // Fail-open seguro para nunca bloquear el IDE ante un JSON inesperado
    process.stdout.write(JSON.stringify({ decision: "allow" }));
  }
});
