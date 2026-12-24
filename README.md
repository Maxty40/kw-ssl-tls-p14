# Lab TLS: Keamanan Web, Pertemuan 14

Server lab HTTPS yang **sengaja dikonfigurasi lemah**, untuk dianalisis dan diperbaiki
pada praktikum Audit & Hardening SSL/TLS. Ikuti tugas pada Modul Praktikum Pertemuan 14.

> **Etika:** Jalankan lab dan semua pemindaian **hanya** pada `localhost` di komputer Anda
> sendiri. Dilarang memindai server/domain pihak ketiga tanpa izin tertulis.

## Isi folder

```
lab-tls/
├── docker-compose.yml        # menjalankan Nginx (port 8080 HTTP, 8443 HTTPS)
├── nginx/default.conf        # konfigurasi LEMAH (Anda yang memperbaiki di Tugas 5)
├── html/                     # halaman uji (index.html, app.js)
├── certs/                    # sertifikat self-signed (CN salah, tanpa SAN)
├── buat-sertifikat.sh        # membuat ulang sertifikat awal
├── buat-sertifikat-benar.sh  # pengayaan Tugas 6 (sertifikat dengan SAN)
```

## Prasyarat

- Docker dan Docker Compose
- `curl` dan `openssl` (di Windows gunakan WSL atau Git Bash)
- testssl.sh: lihat bagian "Menjalankan testssl.sh" di bawah

## Menjalankan

```bash
cd lab-tls
docker compose up -d
```

Verifikasi (keduanya harus menghasilkan status 200):

```bash
curl -I http://localhost:8080/
curl -kI https://localhost:8443/
```

Opsi `-k` pada curl hanya boleh dipakai untuk lab lokal ini.

## Menjalankan testssl.sh

testssl.sh bukan bawaan sistem. Pilih salah satu:

```bash
# Cara 1: Docker (macOS / Windows)
docker run --rm drwetter/testssl.sh host.docker.internal:8443

# Cara 1: Docker (Linux)
docker run --rm --add-host=host.docker.internal:host-gateway \
  drwetter/testssl.sh host.docker.internal:8443

# Cara 2: clone dari repositori resmi
git clone --depth 1 https://github.com/testssl/testssl.sh.git
cd testssl.sh && ./testssl.sh https://localhost:8443
```

## Setelah mengubah konfigurasi

```bash
docker compose restart
```

## Pembersihan

```bash
docker compose down
```

Jangan memakai ulang sertifikat dan key lab ini pada sistem lain.

## Pemecahan masalah singkat

| Masalah | Solusi |
| --- | --- |
| Port 8080/8443 sudah terpakai | Ubah pemetaan port di `docker-compose.yml` lalu sesuaikan semua perintah |
| Nginx langsung berhenti | `docker compose logs web`, periksa sintaks `nginx/default.conf` dan isi folder `certs/` |
| `openssl s_client -tls1` selalu gagal | OpenSSL klien menonaktifkan protokol lama; catat sebagai batasan lingkungan |
| Perubahan tidak berpengaruh | `docker compose restart`, lalu bersihkan cache browser |
| Sertifikat hilang/rusak | Jalankan `./buat-sertifikat.sh` |
