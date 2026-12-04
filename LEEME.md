# Mi Agenda 2027 — app para iPhone, iPad y compu

## 1. Supabase (donde se guarda y sincroniza todo) — gratis
1. Entra a https://supabase.com, crea tu cuenta y toca **New project** (cualquier nombre, una contraseña y la región más cercana).
2. Menú **SQL Editor → New query**: pega todo el contenido de `supabase-setup.sql` y toca **Run**.
3. Menú **Authentication → Sign In / Providers → Email**: apaga **Confirm email** y guarda.
4. Menú **Project Settings → API** (o **Data API**): copia el **Project URL** y la llave **anon public** (o **publishable**).

## 2. GitHub (donde vive la app)
1. En https://github.com crea un repositorio nuevo, por ejemplo `mi-agenda`, **Public**.
2. Toca **uploading an existing file** y arrastra TODO el contenido de esta carpeta (incluidas las carpetas `icons` y `vendor`). Toca **Commit changes**.
3. Abre `config.js` en GitHub, toca el lápiz, pega tu URL y tu llave donde dice PEGA_AQUI y guarda (**Commit changes**).
4. **Settings → Pages**: en *Branch* elige `main` y `/ (root)`, guarda. En 1–2 minutos aparece tu link: `https://TU-USUARIO.github.io/mi-agenda/`

## 3. Instalarla
- **iPhone / iPad:** abre el link en **Safari** → Compartir → **Agregar a pantalla de inicio**. Ábrela desde el ícono.
  La primera vez toca **Crear mi cuenta**; en los demás dispositivos usa **Entrar** con el mismo correo y contraseña.
- **Compu:** abre el link en Chrome o Edge y toca el ícono de instalar en la barra de direcciones (o guárdala en favoritos).

## 4. Cierra la puerta (importante)
Cuando ya creaste tu cuenta: Supabase → **Authentication → Sign In / Providers** → apaga **Allow new users to sign up**. Así nadie más puede crear cuenta en tu agenda.

## 5. Pasar lo que ya escribiste en la versión de Claude
En la versión de Claude: Ajustes → **Copiar respaldo**. En la app nueva: Ajustes → pega en el cuadro → **Restaurar texto**.

## Notas
- El código es público en GitHub, pero tus datos no: viven en tu Supabase protegidos con tu contraseña.
- Supabase gratis pausa un proyecto tras 7 días sin uso; si pasa, entra a supabase.com y toca *Restore*. La app guarda una copia en cada dispositivo mientras tanto.
- Para actualizar la app, sube el `index.html` nuevo al mismo repositorio.
