# 0003 — Tests écrits d'abord et protégés contre les agents IA

- Date : 2026-12-05
- Statut : acceptée

## Contexte
J'utilise Claude Code pour accélérer. Un agent peut « réussir » une tâche en affaiblissant un test au lieu de corriger le code.

## Décision
- Acceptance-first : critères d'acceptation dans l'issue → test (rouge) écrit par moi → code (vert).
- Hook `PreToolUse` (`.claude/hooks/protect-tests.mjs`) : l'agent ne peut pas écrire dans un fichier de test.
- Hook `Stop` (`.claude/hooks/run-tests.mjs`) : l'agent ne peut pas terminer tant que `pnpm test` échoue.
- CI bloquante sur chaque pull request.

## Alternatives écartées
- **Simple consigne dans CLAUDE.md** : l'agent peut l'oublier ; un hook est appliqué à chaque fois.

## Conséquences
- Les tests restent la référence, quelle que soit la session d'agent.
- Pour changer un test, je dois l'écrire moi-même (voulu).
