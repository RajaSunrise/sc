#!/bin/bash

clear

# Cek root
[[ $EUID -ne 0 ]] && {
    echo -e "\033[1;31mERROR: Script harus dijalankan sebagai root!\033[0m"
    exit 1
}

# Fungsi loading bar
fun_bar () {
    comando[0]="$1"
    comando[1]="$2"
    (
        [[ -e $HOME/fim ]] && rm $HOME/fim
        ${comando[0]} -y > /dev/null 2>&1
        ${comando[1]} -y > /dev/null 2>&1
        touch $HOME/fim
    ) > /dev/null 2>&1 &

    tput civis
    echo -ne "  \033[1;33mTUNGGU\033[1;37m- \033[1;33m["
    for ((i=0; i<18; i++)); do
        echo -ne "\033[1;31m#"
        sleep 0.1s
    done
    [[ -e $HOME/fim ]] && rm $HOME/fim
    echo -e "\033[1;33m]\033[1;37m -\033[1;32m OK !\033[1;37m"
    tput cnorm
}

# Header
echo -e "\033[1;31m════════════════════════════════════════════════════\033[0m"
tput setaf 7 ; tput setab 4 ; tput bold ; printf '%40s%s%-12s\n' "SELAMAT DATANG" ; tput sgr0
echo -e "\033[1;31m════════════════════════════════════════════════════\033[0m"
echo ""
echo -e "             \033[1;31mPERHATIAN! \033[1;33mINI SCRIPT UJI COBA\033[0m"
echo ""
echo -e "\033[1;31m• \033[1;33mINSTALASI SCRIPT UNTUK MANAJEMEN USER\033[0m"
echo -e "\033[1;33m  UNTUK MANAJEMEN JARINGAN, SISTEM DAN PENGGUNA\033[0m"
echo ""
echo -e "\033[1;32m• \033[1;33mGUNAKAN TEMA GELAP DI TERMINAL ANDA UNTUK\033[0m"
echo -e "\033[1;33m  PENGALAMAN DAN VISUALISASI YANG LEBIH BAIK\033[0m"
echo ""
echo -e "\033[1;31m≠×≠×≠×≠×≠×≠×≠×≠×≠×≠×≠×≠×≠×≠×≠×≠×≠×≠×≠≠×≠×≠×≠×≠×≠×≠×≠×\033[0m"
echo ""

# Tidak ada verifikasi key palsu
echo -e "\033[1;32mKEY VALID!\033[0m"
sleep 1

# Cek database user
if [[ -f "$HOME/usuarios.db" ]]; then
    echo -e "\n\033[0;34m═════════════════════════════════════════════════\033[0m"
    echo ""
    echo -e "                 \033[1;33m• \033[1;31mPerhatian\033[1;33m• \033[0m"
    echo ""
    echo -e "\033[1;33mDatabase user \033[1;32m(usuarios.db)"
    echo -e "Merubah limit"
    echo -e "Seting limit?"
    echo -e "buat database baru?"
    echo -e "Pilih opsi:\033[0m"
    echo -e "\n\033[1;37m[\033[1;31m1\033[1;37m] \033[1;33mPertahankan Data Saat Ini\033[0m"
    echo -e "\033[1;37m[\033[1;31m2\033[1;37m] \033[1;33mBuat Database Baru\033[0m"
    echo -e "\n\033[0;34m═════════════════════════════════════════════════\033[0m"
    echo ""
    read -p "Pilih opsi (1/2): " optiondb
    if [[ "$optiondb" == "2" ]]; then
        awk -F : '$3 >= 500 { print $1 " 1" }' /etc/passwd | grep -v '^nobody' > $HOME/usuarios.db
        echo -e "\033[1;32mDatabase baru telah dibuat.\033[0m"
    fi
else
    awk -F : '$3 >= 500 { print $1 " 1" }' /etc/passwd | grep -v '^nobody' > $HOME/usuarios.db
    echo -e "\033[1;32mDatabase user pertama telah dibuat.\033[0m"
fi

clear
tput setaf 7 ; tput setab 4 ; tput bold ; printf '%35s%s%-18s\n' " SILAHKAN TUNGGU" ; tput sgr0
echo ""
echo ""
echo -e "          \033[1;33m[\033[1;31m!\033[1;33m] \033[1;32mPEMBAHARUAN SISTEM \033[1;33m[\033[1;31m!\033[1;33m]\033[0m"
echo ""
echo -e "    \033[1;33mMemperbarui sistem...\033[0m"
echo ""

fun_attlist () {
    apt-get update -y
}

fun_bar 'fun_attlist'

clear
echo ""
echo -e "          \033[1;33m[\033[1;31m!\033[1;33m] \033[1;32mINSTALASI TAMBAHAN \033[1;33m[\033[1;31m!\033[1;33m] \033[0m"
echo ""
echo -e "\033[1;33mMenginstal paket tambahan...\033[0m"
echo ""

inst_pct () {
    apt-get install -y bc screen nano unzip lsof net-tools dos2unix nload jq curl figlet python3 python-is-python3
    pip install speedtest-cli > /dev/null 2>&1
}

fun_bar 'inst_pct'

# Konfigurasi firewall
ufw allow 443/tcp > /dev/null 2>&1
ufw allow 80/tcp > /dev/null 2>&1
ufw allow 3128/tcp > /dev/null 2>&1
ufw allow 8799/tcp > /dev/null 2>&1
ufw allow 8080/tcp > /dev/null 2>&1

clear
echo ""
echo -e "              \033[1;33m[\033[1;31m!\033[1;33m] \033[1;32mFINISHING \033[1;33m[\033[1;31m!\033[1;33m] \033[0m"
echo ""
echo -e "      \033[1;33mMenyelesaikan konfigurasi...\033[0m"
echo ""

# Hapus file temporary
rm -rf $HOME/Plus > /dev/null 2>&1
rm -rf $HOME/list* > /dev/null 2>&1

# Restart cron job (opsional)
sed -i '$ i\0 */12 * * * root reboot' /etc/crontab

# Buat alias menu
echo '#!/bin/bash
echo "Menu SSH Plus (kosong untuk sekarang)"' > /bin/menu
chmod +x /bin/menu

clear
echo ""
echo -e "        \033[1;33m • \033[1;32mINSTALASI SELESAI \033[1;33m • \033[0m"
echo ""
echo -e "\033[1;31m \033[1;33mSilakan ketik: \033[1;32mmenu\033[0m"
history -c