Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07FBB606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 21:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LtAPBNYK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RETRlyp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D65EF60673;
	Sun,  6 Dec 2026 21:17:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FoIdDKetHc4p; Sun,  6 Dec 2026 21:17:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D6E746067E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796591867;
	b=Cc0ikZvdSo1hAoKDexDdbZUSyb7msIEhprS0yU+/QFbRckcmp7DFIT0lN7KZgT9D6HiD
	 A+y2aced1cbAYUJ2KSPdfADslkKlkr7es/c32oDO/OOZ1oyvfMnO1Qt0GbSc4owSvZNGg
	 NIrJNpUzKUeEJt9i8iTL1IJUNjJnLc7EoQLPg/PLYfT0+0QnbNRDfSmU32zTRKmvxPKHs
	 hl6iuDRMyUJHtJ+CbXGT2zCVdvrUCzq3ssXh9gCjpynNh4MXnvcxhmuuoxi/FJtbT6iW+
	 3P9S7pvrpfPkMjR3ZOZnKj6WnCuh64WJsbNxLqxzR5dAe8TRfz2rwsMMGHRyAqn6gDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796591867;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:MIME-Version:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Qug0BrKH/v7Bo0Ik8DLNk/m+HuhHy4393njiGwxb+vg=;
	b=hH++ttmdZj3BZi0bN3bzxV71mybgc3iR6Wn/eS18+/5ZkcAjYHq/h6XFk/rONlkdgCHS
	 7v4FWmDeMH5jT/WXAMy8CFH+XKSu7HBTSUitLfqvYnelHWNpwzksXkhks6LAVypA5TWeS
	 LTM4KuodnJ7NrYca3dOII/nrxOjgIpj/SX2d0yH5yQtw6eSe+mPwuZq2B1aOj55+mysQS
	 zm819WZzsj6EIYcaTUvb3YK6SG4rYC9APWJ/B3hVciykqLxCcYs/uU0FzkOFlmR/7ZkUM
	 iyovULnxYKmVhyHU6cAXKU2UQnFxPoOZafM5qRd6A5QO5s9zu52/1B2Suu6X8IZJPcg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RETRlyp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796591866;
	bh=Qug0BrKH/v7Bo0Ik8DLNk/m+HuhHy4393njiGwxb+vg=;
	h=From:Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LtAPBNYK2D6ZLRgKl4/PmfXfq0+afxHIm/n7N2zO7x7llUzhOEByzWdFIdYxuDko0
	 0e9mDTvRRI0XOCFj8/ScGxm2ai7FJAaMxXJGFMJL3veIVllptp4VtATUfa432qcOCR
	 ia3Yg4GMPpvxJE+3yrA8JUPU/mcld5RP7WX19HMpo236RNVdyD5vgZKOOgQIxwsZmC
	 Tut/6RRf9SCK0jr2wL6erOJx35tTsZDLhM0gY7hp5wOuSUoRExe1rdleR1h1X1LgT2
	 kXWBdgEvbgHydPAUGC9AeIc/gJepUYP4hFf1FsQZlb9Sm9LN+1XPxSq3OPoXxY3h54
	 FmvlQYUj13OfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D6E746067E;
	Sun,  6 Dec 2026 21:17:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B458731F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:17:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A60E560673
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:17:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lBlb7nKZMrIF for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 21:17:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 544B66060C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62e; helo=mail-ej1-x62e.google.com;
 envelope-from=fractalclone@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=0RETRlyp
Received: from mail-ej1-x62e.google.com (mail-ej1-x62e.google.com
 [IPv6:2a00:1450:4864:20::62e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 544B66060C
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:17:42 +0000 (UTC)
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c54840de9ddso187787866b.1
 for <buildroot@buildroot.org>; Sun, 06 Dec 2026 13:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796591861; x=1797196661; darn=buildroot.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QN0UMGPxS7Z6g29hWell2y0nq/AWjjXIzeTj/7+iEBY=;
 b=0RETRlypiiTBCEIU/NcVUlEfGHmca8JezmcMkvnz7/YeVmADDyHuJEvb4DE772NNXR
 RlfpS9F2yFYuQp0svE6e0lHFjdW3K+QdmBGt0rhCXi6KFhiOdwApaHw/jAqOdZ1CIyHW
 TAzbTpMa0AxZ749RxMLZS0yGwRsIQlXMBc/o9XrvWuaIegfcLpylYzmLEEookllS17mb
 FBb5N5v/f2dB5zXQM1AHdmnkfDBhC5fgmzGc1owHf5EHnLr+fSbs4ZuyJovtWR/fqlfX
 ASzgZREhlKzOA4+Fs9r9HN8bWVi61mvjBKLfRdAmc4wC9SCpf1/pck7QHJHPk+iLmOD8
 GacQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796591861; x=1797196661;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QN0UMGPxS7Z6g29hWell2y0nq/AWjjXIzeTj/7+iEBY=;
 b=vqd+KOfHaIbQMavPOE5iMJWEoBX0E9D9tDwY2lt/B6gFdOmgj89cNKOtFwjIC8KEMP
 PnUlvEW3RtR6YOmxzg1uzf/EcAWADFYYvKpB9dBX50iQK0aS+hkiNltDOtMorzQQWycq
 8AoKnZPvQ8howwrnihRbtRB4LNlYcrtYAufvff8NmS027maLahxhogNVV17NVhVWNt+f
 Myy0T4vlhzgZY0AXGkK5uC/9RYjj0H6+K+MK3WthxWKm1x4WgZDzxJ1USy7asXQitbKb
 n58uvH1XHMPozJtHQwntqbipkLxOeQE5fzd1HHBlzafA8Eqri/lLRJ0Ld0iLG1CBbcHG
 J+rQ==
X-Gm-Message-State: AB4q+uGtvcE+iAidnTwTZ1pcvSInk9W/A88EH7oyhCpbjzeH66u8zNi7
 aNZHCvZtM1g0C4LTL02bEPr86WMAYw/gyWNB2sGhx0h3Up52IME9FrPczoW68g==
X-Gm-Gg: AZFdTZdeWD6JxQM8YN/JiAyNWOPo5SPa75zgX3EDXDeB7Y1bdbj5RY8UhDxSNZTn3NZ
 tRPKBFAL0Pr43rckh31evNlx54G9Wt4DBT9d4Cw1dZWo8tiq7w7lyOl5hyAWcGhPdIYUWA65c2C
 Wj7uh3sdaXI6EeXGdKF6uj0KARQpI+B1nk+fHGx+pYgPCbW93DdKJHCMN22tnp66GO98GE+Xs8Q
 w56fpPs/L48lwkO1nxqDOSo4ZeNTsmNVtuj0E4Gt2RAfHNaa4BqNAO0N47SARBAUz3y5BnjcCE4
 zVey94ON0Ey6NBUZW8GgCE3lfogK8laxcc4YSBm5X6d6ePcyER2qJEX4ciRwC8NJqbdyJ/cnUqg
 MAzP5rTAB1qK9aRX4+q58FkhVuaCn99pO0EEk0waBEnLcBcdNAQmZL0JBauyQhrE4BAmKWwbrIj
 zlwBOwSe6PhJRRb87L+fmg7xpN6eOWxYZ1gqmphhsjxXrPHwv04DSyieBH5klnzmtVIzrNgamgk
 aIWkmS6cOLTuCcWwTryc9y+sZktDbAWhNLxHDavdjJNpHft9GUJE4SZXxyJ8AoEyUsUMFgI3Bv3
 ob0bq65W1WOWittSbnn+6eYXA4h6eG71C1+Ou3DAlSArzSxLPPZ1AyneGJlFhpDqnxut4QBTqYE
 6TUoTjcpYtlQUCIJv
X-Received: by 2002:a17:906:1852:b0:c52:6c3a:58f2 with SMTP id
 a640c23a62f3a-c526c3a6808mr372073366b.7.1796591861062; 
 Sun, 06 Dec 2026 13:17:41 -0800 (PST)
Received: from [10.100.0.17] ([102.117.150.74])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c52748bf380sm272405666b.24.2026.12.06.13.17.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 13:17:40 -0800 (PST)
From: Jean-Paul Etienne <fractalclone@gmail.com>
Date: Sun, 06 Dec 2026 22:17:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-rock-pi-4b-v3-2-56f513fdfec6@gmail.com>
References: <20261206-rock-pi-4b-v3-0-56f513fdfec6@gmail.com>
In-Reply-To: <20261206-rock-pi-4b-v3-0-56f513fdfec6@gmail.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Jean-Paul Etienne <fractalclone@gmail.com>
X-Mailer: b4 0.16.0
Subject: [Buildroot] [PATCH v3 2/3] package/radxa-firmware: new package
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

Package containing firmware used by RADXA-based boards.

This initial commit only installs Bluetooth & WiFi
firmware for RADXA ROCKP4x boards when
BR2_PACKAGE_RADXA_FIRMWARE_ROCKPI4=y

Signed-off-by: Jean-Paul Etienne <fractalclone@gmail.com>
---
 DEVELOPERS                                 |  1 +
 package/Config.in                          |  1 +
 package/radxa-firmware/Config.in           | 15 +++++++++++++++
 package/radxa-firmware/radxa-firmware.hash |  2 ++
 package/radxa-firmware/radxa-firmware.mk   | 26 ++++++++++++++++++++++++++
 5 files changed, 45 insertions(+)

diff --git a/DEVELOPERS b/DEVELOPERS
index 3c46aaec58..3554ff9b12 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1657,6 +1657,7 @@ N:	Jean Burgat <jeanburgat33@gmail.com>
 F:	package/openfpgaloader/
 
 N:	Jean-Paul Etienne <fractalclone@gmail.com>
+F:	package/radxa-firmware
 F:	package/rockchip-rkdeveloptool
 
 N:	Jens Kleintje <scooby22@web.de>
diff --git a/package/Config.in b/package/Config.in
index 27f558908b..0276941e30 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -453,6 +453,7 @@ menu "Firmware"
 	source "package/qoriq-mc-binary/Config.in"
 	source "package/qoriq-mc-utils/Config.in"
 	source "package/qoriq-restool/Config.in"
+	source "package/radxa-firmware/Config.in"
 	source "package/rcw-smarc-sal28/Config.in"
 	source "package/rpi-firmware/Config.in"
 	source "package/sunxi-boards/Config.in"
diff --git a/package/radxa-firmware/Config.in b/package/radxa-firmware/Config.in
new file mode 100644
index 0000000000..cd9e43cb14
--- /dev/null
+++ b/package/radxa-firmware/Config.in
@@ -0,0 +1,15 @@
+config BR2_PACKAGE_RADXA_FIRMWARE
+	bool "radxa-firmware"
+	help
+	  Collection of firmware for RADXA-based boards
+
+	  https://github.com/radxa-pkg/radxa-firmware.git
+
+if BR2_PACKAGE_RADXA_FIRMWARE
+
+config BR2_PACKAGE_RADXA_FIRMWARE_ROCKPI4
+	bool "radxa-firmware-rockpi4"
+	help
+	  Bluetooth and WiFi firmware for RADXA ROCK-PI4x boards
+
+endif
diff --git a/package/radxa-firmware/radxa-firmware.hash b/package/radxa-firmware/radxa-firmware.hash
new file mode 100644
index 0000000000..c411c2bcbe
--- /dev/null
+++ b/package/radxa-firmware/radxa-firmware.hash
@@ -0,0 +1,2 @@
+# Locally calculated
+sha256  50e2dc4d47db11e05c1686bfaac5f61676fa68337f465d2ae9067d4e81692afd  radxa-firmware-0.2.44.tar.gz
diff --git a/package/radxa-firmware/radxa-firmware.mk b/package/radxa-firmware/radxa-firmware.mk
new file mode 100644
index 0000000000..ed7e3c8c10
--- /dev/null
+++ b/package/radxa-firmware/radxa-firmware.mk
@@ -0,0 +1,26 @@
+################################################################################
+#
+# radxa-firmware
+#
+################################################################################
+
+RADXA_FIRMWARE_VERSION = 0.2.44
+RADXA_FIRMWARE_SITE = $(call github,radxa-pkg,radxa-firmware,$(RADXA_FIRMWARE_VERSION))
+RADXA_FIRMWARE_LICENSE = PROPRIETARY
+
+ifeq ($(BR2_PACKAGE_RADXA_FIRMWARE_ROCKPI4),y)
+define RADXA_FIRMWARE_INSTALL_TARGET_ROCKPI4
+	$(INSTALL) -m 0644 -D \
+		$(@D)/radxa-firmware/lib/firmware/brcm/brcmfmac43456-sdio.* \
+		-t $(TARGET_DIR)/lib/firmware/brcm
+	$(INSTALL) -m 0644 -D \
+		$(@D)/radxa-firmware/lib/firmware/brcm/BCM4345C5.hcd \
+		-t $(TARGET_DIR)/lib/firmware/brcm
+endef
+endif
+
+define RADXA_FIRMWARE_INSTALL_TARGET_CMDS
+	$(RADXA_FIRMWARE_INSTALL_TARGET_ROCKPI4)
+endef
+
+$(eval $(generic-package))

-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
