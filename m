Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DEC606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 11:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=I+OwQa5L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r0E2pyuN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5B2A840631;
	Sat, 26 Dec 2026 11:36:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Eio1DxcET-xz; Sat, 26 Dec 2026 11:36:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6D9D240680
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798285008;
	b=HhExAXI+8OxzvBAClmCzlzQndF6QBuSUpojTxG4YsXVlb/fRpXshMt6k6rz8+gZmskO4
	 ewBP09MPhz99PguaLYP9zri5Im8P8exaahIijejD6yx2xiHugc9vkWCkg6+aCcNUHlp29
	 FwAh0e8w/L+MH4rNl7U+QRyiENLKL+zpmYDnCboDXs9oOOGO727LM8yfxcH2apyAFjJOF
	 WBRPWiJ356CKVYqqzD9iFB0c4YijgQrIfQXiNWOCSDh52kyjLnkA5r/DxVV2HFObBp5Cl
	 TeN+0rBQ+dolRDCfIq1UcQg5VgtAyLN4pzAdaZy2WPZD3B2J8ecZiVCPGI9uqYZ7tVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285008;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=icahtiHUvDkdMg81Za4+UEf16Ge5ILWvL3VAud2XSgk=;
	b=MpVIMTVbmQAKW+w9TsHr3Je3ecsxKC/AgnEHCtAu2Jr0FeVNF/sSiXZQjwPrYSkjGISz
	 0YOi6b0pKJCNQivY/RhlEKLuqqdZFgpReUQmq5otpuQtVbAn6QPkOjIefJcPdXaP1dXd1
	 fTaUP66rExj4wRXBaPcEaNhN6DZe5WE8fnROTKuDmwcZdcTD8LNfYvjzCrWCtOF+Ugtyk
	 MejY/6S48ux+z6TfBh2NnqNF7RzWXB1BRtILirh6yGjuYVXEPIqzcBcX8UKlfUdP1mDcB
	 4oYvpSjTcZrCwrvZmpKH1SULqw9jFw4sZdLflu0wx1bTESUJycqrRBOp8Zmj2r3BzZg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798285008;
	bh=icahtiHUvDkdMg81Za4+UEf16Ge5ILWvL3VAud2XSgk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I+OwQa5LMPWzNTFKCZ+G/n/Qb9LEXKsYgWgbFQy/Jgw4FYWVyET8xAls6U8EowMpO
	 mH53OzshKxLd9An1rK9frq2qzhcsz2r/bVD5eRdlCIlirz48FsstAMqao+weYGnAKj
	 3AdNmjGMTLN7NC8OBiI7bFSbRksnlGhgWW4U3MzUXhZK6Um3Z5/fvX7P73qVJkKVPd
	 YOyp0R3oaAirXEs+/MY+6x1jUSkNc+YX3xhPdH5c9Eqd9N1EAkZGmTOza97ipnYJm3
	 r3dEn172ang8vFnZl2RucZfkBpaneKPqMIXWPWPAubjr4DaF1VTy10AcaRFHVQ3Z2/
	 ifxxRW4gz73BQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6D9D240680;
	Sat, 26 Dec 2026 11:36:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 974006C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:36:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 88E69400E3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:36:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1cyl1ULQQdcK for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 11:36:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org AFD5740048
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=r0E2pyuN
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AFD5740048
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:36:43 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso36497825e9.3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 03:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798285002; x=1798889802; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PiHduWtkdy/GisPfuVwGbp8DlYi+5m2MzO+x9wkt++w=;
 b=r0E2pyuN0oay3VmJ/yAQxIoirWbXwhk73GEQW+P6h+j9umK4Y7XFWmPGyu9IGoXgDO
 7d+EQ2DsUOzsHJue9i5P+GyH1R71WzztLaIkye5W/PYP9fNAfy0Y5qWHdukSXgyP9/un
 HQl8C8ho2Rfsh1qnBeVgV3w/z/ohiA0Xj3NksU1vwJcaWXB5Cy8DKjdWNvHs23cfIMJ1
 UkAtF39nk3nOrxNvTsYdjyBSnv4dFuHWjIxrVlTWqb1e2ZLM0zO3bVC0eHmasVd631mo
 lQDfxg4cncs4IpmVkrsXhpfg0V79MVXdJbZLHgJfV9rxn1Zs3+eO/zsKhgmtGZK8nafd
 v8zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798285002; x=1798889802;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PiHduWtkdy/GisPfuVwGbp8DlYi+5m2MzO+x9wkt++w=;
 b=tLjk8/GNA/8sYCL3WaC3WXKLokG8UITj49V2QlQWqiyveNHziZxrJMxnIa/Ri6SxET
 HsE5DIvQ6WodPLaG0VgsmDJtVuyxfV6esBLyVj1qm7p+0SfxFUP42w1V7xn8d+XbONtp
 ytEDKbvSwTcE7vbgnGpal8w0GG6HUKE0puV8ZbzOz1AeRQHO3UdDCgLD7Ej/lgJw5WVv
 aRFVcDHET/C7Q+R9+I8ZdNlITBmBm0svXiRxWWapF0M5UdA0QcPM27lsl2a7um5uAwjB
 0ivgu97s7P0TkYCQIr0pwCsgSEy0wQGK6RmuwXuf3VdJma5zgs2my09s18d0YECmYvoF
 tbyg==
X-Gm-Message-State: AB4q+uEICdqL6BJRfb5DyQGOKY/PU6eXoE3TsrD41i2m5lFEnCUFePoD
 tDY1MscVigPTsomY3HBbN4hH35xT38syEKQP5MSMw6Y0giVgcZB7NlVWWHPMZaW6
X-Gm-Gg: AZFdTZdzrXKF7pqKO0dcIrMcGOgqYkJNVOvmkFUgtpWXMyVdL+x5FGI4nfd5pejyeXi
 kGvmBolxeB3HHb4hYaQRgnSGjPcFK/owlCmtOMPV+dukCNdh1KWMRPY4CTALxhBnZUJgQgF9bpx
 IcKW14ibNIF3SHL6dhccIWdM3v984hd8NFmdcX36Yj2XtngzuDHkoC9tw3ABPw5TothyH3c5w7j
 eYu+Avq8UPIxfxDRM9wIgXg/pN8Gee0E095hqgCjRYM8sNyHZGynhb6tP3ZzhkNW1jnbp0QtiA9
 3eNw0EDPHM7cnWQY4l9wZMxRzv0RGAEWL9Y5YF7Ysce0V4brD35kpe6TCvO7TK3uCrpbrNJ3AKN
 MuDXrHEVOcWq2B6PLAUBDI+N1X88iAlt2wMn+vI6ek6SEu4s87nJBNnU5uaA4lxNBU32d9iWYFo
 Xq7PUToxRcYi02qmaYDPXd7vv6J5BGJO907dn9XjuEAX/al7RX0RHVdtWzTkhp2IQZDNQ593TnO
 iDzdY3UZWLab32oco61Qm4NPf/3DhQmQqTUJi3z3U7l99jBiQauzGM12/hq5c/CBSkrATNeoR1f
 lnUagLKFjKa6r9WaEZxJNxzRkiScJlVnof4DmgbNpPaRAvBJcQFjtnwwb0qFGD+/I9PZmq5b
X-Received: by 2002:a05:600c:8b85:b0:4bf:320e:f87 with SMTP id
 5b1f17b1804b1-4bf320e1018mr10548145e9.11.1798285001567; 
 Sat, 26 Dec 2026 03:36:41 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb1056a43sm527951995e9.14.2026.12.26.03.36.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 03:36:41 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Damien Le Moal <dlemoal@kernel.org>,
 Kanak Shilledar <kanak.shilledar@axis.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 12:36:36 +0100
Message-ID: <20261226113637.2904687-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226113637.2904687-1-angelo.compagnucci@gmail.com>
References: <20261102152258.1948796-1-angelo.compagnucci@gmail.com>
 <20261226113637.2904687-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 3/3] configs/sipeed_lichee_rv_dock: set up
 Wi-Fi with wpa_cli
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Wi-Fi network had to be written by hand in wpa_supplicant.conf.

Install wpa_cli and enable the control interface, so that the network
can be added and saved from the board. Update the readme accordingly.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v2 -> v3:
- new patch

 .../overlay/etc/wpa_supplicant.conf             |  9 ++-------
 board/sipeed/lichee_rv_dock/readme.txt          | 17 +++++++++++++++--
 configs/sipeed_lichee_rv_dock_defconfig         |  1 +
 3 files changed, 18 insertions(+), 9 deletions(-)

diff --git a/board/sipeed/lichee_rv_dock/overlay/etc/wpa_supplicant.conf b/board/sipeed/lichee_rv_dock/overlay/etc/wpa_supplicant.conf
index b43292b0a7..dd9eb8ea7f 100644
--- a/board/sipeed/lichee_rv_dock/overlay/etc/wpa_supplicant.conf
+++ b/board/sipeed/lichee_rv_dock/overlay/etc/wpa_supplicant.conf
@@ -1,8 +1,3 @@
+ctrl_interface=/var/run/wpa_supplicant
+update_config=1
 ap_scan=1
-
-network={
-        ssid="YOURSSID"
-        scan_ssid=1
-        key_mgmt=WPA-PSK
-        psk="YOURPASSWD"
-}
diff --git a/board/sipeed/lichee_rv_dock/readme.txt b/board/sipeed/lichee_rv_dock/readme.txt
index 048ba64d26..b0c3d1149b 100644
--- a/board/sipeed/lichee_rv_dock/readme.txt
+++ b/board/sipeed/lichee_rv_dock/readme.txt
@@ -16,12 +16,25 @@ $ make
 Wifi
 ==========
 
-Edit board/sipeed/lichee_rv_dock/overlay/etc/wpa_supplicant.conf or
-/etc/wpa_supplicant.conf once connected to the board:
+Once connected to the board, add your network with wpa_cli:
+
+  # wpa_cli -i wlan0
+  > add_network
+  0
+  > set_network 0 ssid "YOURSSID"
+  > set_network 0 psk "YOURPASSWD"
+  > enable_network 0
+  > save_config
+  > quit
 
 * Replace YOURSSID with your AP ssid
 * Replace YOURPASSWD with your AP password
 
+The network is saved in /etc/wpa_supplicant.conf, and the board connects
+to it at every boot. To check the connection:
+
+  # wpa_cli -i wlan0 status
+
 Bluetooth
 ==========
 
diff --git a/configs/sipeed_lichee_rv_dock_defconfig b/configs/sipeed_lichee_rv_dock_defconfig
index c82d27888f..40f246d1ef 100644
--- a/configs/sipeed_lichee_rv_dock_defconfig
+++ b/configs/sipeed_lichee_rv_dock_defconfig
@@ -23,6 +23,7 @@ BR2_PACKAGE_BLUEZ5_UTILS=y
 BR2_PACKAGE_BLUEZ5_UTILS_CLIENT=y
 BR2_PACKAGE_WPA_SUPPLICANT=y
 BR2_PACKAGE_WPA_SUPPLICANT_AUTOSCAN=y
+BR2_PACKAGE_WPA_SUPPLICANT_CLI=y
 BR2_TARGET_ROOTFS_EXT2=y
 BR2_TARGET_ROOTFS_EXT2_4=y
 # BR2_TARGET_ROOTFS_TAR is not set
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
