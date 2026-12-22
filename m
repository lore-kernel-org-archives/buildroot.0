Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF53E606A337
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oFe5tKPB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvsxZWdA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8561460A93;
	Tue, 22 Dec 2026 18:30:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6yKAMdcIWOzI; Tue, 22 Dec 2026 18:30:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 934E160A68
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964221;
	b=Z5b8tGZRyvUy3cBSdQIc3ZFKjgimOtzRkJ4BS40tLb08IDzSD7M6G6u1X5H2agJ5qzfv
	 F03+obp/VX3uHwAxS4r5tRspFsM5zLip4WEqbBIz627vNSONRnpITWhU21gXfghjgik2J
	 D/Mj+wkDANQ/tLs4XkG8E7tby1dx1DDcSLIQs46JSSnA4bhiaMefIP9YfrfmPEvSM1gjW
	 Q1J4GMDQafBAqbdOyypYIc1CDsT8XDjkpQBszIi4hR8/mrNy2KzY57QMZQEeWbTiGKTkn
	 m9gsi2TJV/skrz+Xm818nFWff57FhzOTmwdxsBbY1ak0HFARD5RSZ1kSaCDJE5S999Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964221;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Ge0mg6q/B8sybtjSYMq2LTdSTWAQEryOh+yvdq0gDB8=;
	b=Ibk8KiCWjzSgn0hHycrmSrtNZQOVTbK5PHVTMzD0HGZpOFFB30NSl3eA5nrrx+oNbZ7S
	 liQ3uCl36T/BjsnJG63g2OoWOAhPSHV59fpTOJaNrXHFcczJj9ynSTb7jIriimw1zz8DO
	 5/mmfhENUgMxGHRswUPzoOWIjKIrhlqyjRq/FW101nofvZoVtGGXVjVfCt0N0k9QtGjCK
	 x6J2htVHcSuKdi396uP8rnUjhnJm2fPDt0DHZoJHXd8L6PWkP9MZHed2ATmN/XhlzzoGg
	 QvwwOhIhYdFertC/wnBN9ordtMEcVFfSUIhi0zCmS9kwT6aojq4fg2Bt1UA6prz+Erg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964221;
	bh=Ge0mg6q/B8sybtjSYMq2LTdSTWAQEryOh+yvdq0gDB8=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=oFe5tKPBbAbMfUkvawKi0PCmWNVUygf8f7lwm3Ty2PPuN6LMuAtHb4av6PgrdkrO8
	 R6jI+ukPdT1HC2xPdM+l5fRO3Dub7/OZY3XjKXP3l05Vil4hen2OCmhHUe4ygLb4SG
	 792dP9l43ReP/sSDXfwzPiLnGe4BM7dK+r3/EphJ9f8DuvhYBjvFziRPxB8jcuiLQk
	 /OhGJPJEaTh1nZBJKi7tQhdeULl5qxEIsMSWUk8owJhOwroFo5jZr9GnXRL71LW3Kf
	 u8l5KmHzeNqeDJkvGpb0qTp5BFNLJRvn9Vi3+TL1B2nwmwLC2qHctqCTf0S1X/Ndrz
	 tPsakWf2pWx5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 934E160A68;
	Tue, 22 Dec 2026 18:30:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 37110352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:30:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 311EA80E5F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:30:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HKV3LgRZct_i for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:30:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0E317809BD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=janne.m.heikkinen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=SvsxZWdA
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0E317809BD
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:30:18 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4ef23c94113so1015290f8f.1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 10:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797964217; x=1798569017; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+/Eq8EllAEp0VFr52ebdQrjGuu/L8DWscKMrtX2Bpcw=;
 b=SvsxZWdAqofeMNdjjMa0VxSw4vhpitKNepogasNg/fyJ7OfgxL2ab+rbnsuPGqlIgC
 UkvdmPgsWB+cj7n9kaC10fdC60dcxz865vZJ/E4U8Tc78tMrqYTwC8/DUybcEj1wpA2R
 v1zyOXphKDjx4ccFsnDIR0/5ViVkmZyGSzMSFj33+b2jNFZI0ssD4JyhszA/DbZevh2s
 bWbhh+h28+f4LQq2Z2pHAe4Feg31qIJmM+TXnM/tR0XhbD0QKmcFBQPMqF6whAONtIUL
 bJxhLLwayxOOEL4cCVK7I2+5X0VGSmKylcrXXU04bpmy0NSQ+cG8ARZHJeSVwRFjoaWi
 hZJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797964217; x=1798569017;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+/Eq8EllAEp0VFr52ebdQrjGuu/L8DWscKMrtX2Bpcw=;
 b=g0U/Vh8QrYxvMLmupISRKD4K2II+2/WcJx/Faw34iuXY2y1PbiyHDSN/86Vm0eJsMK
 9hYyhEguO2OXxemMGTd2C+vs4qWjP9GsFMI7Vhz6wvECSIGcqnBXsf+fI8+BWD9oMMm3
 iY4IX98HaMyOwdoFX52sBkFnO2WxuR77ZEKwbe4BAv+wMtYz66l0XFwfvLKc9o67bBLS
 qYWe4HLsqMThIfUTb1k0bYm+a0gshGcRB5DkiDmFiBgxWjh2QKXmHT2yOpaLSuoy4BKX
 +US8oeu04rZ85aknwpSCeZba5ZUtCM/yNYDJFCJ79v9BQAYH3TPhqm0pZbJk177tYRUd
 RQ7g==
X-Gm-Message-State: AB4q+uH1q6O1YNFkgMzpc1lOlQ1SFtBI+rxOAhxvIxoA+k1hqM4Nizo0
 JM7tbIZfV7D4Zto7/qmfhkRrRwsvgEveoO9Lsj9+LsFaEsBd6f49EXEdwQemwJ/UJLA=
X-Gm-Gg: AZFdTZdI5Sfa7CTpmGg+bB4PymvxM3jcMq+4DvGKy14Oa+GQWlnkDyw4JaE9Gxow2qp
 IW87cQ9HArPXeX3ey4BIgu4/2zJrpXS2vpe6QX+P2jUStzgd8bkxwMb4UVs8SnSIYaT9CauC4QJ
 PlXmUEmiA3J0pzOeJ7tFAM1CFQKbpG6jd+6BTrMJSKkspgVMo7enx0CVU8NstwZjgE38CsioBj/
 s2UIdZQkzEXlMe6M0FMST1gDmaD4EY5UrAT84CGcdtMj0WTzLJdZRUqwiFn8hKBtth4lb1ExePM
 e3bLPMyYOV8xIaioerpSLISoYd0TtA6azOfFJN+4LZ5twcFgcmGu44OU8yTCwQqAAMerpXGkOYj
 AvYXmKwN2fVJjPvPYFGkRsmX9Q3oMWAkMrEdgV6NufoGi4Wcg4rNOVwjkw/wNbfZ0DvVNVVh9on
 zbGanuvHGkaTbKeEs2nZIIMCmWVb+QGy016qT7v65vnmQSOohXZ2LBEZFN/vBeldCaQ/hiQnkNE
 nwaRP2keTkiYOdlDFsOovX+zhXL+PKZmGuN6IEILwE+kbaPHvUZn4gpE0FsC0VyvmAFBnfmRlN0
 dURuBZtSNb63ze2TvMl6A7XWiPXIg1gT99yY2WpBL/tWwT2ycJJHHLg/nuCtA2kxoQSyrElnDAq
 U0FC7wzMGf5mGNl/xBpePmLfj5WP1KhdXteJplKs=
X-Received: by 2002:a05:600c:c494:b0:4bd:9136:4190 with SMTP id
 5b1f17b1804b1-4bdcf8ab589mr55342925e9.11.1797964216536; 
 Tue, 22 Dec 2026 10:30:16 -0800 (PST)
Received: from jamse-laptop ([138.199.63.85]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcebd9c2csm61434225e9.2.2026.12.22.10.30.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 10:30:16 -0800 (PST)
From: Janne Heikkinen <janne.m.heikkinen@gmail.com>
To: buildroot@buildroot.org
Cc: Janne Heikkinen <janne.m.heikkinen@gmail.com>,
 giulio.benetti@benettiengineering.com
Date: Tue, 22 Dec 2026 20:29:14 +0200
Message-ID: <20261222182915.881940-1-janne.m.heikkinen@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] Add ne10 fork which is maintaned for
 Buildroot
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

New fork can be found from:

https://github.com/jamse101/Ne10

First maintenance release version is v1.2.1-br1, ie. "br1" is added
to original version string.

Signed-off-by: Janne Heikkinen <janne.m.heikkinen@gmail.com>
---
 DEVELOPERS             |  3 +++
 package/ne10/Config.in | 22 ++++++++++++++++++
 package/ne10/ne10.hash |  3 +++
 package/ne10/ne10.mk   | 51 ++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 79 insertions(+)
 create mode 100644 package/ne10/Config.in
 create mode 100644 package/ne10/ne10.hash
 create mode 100644 package/ne10/ne10.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index ef390db767..fef6a876c2 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1639,6 +1639,9 @@ F:	package/sysrepo/
 N:	Jan Pedersen <jp@jp-embedded.com>
 F:	package/zip/
 
+N:	Janne Heikkinen <janne.m.heikkinen@gmail.com>
+F:	package/ne10/
+
 N:	Jared Bents <jared.bents@rockwellcollins.com>
 F:	package/libvirt/
 
diff --git a/package/ne10/Config.in b/package/ne10/Config.in
new file mode 100644
index 0000000000..0d7383d4fc
--- /dev/null
+++ b/package/ne10/Config.in
@@ -0,0 +1,22 @@
+X1config BR2_PACKAGE_NE10_ARCH_SUPPORTS
+	bool
+	default y if BR2_aarch64
+	default y if BR2_arm && BR2_ARM_CPU_MAYBE_HAS_NEON
+
+config BR2_PACKAGE_NE10
+	bool "ne10"
+	depends on BR2_PACKAGE_NE10_ARCH_SUPPORTS
+	help
+	  The Ne10 project has been set up to provide a set of common,
+	  useful functions which have been heavily optimized for the
+	  ARM and AArch64 Architecture and provide consistent well
+	  tested behavior that can be easily incorporated into
+	  applications. C interfaces to the functions are provided for
+	  both assembler and NEON implementations.
+
+	  http://projectne10.github.io/Ne10/
+
+	  Buildroot uses maintenance fork of Ne10 which can be found
+	  from here:
+
+	  https://github.com/jamse101/Ne10
diff --git a/package/ne10/ne10.hash b/package/ne10/ne10.hash
new file mode 100644
index 0000000000..7c0bb1636c
--- /dev/null
+++ b/package/ne10/ne10.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  dc784e83c5bf05473c7455939eadc5fe8798053725853b9294285007715bb74b  ne10-1.2.1-br1.tar.gz
+sha256  eb48041c8e0ad556cf72f2a6eff89c893aa5702bba4e163ca7798cce07e6c55e  doc/LICENSE
diff --git a/package/ne10/ne10.mk b/package/ne10/ne10.mk
new file mode 100644
index 0000000000..b6ddf9701f
--- /dev/null
+++ b/package/ne10/ne10.mk
@@ -0,0 +1,51 @@
+################################################################################
+#
+# ne10
+#
+################################################################################
+
+NE10_VERSION = 1.2.1-br1
+NE10_SITE = $(call github,jamse101,Ne10,v$(NE10_VERSION))
+NE10_LICENSE = BSD-3-Clause or Apache-2.0
+NE10_LICENSE_FILES = doc/LICENSE
+NE10_INSTALL_STAGING = YES
+
+NE10_CONF_OPTS = \
+	-DGNULINUX_PLATFORM=ON \
+	-DNE10_BUILD_EXAMPLES=OFF \
+	-DNE10_BUILD_UNIT_TEST=OFF \
+	-DNE10_LINUX_TARGET_ARCH=$(if $(BR2_aarch64),aarch64,armv7)
+
+ifeq ($(BR2_INSTALL_LIBSTDCPP),y)
+NE10_CONF_OPTS += -DNE10_ENABLE_DSP=ON
+else
+NE10_CONF_OPTS += -DNE10_ENABLE_DSP=OFF
+endif
+
+ifeq ($(BR2_STATIC_LIBS),)
+NE10_CONF_OPTS += \
+	-DNE10_BUILD_SHARED=ON
+endif
+
+# The package does not have any install target, so have to provide
+# INSTALL_STAGING_CMDS and INSTALL_TARGET_CMDS.
+
+ifeq ($(BR2_STATIC_LIBS),)
+define NE10_INSTALL_STAGING_SHARED_LIB
+	cp -dpf $(@D)/modules/libNE10*.so* $(STAGING_DIR)/usr/lib/
+endef
+endif
+
+define NE10_INSTALL_STAGING_CMDS
+	cp -dpf $(@D)/inc/NE10*h $(STAGING_DIR)/usr/include/
+	cp -dpf $(@D)/modules/libNE10.a $(STAGING_DIR)/usr/lib/
+	$(NE10_INSTALL_STAGING_SHARED_LIB)
+endef
+
+ifeq ($(BR2_STATIC_LIBS),)
+define NE10_INSTALL_TARGET_CMDS
+	cp -dpf $(@D)/modules/libNE10*.so* $(TARGET_DIR)/usr/lib/
+endef
+endif
+
+$(eval $(cmake-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
