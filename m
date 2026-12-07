Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 539A5606A680
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 18:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GWbyUpJe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWMiC2Du
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2D824408A5;
	Mon,  7 Dec 2026 18:12:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TGjMCcnDmY8X; Mon,  7 Dec 2026 18:12:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 45D564062A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796667156;
	b=k7pBNcUJglYGTfetv7/u7JhJwuSo7x9Gv0tjHBXaUkHqplBMBERAuedBMaGiCgpy+q9f
	 UmehfVY1zfERekSkm+2sQrIYZFKKIHZHXPX7SCsxw07OePN6hfj0913t67BMzbA5rwAS+
	 +d8OuEOSvBS5CDi+1DAh1JEXBLcRJy7YX/Fxl984FTQKh43UWw/UnFS2aQQKsXs+5qy5n
	 Es1wc5XkhwrcF0Iv3kp6jLEl48/YMBRBtZjXzJvIA+ejMtRZaIxACAk9pdp6R4tN6+oiJ
	 tny6ZHsYYjaZdYhb3K/sbvyYb4GNXO3RzAqzugSIAjbv0pK0B/PHU5JvveaT7AGdM2A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796667156;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=5jR9L98r9hONbXi45SUAY+FDHXdqmFxnOjTxBSvGsM0=;
	b=WSdYQFi9IEbwYrXjMits1lN4Xzx83JH50deUTfPRMdltRolIUsg1CAsoquPWwkqFr+T4
	 vJShwHB/fZ0lzYJ35tsm9DtH50W3UB/ErH4EfLZXqzQ5AAt/cgQ9Yu0UOqIbitCHYS3te
	 4hiGwVNmfGMoAtODCQ2Wh1uxRDzIvmbU4Da5Zr0TU1gEG+pe/FXEHcmbR+ll7sNSqonBR
	 c8CGAP+896rSn5pSa0SF8MlkkAAHtjaaWa94RLHi5ktSQ1k796GYUc87Ayru4hExX/d5Y
	 N4iSahBcM6lxuYD7/65bBQZY1OsEHNpazuGSoI0gHikWQT7ex/B3bI3Vt626c3zJ5Dw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796667156;
	bh=5jR9L98r9hONbXi45SUAY+FDHXdqmFxnOjTxBSvGsM0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GWbyUpJeQW8cTig3sFtiLWNsblAXYClrvzVvfe35Ye8ptMDMyqYMc/JZJzsBGTrTv
	 ctz708HS3o+0cFEA7SP3HBfUAwZzbvFyyu4G69UyfTwfcckCes4wVhSsxutiy3mNg5
	 O84uDwqcRJfBA1c+trb1P8dD9ueG9thu/FEI6WF8U1+yrc/VhI/sv9dNsLbwPC+GTW
	 X8Rbqa5ab6IffOcr84eXO+lvrqjBngzrK3psTUCymUPZpTveybX6cbbL7EzzonzLHM
	 SLE1UmKHiaWi2lAdaD2ybE9cHZ44CaALvar8ZulxL4w5XpHTovsuj5r/JI5uEC+DU8
	 q0TG/mFMgiOKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 45D564062A;
	Mon,  7 Dec 2026 18:12:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 811BAE0
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 18:12:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4402A810BF
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 18:12:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p41IHM1kX7N6 for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 18:12:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C5E2F80F80
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=yWMiC2Du
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C5E2F80F80
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 18:12:30 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so2714642f8f.2
 for <buildroot@buildroot.org>; Mon, 07 Dec 2026 10:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796667148; x=1797271948; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=m1vD4xVbvqMSbWRrH6PaFtYE3piDUV77TjPCNJe17Jc=;
 b=yWMiC2Du6kubY4ZO3Bz51ETpCsTzQPkt3VvmL3cJkO39qNb02cynTVnn/CnPW6OOZG
 dJ2XwDGbSMWXK186dMbhCrvP7atdO37txq0vLUAMd78uKIniZUvweKVGDUaWaW/ZEApw
 91wBYV10Us8frf2JmJvaLYJayrciRKqHRI8GHVQEr1XMOJRmzjdAJUJRiXggZAdSVvV1
 4Bspn2JarBJK9l4nnKQwRudLMifsOPsgJgbriw6Z+fssGHS8eDrOeR8ofUyFzNcY0Moz
 JBoNi0nzJ2Vrr8XOcvpxaPuUQ/rByBMogmjSqLaJgNjywipePC3gnaM466rAbPXeASi4
 dBKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796667148; x=1797271948;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=m1vD4xVbvqMSbWRrH6PaFtYE3piDUV77TjPCNJe17Jc=;
 b=nwAlWN4bm5QZltvQqqJ2f8/hRtKWdDXqOPoo8dovZsqka6aYRNCXJfduG8XRQW0ltI
 CvhWd43Qz4a4Zomz4oojJsXSE1VIgS+AkdRWK0aSmP3CraaxEgIBjY1KNiY6HB7hTcWU
 GNGxczvqvVT2mEEP2PQip1VvrKRjJNo3SkiHebwS8Po2L7ksc59GXD3e6qTqYrH6Ykaw
 PXnmX8cIADZUcnJvH8iVRrz3dpsHivmjpX88td+MyPznWG/sq9v1MF4xO72yy/lDCMvY
 LOPdHBU3MODIKNU50YkwZyiG+G0MR7oHzPyuPREcTkhwG3HNM1rTLaS08cr+0AL8wdP4
 rObA==
X-Gm-Message-State: AB4q+uEhWczGGJI8Dt0LVJTgPWWWSdObM00JKNY8c0c5ort2wP3gaWQF
 xVU4jMhQWbx4EeDJeF3+iytKA/E11LsxCVcFuSyt3OhpybSVruTyXIHB5NE466v+
X-Gm-Gg: AZFdTZdDVIytt4AJ0APmDZw9iz2+nq/r1MhOx4crod772ghyXJMVFaIWdmgBwdympPR
 X6cfNTIJ4kze/UFB36ZR0ns1sXEyR7XNPPPqTpOKdQeTWG/90BDPxdl7yO4fLp0DW4KPjTrOF9Q
 YNqkfymKI/Jtw9FoHwviaGcrGCcuFrVhve2qib/E6ZLpPgKt7wzkq/SzZHkODzR36pOXWhzXfAk
 /PhVr4ZkSLfl1bJHzlwsQZbwsD2j1irUsUqjxSxmJjL9u/TugMvF5wWxXSRkjHLX/S4R7/bZRIj
 Sn3ilNwzt823hRTDUE9ZWf2HcPl2yO9nFIXavURyyOhY/jRy/+wpwBA/uZhvN9uhifVY+7geEGj
 pf/8W8eIxWbNOjIj2KmVfPITH9tbc+QLwx3ErrcGAn06R3N76j6lc9s/G53sLkr/R0m703gqzMK
 hksbUjHHDsbXIrit6pSlNBlGqfx8l4Sg7Udpf1AS0BDyck4b3j5+ZXn06u0c1yCcRq0SMXdAXpp
 /p0IXZKrFwR70Zuu8uEpF8WPumRGxBiAaoriFumgFgSYmWgbaiggTbp86mzmrBoRgwJPCVddnZC
 AGpYm6hX3peFK0ee30axe/+gpvhBPuYrQxBPhDeR4jQ0GUKJfEs=
X-Received: by 2002:a05:6000:26ce:b0:4d1:3b37:4adf with SMTP id
 ffacd0b85a97d-4d1eccee446mr23759861f8f.53.1796667148259; 
 Mon, 07 Dec 2026 10:12:28 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435daf3sm25331734f8f.49.2026.12.07.10.12.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 10:12:27 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Jean-Paul Etienne <fractalclone@gmail.com>,
 Kilian Zinnecker <kilian.zinnecker@mail.de>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Mon,  7 Dec 2026 19:12:22 +0100
Message-ID: <20261207181225.199487-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207181225.199487-1-angelo.compagnucci@gmail.com>
References: <20261207181225.199487-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/4] package/rockchip-rkdeveloptool: fix RV1106
 packing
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

The pack command of rkdeveloptool cannot pack the USB loaders of the
recent Rockchip SoCs, like the RV1106, from the boot merger
configuration files in rkbin.

Add three patches, submitted upstream, that support the RC4_OFF flag
and the format of these configuration files.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 DEVELOPERS                                    |   1 +
 .../0001-pack-support-the-RC4_OFF-flag.patch  | 126 ++++++++++++++++++
 ...-fix-the-parsing-of-the-loader-names.patch |  39 ++++++
 ...supported-keys-of-the-OUTPUT-section.patch |  53 ++++++++
 4 files changed, 219 insertions(+)
 create mode 100644 package/rockchip-rkdeveloptool/0001-pack-support-the-RC4_OFF-flag.patch
 create mode 100644 package/rockchip-rkdeveloptool/0002-pack-fix-the-parsing-of-the-loader-names.patch
 create mode 100644 package/rockchip-rkdeveloptool/0003-pack-skip-the-unsupported-keys-of-the-OUTPUT-section.patch

diff --git a/DEVELOPERS b/DEVELOPERS
index 3c46aaec58..dac0181de9 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -263,6 +263,7 @@ F:	package/qt5/qt5coap/
 F:	package/qt5/qt5knx/
 F:	package/qt5/qt5mqtt/
 F:	package/qt6/
+F:	package/rockchip-rkdeveloptool/
 F:	package/rtl8723ds/
 F:	package/rtl8723ds-bt/
 F:	package/sam-ba/
diff --git a/package/rockchip-rkdeveloptool/0001-pack-support-the-RC4_OFF-flag.patch b/package/rockchip-rkdeveloptool/0001-pack-support-the-RC4_OFF-flag.patch
new file mode 100644
index 0000000000..501d07235d
--- /dev/null
+++ b/package/rockchip-rkdeveloptool/0001-pack-support-the-RC4_OFF-flag.patch
@@ -0,0 +1,126 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
+Date: Mon, 2 Nov 2026 18:05:51 +0100
+Subject: [PATCH] pack: support the RC4_OFF flag
+
+Recent Rockchip SoCs, like the RV1106, need the code downloaded in
+USB maskrom mode (471 and 472 entries) without RC4 encryption: the
+boot merger configuration files for these SoCs in rkbin set
+RC4_OFF=true in a [FLAG] section, along with a [SYSTEM] section, which
+make the pack command fail.
+
+Parse the [SYSTEM] and [FLAG] sections, and store the 471 and 472
+entries without RC4 encryption when RC4_OFF=true, as the rkbin boot
+merger does.
+
+Upstream: https://github.com/rockchip-linux/rkdeveloptool/pull/135
+Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
+---
+ boot_merger.h |  4 ++++
+ main.cpp      | 40 +++++++++++++++++++++++++++++++++++++++-
+ 2 files changed, 43 insertions(+), 1 deletion(-)
+
+diff --git a/boot_merger.h b/boot_merger.h
+index b51142f..b739228 100755
+--- a/boot_merger.h
++++ b/boot_merger.h
+@@ -47,6 +47,8 @@ typedef char line_t[MAX_LINE_LEN];
+ #define SEC_472             "[CODE472_OPTION]"
+ #define SEC_LOADER          "[LOADER_OPTION]"
+ #define SEC_OUT             "[OUTPUT]"
++#define SEC_SYSTEM          "[SYSTEM]"
++#define SEC_FLAG            "[FLAG]"
+ 
+ #define OPT_NAME            "NAME"
+ #define OPT_MAJOR           "MAJOR"
+@@ -57,6 +59,7 @@ typedef char line_t[MAX_LINE_LEN];
+ #define OPT_SLEEP           "Sleep"
+ #define OPT_LOADER_NAME     "LOADER"
+ #define OPT_OUT_PATH        "PATH"
++#define OPT_RC4_OFF         "RC4_OFF"
+ 
+ typedef struct {
+ 	char       name[MAX_LINE_LEN];
+@@ -76,6 +79,7 @@ typedef struct {
+ 	int         loaderNum;
+ 	name_entry* loader;
+ 	char        outPath[MAX_LINE_LEN];
++	bool        rc4Off;
+ } options;
+ 
+ 
+diff --git a/main.cpp b/main.cpp
+index 42bfbab..641d770 100644
+--- a/main.cpp
++++ b/main.cpp
+@@ -1173,6 +1173,37 @@ static bool parseLoader(FILE* file) {
+ 	return true;
+ }
+ 
++/*
++ * Parse the [SYSTEM] and [FLAG] sections of the Rockchip boot merger
++ * configuration files: only RC4_OFF is supported, to store the entries
++ * without RC4 encryption, as needed by the recent SoCs (e.g. RV1106).
++ */
++static bool parseFlags(FILE* file) {
++	char buf[MAX_LINE_LEN];
++	long pos;
++
++	while (1) {
++		long eat = ftell(file);
++
++		if (SCANF_EAT(file) != 0)
++			return false;
++		pos = ftell(file);
++		if (fscanf(file, "%s", buf) != 1) {
++			/* Leave the trailing blanks to the caller */
++			fseek(file, eat, SEEK_SET);
++			return true;
++		}
++		if (buf[0] == '[') {
++			fseek(file, pos, SEEK_SET);
++			return true;
++		}
++		if (!strcmp(buf, OPT_RC4_OFF "=true")) {
++			gOpts.rc4Off = true;
++			printf("rc4 off\n");
++		}
++	}
++}
++
+ static bool parseOut(FILE* file) {
+ 	if (SCANF_EAT(file) != 0) {
+ 		return false;
+@@ -1283,6 +1314,11 @@ static bool parseOpts(void) {
+ 				printf("parseOut failed!\n");
+ 				goto end;
+ 			}
++		} else if (!strcmp(buf, SEC_SYSTEM) || !strcmp(buf, SEC_FLAG)) {
++			if (!parseFlags(file)) {
++				printf("parseFlags failed!\n");
++				goto end;
++			}
+ 		} else if (buf[0] == '#') {
+ 			continue;
+ 		} else {
+@@ -1323,6 +1359,7 @@ bool initOpts(void) {
+ 	strcpy(gOpts.loader[1].name, DEF_LOADER1);
+ 	strcpy(gOpts.loader[1].path, DEF_LOADER1_PATH);
+ 	strcpy(gOpts.outPath, DEF_OUT_PATH);
++	gOpts.rc4Off = false;
+ 
+ 	return parseOpts();
+ }
+@@ -1447,7 +1484,8 @@ static bool writeFile(FILE* outFile, const char* path, bool fix) {
+ 		uint32_t tmp = size % ENTRY_ALIGN;
+ 		tmp = tmp ? (ENTRY_ALIGN - tmp): 0;
+ 		size +=tmp;
+-		P_RC4(gBuf, size);
++		if (!gOpts.rc4Off)
++			P_RC4(gBuf, size);
+ 	}
+ 
+ 	if (!fwrite(gBuf, size, 1, outFile))
+-- 
+2.34.1
+
diff --git a/package/rockchip-rkdeveloptool/0002-pack-fix-the-parsing-of-the-loader-names.patch b/package/rockchip-rkdeveloptool/0002-pack-fix-the-parsing-of-the-loader-names.patch
new file mode 100644
index 0000000000..d7ddad10b2
--- /dev/null
+++ b/package/rockchip-rkdeveloptool/0002-pack-fix-the-parsing-of-the-loader-names.patch
@@ -0,0 +1,39 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
+Date: Mon, 2 Nov 2026 18:05:51 +0100
+Subject: [PATCH] pack: fix the parsing of the loader names
+
+The loader names are stored at the index given by their LOADER<n>
+key, which overflows the loader array when the keys are numbered from
+1, as in the boot merger configuration files from rkbin, e.g.:
+
+  LOADER1=FlashData
+  LOADER2=FlashBoot
+
+Store the loader names in the order they appear instead.
+
+Upstream: https://github.com/rockchip-linux/rkdeveloptool/pull/135
+Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
+---
+ main.cpp | 5 ++---
+ 1 file changed, 2 insertions(+), 3 deletions(-)
+
+diff --git a/main.cpp b/main.cpp
+index 641d770..ebf07f1 100644
+--- a/main.cpp
++++ b/main.cpp
+@@ -1147,9 +1147,8 @@ static bool parseLoader(FILE* file) {
+ 		if (fscanf(file, OPT_LOADER_NAME "%d=%s", &index, buf)
+ 				!= 2)
+ 			return false;
+-		strcpy(gOpts.loader[index].name, buf);
+-		printf("name%d: %s\n", index, gOpts.loader[index].name);
+-		index++;
++		strcpy(gOpts.loader[i].name, buf);
++		printf("name%d: %s\n", index, gOpts.loader[i].name);
+ 	}
+ 	for (i=0; i<gOpts.loaderNum; i++) {
+ 		if (SCANF_EAT(file) != 0) {
+-- 
+2.34.1
+
diff --git a/package/rockchip-rkdeveloptool/0003-pack-skip-the-unsupported-keys-of-the-OUTPUT-section.patch b/package/rockchip-rkdeveloptool/0003-pack-skip-the-unsupported-keys-of-the-OUTPUT-section.patch
new file mode 100644
index 0000000000..c05e0666da
--- /dev/null
+++ b/package/rockchip-rkdeveloptool/0003-pack-skip-the-unsupported-keys-of-the-OUTPUT-section.patch
@@ -0,0 +1,53 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
+Date: Mon, 2 Nov 2026 18:07:29 +0100
+Subject: [PATCH] pack: skip the unsupported keys of the [OUTPUT] section
+
+The boot merger configuration files from rkbin also set IDB_PATH in
+the [OUTPUT] section, which then makes the pack command fail with:
+
+  unknown sec: IDB_PATH=rv1106_idblock_v1.15.102.img!
+
+Skip the keys following PATH up to the next section.
+
+Upstream: https://github.com/rockchip-linux/rkdeveloptool/pull/135
+Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
+---
+ main.cpp | 21 ++++++++++++++++++++-
+ 1 file changed, 20 insertions(+), 1 deletion(-)
+
+diff --git a/main.cpp b/main.cpp
+index ebf07f1..d8fe7d1 100644
+--- a/main.cpp
++++ b/main.cpp
+@@ -1211,7 +1211,26 @@ static bool parseOut(FILE* file) {
+ 		return false;
+ 	fixPath(gOpts.outPath);
+ 	printf("out: %s\n", gOpts.outPath);
+-	return true;
++
++	/* Skip the other keys, e.g. IDB_PATH, up to the next section */
++	while (1) {
++		char buf[MAX_LINE_LEN];
++		long eat = ftell(file);
++		long pos;
++
++		if (SCANF_EAT(file) != 0)
++			return false;
++		pos = ftell(file);
++		if (fscanf(file, "%s", buf) != 1) {
++			/* Leave the trailing blanks to the caller */
++			fseek(file, eat, SEEK_SET);
++			return true;
++		}
++		if (buf[0] == '[') {
++			fseek(file, pos, SEEK_SET);
++			return true;
++		}
++	}
+ }
+ 
+ 
+-- 
+2.34.1
+
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
