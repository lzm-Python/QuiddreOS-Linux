# 构建与打包记录

本目录记录从 Debian live 底座复现 Quiddre PC OS 0.1 (Origin) 的步骤。
成品 ISO / squashfs 不入库（见根目录 `.gitignore`）。

## 1. 底座

- 原始镜像：Debian 13.8 standard live amd64（`std.iso`）
- 底座根文件系统：`fs.squashfs`（只读基准，用于属主与权限位对照）
- 底座包清单（构建快照，未入库）：在底座环境执行
  `dpkg-query -W -f='${Package}\t${Version}\n' > docs/filesystem.packages`

## 2. 解包根文件系统

```bash
sudo apt-get update
sudo apt-get install -y squashfs-tools xorriso
sudo unsquashfs -f -d /tmp/chk ext/fs.squashfs
```

## 3. 应用定制 overlay

将 `rootfs-overlay/` 下的文件按相对路径拷入 `/tmp/chk` 对应位置：

```bash
sudo cp -r rootfs-overlay/* /tmp/chk/
```

关键定制：

- `etc/live/config.conf`：指定 `LIVE_USERNAME=quiddre`、`LIVE_HOSTNAME=quiddre-pc-os`、
  `LIVE_LOCALES=C.UTF-8`。否则 live-config 默认用 `user` / `en_US.UTF-8`，
  会覆盖预置的自动登录与 locale，导致登录失败和 locale 警告。
- `etc/sudoers.d/quiddre`：免密 sudo，权限 `0440 root:root`。
- `usr/local/bin/quiddre`、`usr/local/bin/qinfo`：权限 `0755 root:root`。

## 4. 账户与权限（易踩坑，务必核对）

- 用户 `quiddre` uid/gid 1000，家目录 `/home/quiddre` 属主 `1000:1000`，加入 `sudo` 组。
- 以只读基准 `fs.squashfs` 解包为参照，逐路径同步属主与权限位。
- 必须保留 setuid 位：`/usr/bin/sudo`、`/usr/bin/su`、`/usr/bin/passwd` 为 `root:root 4755`。
- `/etc/shadow`、`/etc/passwd` 属主必须正确；普通用户解包会把属主错置成构建用户 uid，
  导致 sudo/su/passwd 全部丢失提权位。

## 5. 重打根文件系统

```bash
sudo mksquashfs /tmp/chk filesystem-0.1.squashfs \
  -comp zstd -Xcompression-level 19 -b 131072 \
  -no-xattrs -processors 2 -noappend
```

## 6. 打包 ISO（保留 El Torito / MBR 引导）

```bash
sudo xorriso -indev std.iso -outdev QuiddreOS-0.1-Origin.iso \
  -map filesystem-0.1.squashfs /live/filesystem.squashfs \
  -map boot/live.cfg   /isolinux/live.cfg \
  -map boot/menu.cfg   /isolinux/menu.cfg \
  -map boot/grub.cfg    /boot/grub/grub.cfg \
  -map boot/disk-info  /.disk/info \
  -volid QUIDDRE_ORIGIN -boot_image any replay -commit
```

## 7. 校验

- 从成品 ISO 内提取 `/live/filesystem.squashfs`，与独立 squashfs 比对 md5。
- 解包核对：`etc/live/config.conf` 存在且变量正确；`sudo/su/passwd` 为 `rwsr-xr-x`。
- 实机启动：应自动登录进 `quiddre@quiddre-pc-os` 的 bash，无 locale 警告。

## 版本哈希（参考）

| 版本 | ISO SHA256 | 说明 |
| --- | --- | --- |
| v4 | `17559c75d3db406f59e0b1d87ef0dc623bb50e28944b6583e865c69da5c0c6c7` | 当前验收通过版本：主机名 quiddre-pc-os、locale C.UTF-8、自动登录 quiddre |
| v3 | `9787b54f1fdca371755fbfd67288bd674e62d95e6161288618d98d9b0cfca574` | 修复自动登录用户名；主机名/locale 仍待 v4 修正 |
| v2 | `3a1ecca011a55820bf73c32e422b85ef70800d3f92bbf019a402ee6658404481` | 修复全盘属主与 setuid 位，登录仍被 live-config 覆盖 |
