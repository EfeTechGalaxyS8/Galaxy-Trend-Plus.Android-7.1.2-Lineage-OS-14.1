#!/system/bin/sh
if [ -f /system/etc/recovery-transform.sh ]; then
  exec sh /system/etc/recovery-transform.sh 10010624 fd06ecd85869ea19595c958fc32e3cb4cb538066 6418432 d339c8eac18af4aba0287d5222e21c2f89579cca
fi
if ! applypatch -c EMMC:/dev/block/platform/sdhci.1/by-name/RECOVERY:10010624:fd06ecd85869ea19595c958fc32e3cb4cb538066; then
  applypatch -b /system/etc/recovery-resource.dat EMMC:/dev/block/platform/sdhci.1/by-name/KERNEL:6418432:d339c8eac18af4aba0287d5222e21c2f89579cca EMMC:/dev/block/platform/sdhci.1/by-name/RECOVERY fd06ecd85869ea19595c958fc32e3cb4cb538066 10010624 d339c8eac18af4aba0287d5222e21c2f89579cca:/system/recovery-from-boot.p && log -t recovery "Installing new recovery image: succeeded" || log -t recovery "Installing new recovery image: failed"
else
  log -t recovery "Recovery image already installed"
fi
