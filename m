Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C429A606A32D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 19:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DaIZNGag;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8YzknXj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 98E6060AB0;
	Tue,  8 Dec 2026 19:34:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v9SNmW4r095R; Tue,  8 Dec 2026 19:34:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 85E8160AC7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796758469;
	b=XiwhN6R834mKSsdBs/NGURJQKT/FUzBEvmGP8DLdo56aswq7LlLfpX9kbFuL5/SsHAAP
	 Vqe91+zIHZT+31jY+RlUl3H1sLnf4xMIhOd1e1zJi0zsexWalm2ifFlhb72uNlA31mE3W
	 /kBhAv/Uyd5sKVVv3gsutuUXsICgu878p7a5I9ufZNvWzqWxzMbIRNluAC80VOJSSH+VU
	 KwVCrAuqyMNs1skJZlAf+GZiZmu1TCfhwI3Er3N+OKvqci2b+Yy+nTCoX2yIIpkvzIu5J
	 IUBa58VpX9PjUKopv1viGWB2vhmDRRkD4BzqguaocZ6Fe4sFmRCtdNuin9Eu0sOG55A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796758469;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:MIME-Version:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=65YhIy/hb/zuFDdloC6ikfMXGwgv/KSSbXHAysCYtsU=;
	b=ahy3lfdDvGPayYA640p2tj2A1DJf/Mu7FsG7MUmXRMDpPVhoAd3+O4V5MlrefoV0kOFo
	 bSkvTwgQq2An6kqe+WxpQ2u5059DUCYEILGsQXh9vRKCv6lZoBf+3uc/orMVJHT/DdOGN
	 9tfYcfVWeHiqTbRBF9quykYbR+naHgVUKMZGdWahgBQX2lqXmWcP7w2t/a/BU537/DYEi
	 E/pWlQG4L3m3cJqcuRqJMQnqiGj3WZPyHXbZgqSUDng/rvsUxnhgIY31ZSCL597nFdPZi
	 UWoNOJcoohVh/pNYqWDfNhJMzHKyCUQxFipNR+CW4zgI7IbvkVgKuSDYqSUOz3Rmq+A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796758469;
	bh=65YhIy/hb/zuFDdloC6ikfMXGwgv/KSSbXHAysCYtsU=;
	h=From:Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DaIZNGagvjJOEeThb1L9cStXzjlFfLRBXkXbX5tjN/d9wEyZIxigEk+kLd5nq/nqh
	 UIi4Vgm3f4zg3wV9hpAjAP6/3BCsBHO9nxO3/dLfLwQMZ+ercgqWmQND/m9Fs/SL98
	 StP0mwGf/RBXYOkk8LthO5+IRfWyZ/ot8f8e6lXBrcls0S8CJTRZn5w9okE7mJxNFo
	 OI7IP+JowmdHfAVaYZH0lc+n/qz53UsofMd9rsIfauoLBwtoLHB9SLgv4YGy7oO/Tw
	 lNiQOBpXVHuU2G9gHUwWN1zfDwhapi5ulVPzaeseZfAiHpRSDMnenpTPOhYERspn30
	 AtnZE68Sav/GA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 85E8160AC7;
	Tue,  8 Dec 2026 19:34:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CCE8E2FF
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 19:34:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B314E4005E
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 19:34:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8CMNDVcOVVRT for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 19:34:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 945F1400B3
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=fractalclone@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=f8YzknXj
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 945F1400B3
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 19:34:24 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c5552e47aaaso12752166b.0
 for <buildroot@buildroot.org>; Tue, 08 Dec 2026 11:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796758462; x=1797363262; darn=buildroot.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bYWhguyo3vEJM3GKvpFxbFU2Ld1LuHIBuU/jLLXAQqs=;
 b=f8YzknXj9n9SkNlbCg9x6Us/RuhQlFf9LFWsc0T+8dt9+fEUHzYpza69lOsPev4JEH
 YpvYuXFUafbfl3eI7UP3w3j97ihXu5VcoJ8ZG61o8i7GtfwZtw6z2XpkC+XmNGSudOc+
 bnPpqivOGi6xsMoVTwvuP16bDB4LS0lfG+Mz/UkwSP2SIgEosOxhCZXRYRYxojOkY6lc
 Kloy1KpDjE/LlygP8ojdGF7fT6U3pp2gzoQMD71biAefRtpjRTfETcb8y/M1BvHLgJc4
 zuxlKe2THsssUMwGSOh9qbGVhWNCIRXv/SEAuk5H4WvSjBM3nKbXPFXcrvTg39xUkVgN
 EFTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796758462; x=1797363262;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bYWhguyo3vEJM3GKvpFxbFU2Ld1LuHIBuU/jLLXAQqs=;
 b=wkmLzmWAvDDmlVBHKkB8zx53ZqTg2Frhv1SUw2XumzoOoh/LuIeSr3whxoaZc+UiFT
 UJDM/13Eaqgd9pNCvJDozuYLniR9NV9G/u11d7d0B/wqkv3B1up2Eb7rFekuOCdbVAiE
 92j1zeCK5CWlHrFjpMMnQr8tqjgLJPX2TWdX5OXU+ItvFIH0gKR7JI11BNSUq7VqODA4
 n5Ffz5jxb3p3tGBl91HklMVztj0ExvUWnHqJlfgCCyi06PlVZdQ2EteG/nhNL7/lV173
 MIrVt6+5t8JqmESegX17kI2Mm7z5Htb28AzJc7VvjJrKObHH0kUNCctjd5VjlZnTclJ4
 oMmw==
X-Gm-Message-State: APuU4Z+LBRsZPRwG8SMhYG0T/8wvbq1ll7CjO2DdmCEQDDZw2YGtYl1w
 n2gugbs7DsPx/37RCZpBEMFRlZyevOTSXnmz+GRMYyOobQJ7WnqY7jIX
X-Gm-Gg: AZFdTZdE8ig18DOzQl0TjDtixZ9R7Lqw+YgUNOmF72D7TY47hkxaw5C4eshUw2J96lQ
 KTy4kBMAGdmX+rOuuN6BSZ/1PJXuNgiHdzN6x9ZZj+RzQcnAwGA+BA4ffOZCEavkg08P/iemLlK
 8y/ihiCGYdTM7AMyHL9gFXcHOmg/RJ81JJHd8ryoMbzzAJatdupAARN+Yw4s685AZtGWu8YFIzl
 bPeV1zdZzdUI+9zpWXikW9n0m2M1i2vlspX1Mnye9vbJhz4QMxQWa+/ynuGGmlaJqgPXc7+ofjX
 86Pyktyo/2NWyoFBaPEc6H6qORrY4V4YxF2iGpMeICTHFNCNZdQ8/lJA2xKgKNaOeoEjD//wJbs
 6mx/sDI7/t82ci3v2Ah1KuIWiFvy/JU3WP+nxG0J/Nw+6lLP66DvBIUJJiW0jFO7pbdXL/ubE5B
 CHxf2mBIa5GRkCH2cxf3qRbvR47b11gFtnv1xI+Ck3Sn+f+DLwj7RFrXJfCBbQUjMWe37spmRco
 xBumpiYCPIc6AQlosMQ4VPc3sr9gkUvpY/QSHd+iCx4h/mhPkEUNl9u9xOC8Pi+tDnC7KbJvHYq
 4jYXh83mXC2KOosu1nDeaPVOxCjfXmv10dLqxgK3PC6qCwNYZ2zmyiom2826I2vyOPGWfjY=
X-Received: by 2002:a17:907:6096:b0:c2e:6a4f:a88b with SMTP id
 a640c23a62f3a-c55957a7184mr55307366b.0.1796758462213; 
 Tue, 08 Dec 2026 11:34:22 -0800 (PST)
Received: from [10.100.0.17] ([102.117.153.51])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c559798251csm7256866b.9.2026.12.08.11.34.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 11:34:21 -0800 (PST)
From: Jean-Paul Etienne <fractalclone@gmail.com>
Date: Tue, 08 Dec 2026 20:34:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-rock-pi-4b-v5-1-d7b535efcf14@gmail.com>
References: <20261208-rock-pi-4b-v5-0-d7b535efcf14@gmail.com>
In-Reply-To: <20261208-rock-pi-4b-v5-0-d7b535efcf14@gmail.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Jean-Paul Etienne <fractalclone@gmail.com>
X-Mailer: b4 0.16.0
Subject: [Buildroot] [PATCH v5 1/3] package/rockchip-rkdeveloptool: new host
 package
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rkdeveloptool is an open-source command-line tool
used to communicate with Rockchip devices over USB
for flashing firmware, reading and writing flash storage
and debugging.

Signed-off-by: Jean-Paul Etienne <fractalclone@gmail.com>

---
Changes v4 -> v5:
  - Config.in.host: fix depends on to BR2_HOST_GCC_AT_LEAST_4_9 (suggested by Angelo)

Changes in v4:
  - rockchip-rkdeveloptool.mk: use the github helper (suggested by Angelo)
  - rockchip-rkdeveloptool.mk: update license to GPL-2.0+ (suggested by Angelo)
  - rockchip-rkdeveloptool.mk: explain reason for use of autoconf (suggested by Angelo)
  - rockchip-rkdeveloptool.hash: change tar.gz name and hash following use of github helper
  - DEVELOPERS: add trailing slash to package/rockchip-rkdeveloptool (suggested by Angelo)
  - Config.in.host: reword help text (suggested by Angelo)
  - Config.in.host: add host gcc >= 4.9 dependency for host-libusb (suggested by Angelo)
---
 DEVELOPERS                                             |  3 +++
 package/Config.in.host                                 |  1 +
 package/rockchip-rkdeveloptool/Config.in.host          | 12 ++++++++++++
 .../rockchip-rkdeveloptool/rockchip-rkdeveloptool.hash |  5 +++++
 .../rockchip-rkdeveloptool/rockchip-rkdeveloptool.mk   | 18 ++++++++++++++++++
 5 files changed, 39 insertions(+)

diff --git a/DEVELOPERS b/DEVELOPERS
index d661b038a5..82966ed365 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1656,6 +1656,9 @@ F:	configs/orangepi_pc2_defconfig
 N:	Jean Burgat <jeanburgat33@gmail.com>
 F:	package/openfpgaloader/
 
+N:	Jean-Paul Etienne <fractalclone@gmail.com>
+F:	package/rockchip-rkdeveloptool/
+
 N:	Jens Kleintje <scooby22@web.de>
 F:	package/gcnano-binaries/
 
diff --git a/package/Config.in.host b/package/Config.in.host
index 595caf9e7f..9b4b6172db 100644
--- a/package/Config.in.host
+++ b/package/Config.in.host
@@ -105,6 +105,7 @@ menu "Host utilities"
 	source "package/raspberrypi-usbboot/Config.in.host"
 	source "package/rauc/Config.in.host"
 	source "package/riscv-isa-sim/Config.in.host"
+	source "package/rockchip-rkdeveloptool/Config.in.host"
 	source "package/runc/Config.in.host"
 	source "package/rustc/Config.in.host"
 	source "package/s6-rc/Config.in.host"
diff --git a/package/rockchip-rkdeveloptool/Config.in.host b/package/rockchip-rkdeveloptool/Config.in.host
new file mode 100644
index 0000000000..6c53cbd40e
--- /dev/null
+++ b/package/rockchip-rkdeveloptool/Config.in.host
@@ -0,0 +1,12 @@
+config BR2_PACKAGE_HOST_ROCKCHIP_RKDEVELOPTOOL
+	bool "host rockchip-rkdeveloptool"
+	depends on BR2_HOST_GCC_AT_LEAST_4_9 # host-libusb
+	help
+	  Command-line utility to communicate with
+	  Rockchip devices over USB for flashing firmware,
+	  reading and writing flash storage, and debugging.
+
+	  https://github.com/rockchip-linux/rkdeveloptool
+
+comment "host rockchip-rkdeveloptool needs a toolchain w/ host gcc >= 4.9"
+	depends on !BR2_HOST_GCC_AT_LEAST_4_9
diff --git a/package/rockchip-rkdeveloptool/rockchip-rkdeveloptool.hash b/package/rockchip-rkdeveloptool/rockchip-rkdeveloptool.hash
new file mode 100644
index 0000000000..4998e17239
--- /dev/null
+++ b/package/rockchip-rkdeveloptool/rockchip-rkdeveloptool.hash
@@ -0,0 +1,5 @@
+# Locally computed
+sha256  389ba41af6986c16f1eeebdc1febcb0bf4b8acb7abd694d3d652e78504215843  rockchip-rkdeveloptool-304f073752fd25c854e1bcf05d8e7f925b1f4e14.tar.gz
+
+# License file
+sha256  1be990a929b50ca91d815cea1cd3cebb5c49e86076ade82b1103f2b9cd71a3af  license.txt
diff --git a/package/rockchip-rkdeveloptool/rockchip-rkdeveloptool.mk b/package/rockchip-rkdeveloptool/rockchip-rkdeveloptool.mk
new file mode 100644
index 0000000000..6a63e67eaf
--- /dev/null
+++ b/package/rockchip-rkdeveloptool/rockchip-rkdeveloptool.mk
@@ -0,0 +1,18 @@
+################################################################################
+#
+# rockchip-rkdeveloptool
+#
+################################################################################
+
+ROCKCHIP_RKDEVELOPTOOL_VERSION = 304f073752fd25c854e1bcf05d8e7f925b1f4e14
+ROCKCHIP_RKDEVELOPTOOL_SITE = $(call github,rockchip-linux,rkdeveloptool,$(ROCKCHIP_RKDEVELOPTOOL_VERSION))
+ROCKCHIP_RKDEVELOPTOOL_LICENSE = GPL-2.0+
+ROCKCHIP_RKDEVELOPTOOL_LICENSE_FILES = license.txt
+
+HOST_ROCKCHIP_RKDEVELOPTOOL_DEPENDENCIES = host-libusb host-pkgconf
+
+# Compilation requires to run autoreconf first
+# to generate configure file and build files.
+HOST_ROCKCHIP_RKDEVELOPTOOL_AUTORECONF = YES
+
+$(eval $(host-autotools-package))

-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
