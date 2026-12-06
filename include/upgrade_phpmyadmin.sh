#!/usr/bin/env bash

Upgrade_phpMyAdmin()
{
    phpMyAdmin_Version=""
    echo "You can get version number from https://www.phpmyadmin.net/downloads/"
    read -p "Please enter phpMyAdmin version you want, (example: 4.8.0 ): " phpMyAdmin_Version
    if [ "${phpMyAdmin_Version}" = "" ]; then
        echo "Error: You must enter a phpMyAdmin version!!"
        exit 1
    fi
    echo "+---------------------------------------------------------+"
    echo "|   You will upgrade phpMyAdmin version to ${phpMyAdmin_Version}"
    echo "+---------------------------------------------------------+"

    Press_Start

    echo "============================check files=================================="
    cd ${cur_dir}/src
    if [ -s phpMyAdmin-${phpMyAdmin_Version}-all-languages.tar.xz ]; then
        echo "phpMyAdmin-${phpMyAdmin_Version}-all-languages.tar.xz [found]"
    else
        echo "Notice: phpMyAdmin-${phpMyAdmin_Version}-all-languages.tar.xz not found!!!download now......"
        wget -c --progress=dot:giga https://files.phpmyadmin.net/phpMyAdmin/${phpMyAdmin_Version}/phpMyAdmin-${phpMyAdmin_Version}-all-languages.tar.xz
        if [ $? -eq 0 ]; then
            echo "Download phpMyAdmin-${phpMyAdmin_Version}-all-languages.tar.xz successfully!"
        else
            echo "You enter phpMyAdmin Version was:"${phpMyAdmin_Version}
            Echo_Red "Error! You entered a wrong version number, please check!"
            sleep 5
            exit 1
        fi
    fi
    echo "============================check files=================================="
    echo "Backup old phpMyAdmin..."
    PhpMyAdmin_Dir=$(cat /root/.lnmp-phpmyadmin-path 2>/dev/null)
    [ -z "${PhpMyAdmin_Dir}" ] && PhpMyAdmin_Dir="${Default_Website_Dir}/phpmyadmin"
    if [ -d "${PhpMyAdmin_Dir}" ]; then
        mv ${PhpMyAdmin_Dir} ${PhpMyAdmin_Dir}${Upgrade_Date}
    fi
    echo "Uncompress phpMyAdmin-${phpMyAdmin_Version}-all-languages.tar.xz ..."
    tar Jxf phpMyAdmin-${phpMyAdmin_Version}-all-languages.tar.xz
    mv phpMyAdmin-${phpMyAdmin_Version}-all-languages ${PhpMyAdmin_Dir}
    \cp ${cur_dir}/conf/config.inc.php ${PhpMyAdmin_Dir}/config.inc.php
    # sed -i 's/LNMPME/LNMP.me_'`date +%s%N | head -c 13`'_VPS.la/g' ${PhpMyAdmin_Dir}/config.inc.php
    mkdir ${PhpMyAdmin_Dir}/{upload,save}
    chmod 755 -R ${PhpMyAdmin_Dir}/
    chown www:www -R ${PhpMyAdmin_Dir}/
    printf '%s\n' "${PhpMyAdmin_Dir}" > /root/.lnmp-phpmyadmin-path
    Echo_Green "======== upgrade phpMyAdmin completed ======"
}
