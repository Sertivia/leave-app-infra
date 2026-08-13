# leave-app-infra — PT Teknologi Maju

Contoh project **Infrastructure as Code (Terraform + AWS)** untuk skenario
training **GitLab CI/CD + Snyk IaC** (DevSecOps — Sertivia Training Center).

## Deskripsi
Terraform module untuk men-deploy infrastruktur backend **Employee Leave
Management System**: VPC + Security Group (networking), S3 bucket untuk
backup data (storage), dan EC2 instance untuk aplikasi (compute). Semua
resource pada project ini ditulis mengikuti praktik keamanan standar
(least privilege, enkripsi at-rest, tanpa akses publik) agar pipeline
lolos sebagai baseline "kode bersih".

## Struktur Project
```
leave-app-infra/
├── main.tf                    # Root module, wiring antar-module
├── variables.tf
├── outputs.tf
├── terraform.tfvars.example
├── modules/
│   ├── networking/             # VPC, subnet, security group
│   ├── storage/                # S3 bucket (encrypted, versioned, private)
│   └── compute/                # EC2 + IAM role least-privilege
├── .gitlab-ci.yml
├── .snyk                       # policy file Snyk
└── training-demo/
    └── insecure_example.tf.txt # contoh misconfiguration untuk demo kelas
```

## Menjalankan secara lokal
```bash
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan -var-file="terraform.tfvars"
```
> Perlu kredensial AWS aktif (`aws configure`) untuk `plan`/`apply` sungguhan.
> Untuk sekadar validasi syntax tanpa kredensial: `terraform init -backend=false && terraform validate`.

## Setup GitLab CI/CD + Snyk IaC

1. Login/daftar di [snyk.io](https://snyk.io).
2. Buka **Account Settings → API Token**, generate token.
3. Di GitLab: **Settings → CI/CD → Variables**, tambahkan:
   - `SNYK_TOKEN` (masked)
4. Push project ini ke repository GitLab — pipeline `.gitlab-ci.yml`
   otomatis jalan dengan 2 stage: `validate → iac-scan`.
5. Jika Snyk menemukan isu dengan severity ≥ High, pipeline gagal dan
   merge request otomatis diblokir.

## Sesi demo "konfigurasi bermasalah"
Folder `training-demo/insecure_example.tf.txt` berisi 7 contoh
misconfiguration umum (S3 public, S3 tanpa enkripsi, SSH terbuka ke
`0.0.0.0/0`, IAM wildcard, EBS tidak terenkripsi, RDS tanpa enkripsi,
hardcoded database password) — dipakai untuk mendemonstrasikan bagaimana
Snyk IaC mendeteksi dan memblokir isu-isu tersebut sebelum resource
benar-benar di-provision ke AWS. Lihat instruksi penggunaan di dalam
file tersebut.

## Perbedaan dengan sesi SonarCloud sebelumnya
| Aspek | SonarCloud | Snyk IaC |
|---|---|---|
| Yang dipindai | Kode aplikasi (Java) | Konfigurasi infrastruktur (Terraform) |
| Kapan masalah muncul | Saat aplikasi berjalan | Saat resource di-provision ke cloud |
| Contoh temuan | SQL Injection, hardcoded password di kode | Security Group terbuka publik, S3 tanpa enkripsi |
| Tujuan | Kualitas & keamanan kode | Keamanan konfigurasi cloud sebelum deploy |
# leave-app-infra
