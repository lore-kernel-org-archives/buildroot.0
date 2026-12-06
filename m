Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B76B4606A321
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 21:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fuO9zkH4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9I1Gpc1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9748980F3E;
	Sun,  6 Dec 2026 21:17:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZUeZI3g4caVh; Sun,  6 Dec 2026 21:17:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2B30680F8C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796591868;
	b=saiILENge1YCFHEec92eNbyv39svIMbO963MUT9XCwsKZgM6ZTkDZHh5bAJODT2lYGQA
	 P+pyN5xhT1rqnpbrHNvL88itLNPShu4MIl0x9tFshefP3LB60kOzMFAEV1XX1zBdBmET3
	 s3E9N35d1uEX6gK8K7ZtG6rCx0wmWiyM53hT3YaKE6WeTgXbm4v2XUI7dpT1V5P1S0c5t
	 hY6oPjgfu8TMbkQIN6lJ3nFDdVOWf5Fo1JJD39xJbz5Ng2PQhTXOp0EX2kD/CZyJ5Qthg
	 KCQgOm/F9uR1nvyK2A95iShB6mFBteGxpDgFv0DfgCzwIP7vRSIkakCG3U80RqmNDIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796591868;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:MIME-Version:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ZSIOgFsYw3RstBjGzKdXuSl3B5frh9D/6LIoqdp6oxE=;
	b=D2RPp3jwk83n6EiKO/0dmmwovAQ4HEONpVFSDbCpm1NTSU6dyA39Uk2WHgdZpVIvIveZ
	 NtrIYXO/zyZUPF9dagfcEM9V0/k4HOuJ/dsvgXHv0yKGFbVIoLD3em6nkShMDROQcgupA
	 IjQq+MDgx3T8EvKBjvZ5GGcLIjwcszOeIYltiaPczrkR82dX+aOTKNN/Pm/zn2WbabfVA
	 IH0QchhK7WZxc2ITRQ2OBQngazfy5l9FlZZQRihjRYZUspyOgCPd4pKYh1p4Sl422m2lz
	 Ate9R91BAlF2mOrkmuIaby4k/9I4SuXxUReGXpLin7FNI4et95I3XmDojDIiOlPsXZA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796591868;
	bh=ZSIOgFsYw3RstBjGzKdXuSl3B5frh9D/6LIoqdp6oxE=;
	h=From:Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fuO9zkH4JiwttmTrQriZlPshEqLvHN9xcK1/Dalic77kq/KGO5Jgcry1P0hD7jf4+
	 VggFJZyE5Nv3pvVmHqJuseyz6hrXT9EG2WehX+ulg5Rhxq+tXpzKnHEWYgfg29KJFY
	 uDAFjIut/La2h1QaXpxf5qK+aAuB4c2cKqUS9wV/U4CAtkcvcTSo0s7Zrds3Y5nvkL
	 v20pEQK46GmhPkJA7Z3ie6TdTbv/P0qv8ThlrlohJOje28mztq45wmC2ygcSWI1vyA
	 PddxIM61Pt7tAwOf5OWvSAzd8wzXSjsl4Xsl6MI6iPhu5GwTgleBKNv6Jn8SIotGrG
	 oDl2J16i6cucA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2B30680F8C;
	Sun,  6 Dec 2026 21:17:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8C8CA2C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:17:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7E80160673
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:17:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2LGOykA3iqaK for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 21:17:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CED716060C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62f; helo=mail-ej1-x62f.google.com;
 envelope-from=fractalclone@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=V9I1Gpc1
Received: from mail-ej1-x62f.google.com (mail-ej1-x62f.google.com
 [IPv6:2a00:1450:4864:20::62f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CED716060C
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:17:44 +0000 (UTC)
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c505b2e1cb9so376852266b.2
 for <buildroot@buildroot.org>; Sun, 06 Dec 2026 13:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796591863; x=1797196663; darn=buildroot.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e35GiU0dwD0O6gd+6axFamvwvsLTw1OYG/q/wELzzOE=;
 b=V9I1Gpc1p8P15tWEPOtlDI+Hqfh8HZ3mG9enUIPYpvsSbySWYnXcAeZN1VWJwcL0v6
 nhCiacrTyNZtA8YPMLuuz1myUYClYgbRG55rZzX3yNfLIKZp2n+IaRT5eIjCDd8dg/Xx
 Qj8EtvpHn1d4qgua0srryKaTTs7KxceGx0C0JgOh/4U4OLL0F8ZHPPQKz1eYSfME2i9v
 a8p9JvxmrPk8uobbueJ9aNdK2Ku3IVaUuBL1gk78dpxyLeTHfj0nzXYmj6ZwOYi5ujnx
 5PVQgaEQmM3yP4aoCKxvC68W8ZLYypVcN5+yIW2wlasTMtm8KolIitsptwYUSBLnui8M
 xp8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796591863; x=1797196663;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=e35GiU0dwD0O6gd+6axFamvwvsLTw1OYG/q/wELzzOE=;
 b=VUOHusOepU8J/HC0y2nNBfJdbDxBEYtDyL/3lcCsvT9p8GoN0TW/vTq0pxsWr0U5n6
 nV717ogY+nBTfMO7RrxUTVa76+Ol2EV+StKZ5KtwR6qnyeI33iN9VFPQHhCIS1MbcP/I
 N2tKSHigVGtGyo1OmmlhFX35KQ2KlVnDe6/S1W8oXw+6jOMc/twSwqUxO3BEvTWjHdpF
 SqYqwYXtY5AZfGR5GfYkmYDoMR2koGjHMtAt3GNiK2MGGTqDTVoDJCdmAdvzaTwHyPcq
 y56JCK+ofr1Jway5NIhJb4Fd//fYqgg1SAe+mAMNmcJyCmA35a5O00OJYCmMuwJ2Gr7i
 fncA==
X-Gm-Message-State: APuU4Z+YWNDWt74lVUTH86rEhYUWTFhSGwlED1H7RiYvaPdU/G6EDX0W
 fYkVn2SDlxNrLiBPKWhhhnNRCSNT3au50SKCGmo+75sDm/8Pz/F8lnSSpBAjPA==
X-Gm-Gg: AZFdTZcibV2H953gLou6WQzcz3uacoZy72MnuM+C/dD/LUS5RIbyIKPsjJRr8LWXzxf
 3OzNjIztPXJ4GFhC1a4zOBgCJAd8FtojjSSP0rnVWrr5W69m9hXWu6Hgwf44OSvzH3e8F+O9nyQ
 tvTbmg5ScbloUmh6Z/TkIbR/DDGH+wIc1twRd6S5r7eIyQihsKF/fr91358pWRxpSYwkNwJl7r+
 OvGVAvwxdp3ObRklsdU75WKzjUgwIvRROlCbpjJo1wQ+A3Ipo7TDK+7/rp2FxK/F2XK9Brqefw7
 0VQ6dmSTlB6q9C8v9idW38OjGuwXwTT4vKVtIL5xbP0JwO0gV5JN5fE+Y6AnyzGYZEYpj15Hg8J
 SO664/Jj0kYkAsSxkDFOJGyP7hGqZ3FBv2fdrFANOE8LJeZpt89mN0FgDT0rKhUPjQpglZfdXyk
 EcXaCC1ar/7i7fxMfhcUGVw4IwYZjrTmOZHWN8if7CgMnJU51PP3ffdAGuW63m916+ZYYPeMsj6
 GfUgXAssQ99tE3GBPDXmSIqPSVxXQA5OvXRIfej2JfWS3FCXwgR/jha0OrlgM6wJDHQwm/dI23g
 BQlQkt5dIdnIKw4l93Sr4S1HlFC33A/PyQckp0a9kEa9h1cMsKfMHkW0sUnyZRg0olXcDJg=
X-Received: by 2002:a17:907:5c5:b0:c2e:317e:d711 with SMTP id
 a640c23a62f3a-c52624738a9mr515405466b.27.1796591862677; 
 Sun, 06 Dec 2026 13:17:42 -0800 (PST)
Received: from [10.100.0.17] ([102.117.150.74])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c52748bf380sm272405666b.24.2026.12.06.13.17.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 13:17:42 -0800 (PST)
From: Jean-Paul Etienne <fractalclone@gmail.com>
Date: Sun, 06 Dec 2026 22:17:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-rock-pi-4b-v3-3-56f513fdfec6@gmail.com>
References: <20261206-rock-pi-4b-v3-0-56f513fdfec6@gmail.com>
In-Reply-To: <20261206-rock-pi-4b-v3-0-56f513fdfec6@gmail.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Jean-Paul Etienne <fractalclone@gmail.com>
X-Mailer: b4 0.16.0
Subject: [Buildroot] [PATCH v3 3/3] configs/rock4b_defconfig: add support
 for Radxa ROCK-PI 4B board
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add board config to support the Radxa ROCK-PI 4B board
with working WiFi, bluetooth and ethernet.

Signed-off-by: Jean-Paul Etienne <fractalclone@gmail.com>
---
 DEVELOPERS                                         |  2 +
 board/radxa/rock4b/extlinux.conf.in                |  4 +
 board/radxa/rock4b/genimage.cfg                    | 39 ++++++++++
 board/radxa/rock4b/linux.fragment                  |  6 ++
 .../rock4b/overlay/etc/modprobe.d/brcmfmac.conf    |  4 +
 .../rock4b/overlay/etc/network/if-down.d/wpacli    |  1 +
 .../rock4b/overlay/etc/network/if-up.d/wpacli      | 50 ++++++++++++
 board/radxa/rock4b/overlay/etc/network/interfaces  |  9 +++
 board/radxa/rock4b/overlay/etc/wpa_supplicant.conf |  8 ++
 .../overlay/etc/wpa_supplicant/wpa_action.sh       | 20 +++++
 .../patches/linux-headers/linux-headers.hash       |  1 +
 board/radxa/rock4b/patches/linux/linux.hash        |  2 +
 board/radxa/rock4b/patches/uboot/uboot.hash        |  2 +
 board/radxa/rock4b/post-build.sh                   |  5 ++
 board/radxa/rock4b/post-image.sh                   | 19 +++++
 board/radxa/rock4b/readme.txt                      | 91 ++++++++++++++++++++++
 configs/rock4b_defconfig                           | 63 +++++++++++++++
 17 files changed, 326 insertions(+)

diff --git a/DEVELOPERS b/DEVELOPERS
index 3554ff9b12..87176c7c09 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1657,6 +1657,8 @@ N:	Jean Burgat <jeanburgat33@gmail.com>
 F:	package/openfpgaloader/
 
 N:	Jean-Paul Etienne <fractalclone@gmail.com>
+F:	board/radxa/rock4b
+F:	configs/rock4b_defconfig
 F:	package/radxa-firmware
 F:	package/rockchip-rkdeveloptool
 
diff --git a/board/radxa/rock4b/extlinux.conf.in b/board/radxa/rock4b/extlinux.conf.in
new file mode 100644
index 0000000000..c8bf94a50c
--- /dev/null
+++ b/board/radxa/rock4b/extlinux.conf.in
@@ -0,0 +1,4 @@
+label Radxa ROCK-PI 4B Linux
+  kernel /Image
+  devicetree /rk3399-rock-pi-4b.dtb
+  append root=/dev/%MMC_BLOCK% rw rootfstype=ext4 earlycon rootwait
diff --git a/board/radxa/rock4b/genimage.cfg b/board/radxa/rock4b/genimage.cfg
new file mode 100644
index 0000000000..a169ee7ac8
--- /dev/null
+++ b/board/radxa/rock4b/genimage.cfg
@@ -0,0 +1,39 @@
+image boot.vfat {
+	vfat {
+		files = {
+			"Image",
+			"rk3399-rock-pi-4b.dtb",
+			"extlinux"
+		}
+	}
+	size = 64M
+}
+
+image output.img {
+	hdimage {
+	}
+
+	partition u-boot-tpl-spl-dtb {
+		in-partition-table = "no"
+		image = "idbloader.img"
+		offset = 32K
+	}
+
+	partition u-boot-dtb {
+		in-partition-table = "no"
+		image = "u-boot.itb"
+		offset = 8M
+		size = 30M
+	}
+
+	partition boot {
+		partition-type = "0xC"
+		bootable = "true"
+		image = "boot.vfat"
+	}
+
+	partition rootfs {
+		partition-type = 0x83
+		image = "rootfs.ext4"
+	}
+}
diff --git a/board/radxa/rock4b/linux.fragment b/board/radxa/rock4b/linux.fragment
new file mode 100644
index 0000000000..ce4b11de27
--- /dev/null
+++ b/board/radxa/rock4b/linux.fragment
@@ -0,0 +1,6 @@
+#
+# Disable the generic GPIO reset driver as it conflicts with
+# the reset-gpios of sdio bus controlling the wifi chip
+#
+
+# CONFIG_RESET_GPIO is not set
diff --git a/board/radxa/rock4b/overlay/etc/modprobe.d/brcmfmac.conf b/board/radxa/rock4b/overlay/etc/modprobe.d/brcmfmac.conf
new file mode 100644
index 0000000000..c997473bd5
--- /dev/null
+++ b/board/radxa/rock4b/overlay/etc/modprobe.d/brcmfmac.conf
@@ -0,0 +1,4 @@
+# Disable Broadcom Frame Aggregation Feature
+# to fix authentication timeout problem for WiFi
+
+options brcmfmac feature_disable=0x2000
diff --git a/board/radxa/rock4b/overlay/etc/network/if-down.d/wpacli b/board/radxa/rock4b/overlay/etc/network/if-down.d/wpacli
new file mode 120000
index 0000000000..340f3ef9e6
--- /dev/null
+++ b/board/radxa/rock4b/overlay/etc/network/if-down.d/wpacli
@@ -0,0 +1 @@
+../if-up.d/wpacli
\ No newline at end of file
diff --git a/board/radxa/rock4b/overlay/etc/network/if-up.d/wpacli b/board/radxa/rock4b/overlay/etc/network/if-up.d/wpacli
new file mode 100755
index 0000000000..983d84fc1e
--- /dev/null
+++ b/board/radxa/rock4b/overlay/etc/network/if-up.d/wpacli
@@ -0,0 +1,50 @@
+#!/bin/sh
+
+START_TRIES=3
+WPA_CLI_BIN="/usr/sbin/wpa_cli"
+WPA_ACTION_SCRIPT="/etc/wpa_supplicant/wpa_action.sh"
+
+# Run this script only for interfaces which have wpa-conf option
+[ -z "$IF_WPA_CONF" ] && exit 0
+
+if [ -n "$IF_WPA_IFACE" ]; then
+	WPA_IFACE="$IF_WPA_IFACE"
+else
+	WPA_IFACE="$IFACE"
+fi
+
+start_wpa_cli() {
+	count=0
+	while [ $count -lt $START_TRIES ]
+	do
+		[ -n "$(pidof wpa_supplicant)" ] && break
+		count=$((count + 1))
+		sleep 0.5
+	done
+
+	[ $count -eq $START_TRIES ] && return
+
+	sleep 0.5
+	$WPA_CLI_BIN -i "$WPA_IFACE" -a /etc/wpa_supplicant/wpa_action.sh -B
+}
+
+case "$MODE" in
+	start)
+		case "$PHASE" in
+			post-up)
+				start_wpa_cli&
+				;;
+		esac
+		;;
+
+	stop)
+		case "$PHASE" in
+			pre-down)
+				killall -q wpa_cli
+				$WPA_ACTION_SCRIPT "$WPA_IFACE" "DISCONNECTED"
+				;;
+		esac
+		;;
+esac
+
+exit 0
diff --git a/board/radxa/rock4b/overlay/etc/network/interfaces b/board/radxa/rock4b/overlay/etc/network/interfaces
new file mode 100644
index 0000000000..1646408d8f
--- /dev/null
+++ b/board/radxa/rock4b/overlay/etc/network/interfaces
@@ -0,0 +1,9 @@
+auto lo
+iface lo inet loopback
+
+auto eth0
+iface eth0 inet dhcp
+
+auto wlan0
+iface wlan0 inet manual
+wpa-conf /etc/wpa_supplicant.conf
diff --git a/board/radxa/rock4b/overlay/etc/wpa_supplicant.conf b/board/radxa/rock4b/overlay/etc/wpa_supplicant.conf
new file mode 100644
index 0000000000..2c33a8cb94
--- /dev/null
+++ b/board/radxa/rock4b/overlay/etc/wpa_supplicant.conf
@@ -0,0 +1,8 @@
+ctrl_interface=/var/run/wpa_supplicant
+ap_scan=1
+update_config=1
+
+# Allow scanning while disconnected or inactive
+autoscan=exponential:3:120
+# Allow roaming scan
+bgscan="simple:30:-65:300"
diff --git a/board/radxa/rock4b/overlay/etc/wpa_supplicant/wpa_action.sh b/board/radxa/rock4b/overlay/etc/wpa_supplicant/wpa_action.sh
new file mode 100755
index 0000000000..6d45f46e66
--- /dev/null
+++ b/board/radxa/rock4b/overlay/etc/wpa_supplicant/wpa_action.sh
@@ -0,0 +1,20 @@
+#!/bin/sh
+
+INTERFACE=$1
+ACTION=$2
+UDHCPC_PID_FILE="/var/run/udhcpc.$INTERFACE.pid"
+
+kill_udhcpc() {
+	[ -f "$UDHCPC_PID_FILE" ] || return
+	kill "$(cat "$UDHCPC_PID_FILE")" 1>/dev/null 2>&1
+}
+
+if [ "$ACTION" = "CONNECTED" ]
+then
+	kill_udhcpc
+	udhcpc -i "$INTERFACE" -b -R -p "$UDHCPC_PID_FILE"
+elif [ "$ACTION" = "DISCONNECTED" ]
+then
+	kill_udhcpc
+	ifconfig "$INTERFACE" 0.0.0.0
+fi
diff --git a/board/radxa/rock4b/patches/linux-headers/linux-headers.hash b/board/radxa/rock4b/patches/linux-headers/linux-headers.hash
new file mode 120000
index 0000000000..5808d92afe
--- /dev/null
+++ b/board/radxa/rock4b/patches/linux-headers/linux-headers.hash
@@ -0,0 +1 @@
+../linux/linux.hash
\ No newline at end of file
diff --git a/board/radxa/rock4b/patches/linux/linux.hash b/board/radxa/rock4b/patches/linux/linux.hash
new file mode 100644
index 0000000000..f83883b936
--- /dev/null
+++ b/board/radxa/rock4b/patches/linux/linux.hash
@@ -0,0 +1,2 @@
+# From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
+sha256  37f0c5d5c242c1d604e87d48f08795e861a5a85f725b4ca11d0a538f12ff8cff  linux-6.18.8.tar.xz
diff --git a/board/radxa/rock4b/patches/uboot/uboot.hash b/board/radxa/rock4b/patches/uboot/uboot.hash
new file mode 100644
index 0000000000..b6a925ea4e
--- /dev/null
+++ b/board/radxa/rock4b/patches/uboot/uboot.hash
@@ -0,0 +1,2 @@
+# Locally calculated
+sha256  b60d5865cefdbc75da8da4156c56c458e00de75a49b80c1a2e58a96e30ad0d54  u-boot-2026.01.tar.bz2
diff --git a/board/radxa/rock4b/post-build.sh b/board/radxa/rock4b/post-build.sh
new file mode 100755
index 0000000000..3251ec0165
--- /dev/null
+++ b/board/radxa/rock4b/post-build.sh
@@ -0,0 +1,5 @@
+#!/bin/sh
+
+# Append debugfs in fstab if not present
+grep -F -q "debugfs" "$TARGET_DIR"/etc/fstab || \
+	echo "none	/sys/kernel/debug  debugfs  defaults  0  0" >> "$TARGET_DIR"/etc/fstab
diff --git a/board/radxa/rock4b/post-image.sh b/board/radxa/rock4b/post-image.sh
new file mode 100755
index 0000000000..55038e3dd6
--- /dev/null
+++ b/board/radxa/rock4b/post-image.sh
@@ -0,0 +1,19 @@
+#!/bin/sh
+
+# Generate rootfs image for both sdcard and emmc
+
+BOARD_DIR="$(dirname "$0")"
+BLOCK_NAMES="sdcard:mmcblk1p2 emmc:mmcblk0p2"
+
+install -d "$BINARIES_DIR"/extlinux
+
+for b in $BLOCK_NAMES
+do
+	FS_NAME="$(echo "$b" | awk 'BEGIN { FS=":" } { print $1 }')"
+	BLOCK="$(echo "$b" | awk 'BEGIN { FS=":" } { print $2 }')"
+
+	sed "s/%MMC_BLOCK%/$BLOCK/g" "$BOARD_DIR"/extlinux.conf.in > \
+	    "$BINARIES_DIR"/extlinux/extlinux.conf
+	support/scripts/genimage.sh -c "$BOARD_DIR"/genimage.cfg
+	mv "$BINARIES_DIR"/output.img "$BINARIES_DIR/$FS_NAME.img"
+done
diff --git a/board/radxa/rock4b/readme.txt b/board/radxa/rock4b/readme.txt
new file mode 100644
index 0000000000..8f3b23b9d1
--- /dev/null
+++ b/board/radxa/rock4b/readme.txt
@@ -0,0 +1,91 @@
+Intro
+=====
+
+This default configuration will allow you to start experimenting with the
+buildroot environment for the Radxa ROCK 4B. With the current configuration
+it will bring-up the board, and allow access through the serial console or
+via ssh if the board is plugged via ethernet port or has WiFi network configured.
+
+Radxa ROCK 4B link:
+https://radxa.com/products/rock4/4b
+
+Documentation link:
+https://docs.radxa.com/en/rock4/rock4ab-se
+
+GPIO Interface link:
+https://docs.radxa.com/en/rock4/rock4ab-se/hardware-design/hardware-interface?model=ROCK+4B
+
+This configuration uses mainline ATF, U-Boot and kernel.
+
+How to build
+============
+
+    $ make rock4b_defconfig
+    $ make
+
+How to write the SD card
+========================
+
+Once the build process is finished you will have an image called "sdcard.img"
+in the output/images/ directory.
+
+Copy the bootable "sdcard.img" onto an SD card with "dd":
+
+  $ sudo dd if=output/images/sdcard.img of=/dev/sdX
+  $ sudo sync
+
+Insert the micro SD card in your Radxa ROCK 4B and power it up. The console
+is available on UART2 on the GPIO connector, 1500000bps 8N1.
+
+How to flash the board eMMC
+===========================
+
+The build process will also produce an image called "emmc.img" in the
+output/images directory. This image will be used to flash the board
+eMMC using the rkdeveloptool tool found in output/host/bin/
+as follows:
+1) Download the Flash loader binary for the board from the following link:
+   https://github.com/radxa/rkbin/blob/9840e87723eef7c41235b89af8c049c1bcd3d133/bin/rk33/rk3399_loader_spinor_v1.15.114.bin
+
+2) Follow the process given in the following link to start the board in Maskrom
+   https://docs.radxa.com/en/rock4/rock4ab-se/low-level-dev/maskrom/linux?model=Without+onboard+eMMC
+
+3) Once done, use the rkdeveloptool tool load the Flash loader binary onto the board as follows:
+   $ sudo ./output/host/bin/rkdeveloptool db PATH_TO_LOADER/rk3399_loader_spinor_v1.15.114.bin
+
+4) Once done, use the rkdeveloptool tool to flash the emmc.img on the eMMC as follows:
+
+   $ sudo ./output/host/bin/rkdeveloptool wl 0 output/images/emmc.img
+
+5) Once done reboot as follows:
+
+   $ sudo ./output/host/bin/rkdeveloptool rd
+
+
+How to setup WiFi config via console
+=====================================
+Once logged in do the following to setup the WiFi config:
+
+  $ wpa_cli
+
+  This will run the wpa_cli command in interactive mode.
+  Once wpa_cli has started do the following:
+
+  > add_network
+
+  This will create a network entry and will return its index
+  The following commands assumes index 0 is returned
+
+  > set_network 0 ssid "MY_SSID"
+  > set_network 0 psk "MY_PASSPHARSE"
+  > enable_network 0
+  > save_config
+  > quit
+
+  As the configuration include mdns, you can access the board
+  over your local network using the name rock-4b.local,
+  for example:
+
+  $ ping -c 1 rock-4b.local
+  PING rock-4b.local (192.168.1.5) 56(84) bytes of data.
+  64 bytes from 192.168.1.5: icmp_seq=1 ttl=64 time=8.48 ms
diff --git a/configs/rock4b_defconfig b/configs/rock4b_defconfig
new file mode 100644
index 0000000000..918223bcc7
--- /dev/null
+++ b/configs/rock4b_defconfig
@@ -0,0 +1,63 @@
+BR2_aarch64=y
+BR2_cortex_a72_a53=y
+BR2_TOOLCHAIN_EXTERNAL=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_GLIBC_STABLE=y
+BR2_GLOBAL_PATCH_DIR="board/radxa/rock4b/patches"
+BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
+BR2_TARGET_GENERIC_HOSTNAME="rock-4b"
+BR2_TARGET_GENERIC_ISSUE="Welcome to Buildroot for Radxa ROCK-PI 4B"
+BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_MDEV=y
+BR2_ROOTFS_OVERLAY="board/radxa/rock4b/overlay"
+BR2_ROOTFS_POST_BUILD_SCRIPT="board/radxa/rock4b/post-build.sh"
+BR2_ROOTFS_POST_IMAGE_SCRIPT="board/radxa/rock4b/post-image.sh"
+BR2_LINUX_KERNEL=y
+BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.8"
+BR2_LINUX_KERNEL_USE_ARCH_DEFAULT_CONFIG=y
+BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="board/radxa/rock4b/linux.fragment"
+BR2_LINUX_KERNEL_DTS_SUPPORT=y
+BR2_LINUX_KERNEL_INTREE_DTS_NAME="rockchip/rk3399-rock-pi-4b"
+BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y
+BR2_TARGET_ROOTFS_EXT2=y
+BR2_TARGET_ROOTFS_EXT2_4=y
+BR2_TARGET_ROOTFS_EXT2_SIZE="512M"
+BR2_TARGET_ARM_TRUSTED_FIRMWARE=y
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_12_VERSION=y
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_PLATFORM="rk3399"
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_IMAGES=""
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_NEEDS_ARM32_TOOLCHAIN=y
+BR2_TARGET_UBOOT=y
+BR2_TARGET_UBOOT_BUILD_SYSTEM_KCONFIG=y
+BR2_TARGET_UBOOT_CUSTOM_VERSION=y
+BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2026.01"
+BR2_TARGET_UBOOT_BOARD_DEFCONFIG="rock-pi-4-rk3399"
+BR2_TARGET_UBOOT_NEEDS_DTC=y
+BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y
+BR2_TARGET_UBOOT_NEEDS_PYELFTOOLS=y
+BR2_TARGET_UBOOT_NEEDS_OPENSSL=y
+BR2_TARGET_UBOOT_NEEDS_GNUTLS=y
+BR2_TARGET_UBOOT_NEEDS_ATF_BL31=y
+BR2_TARGET_UBOOT_NEEDS_ATF_BL31_ELF=y
+BR2_TARGET_UBOOT_FORMAT_CUSTOM=y
+BR2_TARGET_UBOOT_FORMAT_CUSTOM_NAME="u-boot.itb"
+BR2_TARGET_UBOOT_SPL=y
+BR2_TARGET_UBOOT_SPL_NAME="idbloader.img"
+BR2_PACKAGE_BLUEZ_TOOLS=y
+BR2_PACKAGE_BLUEZ5_UTILS=y
+BR2_PACKAGE_BLUEZ5_UTILS_CLIENT=y
+BR2_PACKAGE_IW=y
+BR2_PACKAGE_MDNSD=y
+BR2_PACKAGE_OPENSSH=y
+BR2_PACKAGE_WIRELESS_REGDB=y
+BR2_PACKAGE_WIRELESS_TOOLS=y
+BR2_PACKAGE_WIRELESS_TOOLS_LIB=y
+BR2_PACKAGE_WPA_SUPPLICANT=y
+BR2_PACKAGE_WPA_SUPPLICANT_CLI=y
+BR2_PACKAGE_WPA_SUPPLICANT_AUTOSCAN=y
+BR2_PACKAGE_RADXA_FIRMWARE=y
+BR2_PACKAGE_RADXA_FIRMWARE_ROCKPI4=y
+BR2_PACKAGE_HOST_DOSFSTOOLS=y
+BR2_PACKAGE_HOST_GENIMAGE=y
+BR2_PACKAGE_HOST_MTOOLS=y
+BR2_PACKAGE_HOST_ROCKCHIP_RKDEVELOPTOOL=y

-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
