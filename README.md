# TikTok Video

Një faqe responsive për fotografi me kamerën e përparme ose të pasme dhe një galeri private për administratorin. Ky është projekt i pavarur, jo produkt apo faqe zyrtare e TikTok.

## Lidhjet

- Faqja e fotografive: https://dona2828.github.io/funny-cam-link/
- Galeria private: https://dona2828.github.io/funny-cam-link/gallery.html

## Çfarë përfshin

- Dizajn responsive për telefona, tableta dhe kompjuterë.
- Aktivizim të veçantë të kamerës së përparme dhe të pasme.
- Pamje live të kamerës në faqe.
- Fotografi vetëm kur vizitori shtyp “Bëj fotografi”.
- Pamje paraprake dhe ngarkim vetëm pasi vizitori shtyp “Ruaj në galeri”.
- Bucket privat në Supabase.
- Hyrje për administratorin, URL të përkohshme për imazhet dhe fshirje nga galeria.

## Konfigurimi i Supabase

1. Hap projektin Supabase të lidhur me këtë faqe.
2. Te **Authentication → Users**, sigurohu që përdoruesi i administratorit ka këtë UUID:
   \`5c015093-54ad-4352-b5df-940e51b8a81f\`.
3. Në **SQL Editor**, ekzekuto përmbajtjen e skedarit \`supabase-setup.sql\`.
4. Kontrollo te **Storage** që bucket-i \`private-selfies\` të jetë privat.
5. Kontrollo \`config.js\`: duhet të përdorë Project URL dhe Publishable key, jo secret/service_role key.

Skedari SQL krijon/azhurnon bucket-in dhe zëvendëson vetëm tri politikat me emrat e shënuar në të. Ai nuk fshin fotografi ose rreshta të tabelave.

## Publikimi në GitHub Pages

Në GitHub hap **Settings → Pages** dhe zgjidh publikimin nga branch-i \`main\`, folder-i \`/ (root)\`. Pas publikimit, faqja hapet me HTTPS.

## Si përdoret

Vizitori lexon njoftimin dhe pranon. Pastaj zgjedh kamerën, kontrollon pamjen, bën vetë fotografinë dhe vendos nëse do ta ngarkojë. Për të përdorur kamerën tjetër, zgjedh butonin përkatës dhe përsërit veprimet.

Administratori hap \`gallery.html\`, hyn me email dhe fjalëkalim dhe sheh ose fshin fotografitë.

## Shënime sigurie

- Fotot ngarkohen vetëm pas veprimit të qartë të vizitorit.
- Bucket-i është privat; galeria krijon signed URLs me afat 5 minuta.
- Roli anonim ka vetëm të drejtë INSERT në folderin e administratorit dhe vetëm për bucket-in e caktuar. Kufiri i objektit është 5 MB dhe MIME type është JPEG.
- Përpara përdorimit publik, vendos kontrolle shtesë kundër abuzimit dhe kufizime të trafikut në Supabase.
- Mos publiko kurrë një Supabase secret/service_role key në GitHub ose në kodin e shfletuesit.
