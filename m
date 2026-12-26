Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7F1606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Igg10FGB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oyQn7Ovy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5B28260600;
	Sat, 26 Dec 2026 18:23:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vyuaNcoYaSpl; Sat, 26 Dec 2026 18:23:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4440260617
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798309433;
	b=FBZQWGBrH3Kfz+rHj2VVpuJ6YsNC5wjw1hCZZ63gpvrNyTqIwUL2KoQIiZYOAEiN8EOR
	 S1EQFN07LnzyWbpNQf/OH/Ymo6EH3qeZPRISXnxnAf9gMvQhqUDweKLbqa+qRsbV8LlVo
	 H6ZqFMGeuXcj/++1dHsp90FhlIGz5vUkOuBch2YWTKQkFVsXF9yzmVSnqkevnTxBq+pwI
	 +evz6DTR124gtkS/NXmf57Kqhz6aHy0FYOvDlFruJyIEdhA8eRgyexlfOkTQsG47GYzX8
	 U05boT/AMVHtUJqwnOxUcmN9c/T5AKFT/XOvkeTWm0S5y1o6N7BFehhjEfiOOStXyvg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309433;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=XDc9KSUJfOzY0QKq8NzwzMBmZgAfjPLJxH+8koIdHGw=;
	b=d3ouxzOHkXqwqOXF+dL4BJH+wzMYfMDVyZCjOuoUG/Q6SAYWLXQcjpHEoTPKjuOcHeK0
	 5H+LbD69JBft4U7cezezX1YXywmG9lGyzCpLagaaa8boS0sIzj49WCaIMO4XbS8U2Q219
	 rAfq91wYyf8YtsPw9SAp/dr2GWPQe5jtNrF2aSbbf8qR4iTTLZpUDfkOjhIh/+h0V8x/7
	 bq/6pz6Z66pkpyNLsseNxFBIbb34XcHOqwpH8xgY/aHYhMm9hmKfzWk78aQiMC0akYO8I
	 DMvyreLwMtOVMdV5sJLlbYSZW+V9LA+Nf1blt2hwSlKFLL7UOV6kV93mHVYvRLQjezg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798309433;
	bh=XDc9KSUJfOzY0QKq8NzwzMBmZgAfjPLJxH+8koIdHGw=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=Igg10FGBC+OoBhdYEy/80dPuu1hEkBkxew98PwYT4/80HIPC19PFPCQz4HNpS5HL3
	 IP6f67zcLkan+r2nqQzVEdPi3V7DkhnPx45PVMHd+2x1h/AWbHMUCIoqUD6PcIqTk/
	 NkC9MucNmi6sw2LLPYz1eDlxadbXJDenhTjZ+msX1eEXvkFHykq7R26CV7Bwrge7lT
	 jebQHSAvHxiX227nZFY7UnYJE+MUN65JrrxZ1WY2PFDjd1NtejXgDEPv9RoIuch36w
	 Vo3tkQ7Bf6KSor0aEPbumo+QFo06fDvHcmqbQfbjhYshosRVbaVl/cOe7R+StNQiUa
	 l6yMaHXA0jC/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4440260617;
	Sat, 26 Dec 2026 18:23:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D11722F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C1C6F80BF3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TfJjXn70AIj3 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:23:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 865C980BED
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=oyQn7Ovy
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 865C980BED
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:50 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4f156d4b91cso805138f8f.3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798309428; x=1798914228; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D5/RfN8jfHpK/ffXFBrFddC2H7Ug9JPjtu5uiH/pgYo=;
 b=oyQn7OvynJpCm/KZSLQAcD1Oa0QpPmKXt1wLKOUt+n9ypmkD6eupRxGDPx7n/34ADr
 ifMovTHIsKqlJKS7Vx6RRIPeSiK1gA+ZyuzhK6DJQcJvi2Jd34dTIbT1obcYnyAinVqN
 hRRpL/Dbn3G0bOH41SdwT3klwffmvjStJjRF80rnYnLoCLq1DlhFQBsBzqbGd/6FvDaf
 rC80og8Hd+2giATa3F19XEz8UR0549L2ELu7z4UI46KzQUiz/XrVlDn/X7GJOmY720ac
 8Y6fZbxH9oL/AwB+DucqE++qqMbio4kVTnpj7O0SWz49vvoi+L53DzvVB/IJeD3qauvU
 gd9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798309428; x=1798914228;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=D5/RfN8jfHpK/ffXFBrFddC2H7Ug9JPjtu5uiH/pgYo=;
 b=DjktgCqNCQyhwqmmcvmUjsXyiCMN7XMZwZbQDfZO3gD4h32fBWFrUuP+Isy8AGC1+F
 xABfdcXPhxyZq1ZdnRxie2oOqFiHMnY+U5ysifRgLRpcr9JXN22gVTvZpWpp2n2KbSNt
 ZGnJDeW+zvqBLZLv4vNJdh5SyJidzYfKbw8ItKy4QyxTGiSq3h3JirHsKXtVIAR+IcPr
 EFSgJfVbSkvCCrAhBFn80I8twbx0K+Q7xT4DYCciyLlGk//f6LEq1NXzDW+U9EoVPUdP
 U/DiQ0cvKZEeSR7xxMpzqwtkj8H2ePQCRU8ysxr4fOZHK4fSP92+M10liEaXZvcNmPME
 qFDQ==
X-Gm-Message-State: AB4q+uFAUHW9ZhKe+a6jHGORpB0NGD7O8xsGJNhKLeu1o714QusOvleC
 jL4Fiq4bPp/AVLZit1nIPD1GJlgtUnL7WLvbG9j3KM7/D8AUmmkal6TO5/LvwKfG
X-Gm-Gg: AZFdTZcaxoXB7lORZxdgzGfqnlA+WolWIJAN74iDrAH7GHSEzJ5BJ+e8cSgH1X+Ii8q
 lPQkrumsPag1V8Q1ZVus2zmRBeuAhMhM4Fzogqa24VViQ+yGTkcYeqjHVllVLdYqy7C62iiAy/W
 rNjrs2R2a4czWDMWhcyoOHm+KHjz2Tg/dFLfRQUeSj8l0nnXP/qxDYsrOc+U3CqSC5v+EhXMxpR
 qWYLDq1eJSesvyzkghmdk7ebzF9zY92bE/HFDE7beCq7xb3u740Vh/HhXs5bwqN+dRLQbEpo7tr
 YP7OyRgJghjwHwzeG7kJMKR0V9CLl8obiqx5G7FoSYALa7/zdlK6eSGSfSKy1tVlZ2g/GsOGqLz
 MRmUJkjbYkSkXgz9SVFFUjy0raGaTMoy9rDzFggSe4HxClsujqSJXXvw//h6dEctgQsPh8T64ji
 KxhCZCfGW+Qs5bPp3eMOlirW1FFKVdhvKH/xaE4cHwjDglfNzhWUShYZe4W8TAv/LIaOt1BdOHJ
 kM/xZlfR5LFNeG4Sm75Bm2t8mO2FQ3jAbbra6cF5Dvdf21CjcNICsLbYW8rTZMlFBPvREjkJQr8
 Z8n+6rnT4g+w0rsdcy2lDriZxxNKt33T+RU6QsptuaalWPs2TvT83jTjmvX+ORN4oh4i//4r
X-Received: by 2002:a05:6000:41d1:b0:4ef:df7b:223e with SMTP id
 ffacd0b85a97d-4f00e1d6275mr25221981f8f.48.1798309428059; 
 Sat, 26 Dec 2026 10:23:48 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm47872303f8f.30.2026.12.26.10.23.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 10:23:47 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 19:23:18 +0100
Message-ID: <20261226182332.679010-5-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 05/19] configs/mangopi_mq1rdw2: use common
 Wi-Fi setup
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Sergey Matyukevich <geomatsi@gmail.com>, Lubomir Rintel <lkundrak@v3.sk>,
 Julien Olivain <ju.o@free.fr>, Kanak Shilledar <kanakshilledar@gmail.com>,
 Jan Kraval <jan.kraval@gmail.com>, Kanak Shilledar <kanak.shilledar@axis.com>,
 Damien Le Moal <dlemoal@kernel.org>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fabio Estevam <festevam@gmail.com>, Bert Outtier <outtierbert@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the common Wi-Fi setup described in the manual. The network is now
added on the board with wpa_cli, there is no file to edit before the
build.

Wait for wlan0, as its driver is a module and can be late. Add
net.ifnames=0 to the kernel command line, so that eudev does not rename
wlan0.

Remove BR2_SYSTEM_DHCP="eth0": it had no effect, as the overlay replaced
the generated file.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- none

Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

Not run on the real board, a test is welcome.

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226163840.397707-6-angelo.compagnucci@gmail.com/

 board/mangopi/mq1rdw2/readme.txt                          | 7 +++----
 .../mq1rdw2/rootfs_overlay/boot/extlinux/extlinux.conf    | 2 +-
 .../mangopi/mq1rdw2/rootfs_overlay/etc/network/interfaces | 6 ------
 .../mq1rdw2/rootfs_overlay/etc/wpa_supplicant.conf        | 8 --------
 configs/mangopi_mq1rdw2_defconfig                         | 2 +-
 5 files changed, 5 insertions(+), 20 deletions(-)
 delete mode 100644 board/mangopi/mq1rdw2/rootfs_overlay/etc/network/interfaces
 delete mode 100644 board/mangopi/mq1rdw2/rootfs_overlay/etc/wpa_supplicant.conf

diff --git a/board/mangopi/mq1rdw2/readme.txt b/board/mangopi/mq1rdw2/readme.txt
index fd37f63154..4b31bcc73b 100644
--- a/board/mangopi/mq1rdw2/readme.txt
+++ b/board/mangopi/mq1rdw2/readme.txt
@@ -26,11 +26,10 @@ $ make
 Wifi
 ==========
 
-Edit board/mangopi/mq1rdw2/overlay/etc/wpa_supplicant.conf or
-/etc/wpa_supplicant.conf once connected to the board:
+The Wi-Fi interface is wlan0. To connect it to your network, see "Wi-Fi
+support" in the Buildroot manual:
 
-* Replace YOURSSID with your AP ssid
-* Replace YOURPASSWD with your AP password
+  https://buildroot.org/downloads/manual/manual.html#board-support-wifi
 
 How to write the SD card
 ========================
diff --git a/board/mangopi/mq1rdw2/rootfs_overlay/boot/extlinux/extlinux.conf b/board/mangopi/mq1rdw2/rootfs_overlay/boot/extlinux/extlinux.conf
index c190ff7659..5c00cb4136 100644
--- a/board/mangopi/mq1rdw2/rootfs_overlay/boot/extlinux/extlinux.conf
+++ b/board/mangopi/mq1rdw2/rootfs_overlay/boot/extlinux/extlinux.conf
@@ -1,4 +1,4 @@
 label MANGOPI-MQ1RDW2
     kernel /boot/zImage
     devicetree /boot/sun8i-t113s-mangopi-mq-r-t113.dtb
-    append console=ttyS3,115200 root=/dev/mmcblk0p1 rootwait panic=10 ${extra}
+    append console=ttyS3,115200 root=/dev/mmcblk0p1 rootwait panic=10 net.ifnames=0 ${extra}
diff --git a/board/mangopi/mq1rdw2/rootfs_overlay/etc/network/interfaces b/board/mangopi/mq1rdw2/rootfs_overlay/etc/network/interfaces
deleted file mode 100644
index 89e7d74aff..0000000000
--- a/board/mangopi/mq1rdw2/rootfs_overlay/etc/network/interfaces
+++ /dev/null
@@ -1,6 +0,0 @@
-auto lo
-iface lo inet loopback
-
-auto wlan0
-iface wlan0 inet dhcp
-wpa-conf /etc/wpa_supplicant.conf
diff --git a/board/mangopi/mq1rdw2/rootfs_overlay/etc/wpa_supplicant.conf b/board/mangopi/mq1rdw2/rootfs_overlay/etc/wpa_supplicant.conf
deleted file mode 100644
index b43292b0a7..0000000000
--- a/board/mangopi/mq1rdw2/rootfs_overlay/etc/wpa_supplicant.conf
+++ /dev/null
@@ -1,8 +0,0 @@
-ap_scan=1
-
-network={
-        ssid="YOURSSID"
-        scan_ssid=1
-        key_mgmt=WPA-PSK
-        psk="YOURPASSWD"
-}
diff --git a/configs/mangopi_mq1rdw2_defconfig b/configs/mangopi_mq1rdw2_defconfig
index 469a45b967..2303786579 100644
--- a/configs/mangopi_mq1rdw2_defconfig
+++ b/configs/mangopi_mq1rdw2_defconfig
@@ -8,7 +8,7 @@ BR2_TARGET_GENERIC_HOSTNAME="mangopi-mq1rdw2"
 BR2_TARGET_GENERIC_ISSUE="Welcome to MangoPI MQ1RDW2"
 BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_EUDEV=y
 BR2_TARGET_GENERIC_GETTY_PORT="ttyS3"
-BR2_SYSTEM_DHCP="eth0"
+BR2_SYSTEM_DHCP_WIFI="wlan0"
 BR2_ROOTFS_OVERLAY="board/mangopi/mq1rdw2/rootfs_overlay"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c board/mangopi/mq1rdw2/genimage.cfg"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
