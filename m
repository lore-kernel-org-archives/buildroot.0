Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3492606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 11:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lj8i10Fl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SxD0t9bO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7CF1740660;
	Tue, 22 Dec 2026 11:27:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hVjz31MjP4rL; Tue, 22 Dec 2026 11:27:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6CF6840713
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797938822;
	b=Ue6NEbTsj+ekGMmNvAXv3Gn7zTca48ZchpRnySOIgReCS/8rOaqWjLcQRE5bNgTv7lT/
	 /doaEvbMCKzOWBi0umN+6DyxfybdHQLjcNnThKR53ZSDevaqXr/RHI/hnqlfZCxLoc73E
	 8VBAG9mEbwmgjtBMds3Fp9/8gqHc7pdH7w+O7CdLFd8OjcVUuAQk1X35VLcIVXK+K+LE6
	 y2D+dfe4Dtp0P06fLYCRmB3E4+gNrZTEb7BT2aftmLZD80s6VSeDQY1+U5LTcuWM+vA+g
	 9jVUjEOb1p2iIvQ17p00Mk3Vo4hW9hgOr7glfDoiboHPVcK+ejM67rB4LPL2Y7nOg3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797938822;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Ge0mg6q/B8sybtjSYMq2LTdSTWAQEryOh+yvdq0gDB8=;
	b=dUA+0rDIe8fqPcrqpyvx+Bon3uV5aA4Nth+R1iD+0Pqup4MXdKjxRGFvJdXrLWHDkE5o
	 YBGRBOywxDln/t+r2YrB5EKynsqcCnEFk5SeOQf/dpF56Q1jFnV73q1wUJn63dUaXMMRr
	 6sH/YnJtwAiLFYna3vSPhvLFp1ggT7jLURnZx3uw7nmx7gaEWH9dSyrwII2pYDC6Zzq9a
	 7SNIKEiYofH6SdjhSw75JibU5qtjV6SZZs0XRFWxYuFBpYd8Hj++qfhz5/WD/s128/wcm
	 4tChTktdu4gdB0VmbANX+95iZuzzZiTduE0A11mn0KXDJLNxJWymTSdWUaSFVA72sxw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797938822;
	bh=Ge0mg6q/B8sybtjSYMq2LTdSTWAQEryOh+yvdq0gDB8=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=lj8i10FlFjNaAKqz4Jb46Vwe6IvXcde8I2idSJvIm5ursnchOmMulKvxSasYbbPcR
	 zwnz7EGgyLlKV+R6AsMuSaYHQMranwADU9lD+zb0N0NQnCCIrIqAbdWDjqqVb2zo1j
	 6WRXE9UxU1nM5a2vA7jD8oEsGUF7CD10UnoIejAJ06KYVEsdgM1mrxdNOIOe++nRlB
	 U3txa9++NGXX7eGTbUkpi9+ha3E4Z2/kDf1sfsFgCNV/BYVTuadWVxMP0emu8VEsgr
	 Z2jCrDHdEwE1GZ6XJrUjRk0WYevb/V8vnaW9ensiaUPXNjix2kFcQeJfQyBOIVqtRM
	 Elu64Yg0w8Kjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6CF6840713;
	Tue, 22 Dec 2026 11:27:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C843B1A6
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 11:27:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B988140292
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 11:27:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r5-hyvzSgwZG for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 11:27:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7DFFE40226
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=janne.m.heikkinen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=SxD0t9bO
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7DFFE40226
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 11:26:59 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4ef97ca265dso348348f8f.3
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 03:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797938817; x=1798543617; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+/Eq8EllAEp0VFr52ebdQrjGuu/L8DWscKMrtX2Bpcw=;
 b=SxD0t9bOAShUj+H5XX8sKamhFXChAWnfTvOkVxRc/lS8q4wC1T069YLnlE9Z0Rn5by
 0drVKnKAA9e1KGSrT2TXee9KwkAfc5dwXFIlmAkpvl+8bPgUaotDfP+rRJAI9DqbJgJ+
 3fHMfkwO1AqTxQTBpRLbF1WFLWQOzOSI43JceY9Z9LPMNH7V6RWr6dGCLf9GjLZ4T+Zb
 b4LEpbeh5KvNXZDVagZZxSpAl0/L+e1BV/mjzmveSL+ZTL3soxdMee14GV+JjImHbn+8
 +Ke4i1Jf0FRgwIOtsCHZXs2jyGO1YAfIoYyFOXAy1Ivg932431JFRp/aKNpTImSJw63K
 GPJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797938817; x=1798543617;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+/Eq8EllAEp0VFr52ebdQrjGuu/L8DWscKMrtX2Bpcw=;
 b=hYj5DzWMJhumxro+gJNcBfUPmGiV3Zgk1VACs1kH4BrcZreQkmDRqRv+WMkfDWaWAK
 OqY9hkzjzmJwxv46X+SG6gW/6rvs3fcQfseQaXYfeFvkMK66l6cKfI8nKuOHFpskD523
 gWQ735LdPTw04/0KE1I1vy1uM/4Fkbc0f4ryhjix2gERFrjhKLujNmDwynXWbN1ZEESy
 hch+fMVA0HbmnNBXqWLMPN1f/+SZKlbgB0HIFg173PplMHFVerr05LF0cbMxL7uruhGU
 NwvHrzOZXpdkKcdTbuYD8Mt4aFtiMA5Lwnxf8zVw4+p7Uavy6554LHtKrp5URhJc8Ebu
 w97g==
X-Gm-Message-State: AB4q+uG8fWT3P6tMwn+3ffMhGCLOWvHqsKAt0WTcxDGW1dpgbhhLFDMw
 NbIfRPvdzQ/BnpsEVdMPWWjuV8+mVMmZotgxLa0yRjNPQUGBTEybYrylJPG9/aqwyPu5ww==
X-Gm-Gg: AZFdTZcdkYr5OqRcbHbR08ybzhyLYKodnEy5uvaIPmwetzEw5lSgLqNOC6BxGVF1jzZ
 3cqo88KaVYS3rLe5uyn4jq8LaoC4oJCNchZArR+my2EHan0ibSbZ5EtTMjSHo1SGFAe5vI+wwf6
 cxGdiEoqilXupM0SHYPKYbzexLvNFAgTQHR8r1brm7+MPDItAZ5ICb795RZNjYVEQD0ETcEKi7r
 YL1RfOcqancwxGcU3MZNQn1HwtxcvhjHemsX3YI9SIQiyCTelWale7ZKaXHu5lCOwcoxHs0RBdS
 jsrScRqX7jb7O1SzDUqTxi9PuRnXS9WB1giiGlhHXoiVmrGbSBhgyQNhChz1JVpwbancfpuNZFc
 +QMLw/Y+LacpRp+lFPpt9/NlikyDh7A6CNA0hfZ7IzyNm7hBlYAmpYOz35G7PUDvXgRYxB9Mhjf
 8/1yW7Pjm9ObOVxkR3hCrjDty1AyKfFMvLjbCaJrbxEEDnwhgtk3qPJjVltXOFPpcJmslBg1jH2
 IwHykBL7VamOvFcsa45faVPGAAxvh9C251FBwxbxATOg0vAXlpC2HLnNPuR7U+wsDC59QMbgYZn
 W9Lj8D4Qna6b1Rvv6bX+/260shEhBXcN11HA88Sv5ArPkG98itCdpzbb9GJxg6JEFI24JaJlQVy
 j8ZEOegYzuBqmklqosfIE/FIti2ZW/WFJ1yPA37JK
X-Received: by 2002:a05:6000:240b:b0:4ef:f31c:9a21 with SMTP id
 ffacd0b85a97d-4f00dbfcec9mr3218627f8f.17.1797938817304; 
 Tue, 22 Dec 2026 03:26:57 -0800 (PST)
Received: from jamse-laptop ([138.199.63.100])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa786d8b7sm18476433f8f.12.2026.12.22.03.26.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:26:57 -0800 (PST)
From: Janne Heikkinen <janne.m.heikkinen@gmail.com>
To: buildroot@buildroot.org
Cc: Janne Heikkinen <janne.m.heikkinen@gmail.com>,
 giulio.benetti@benettiengineering.com
Date: Tue, 22 Dec 2026 13:26:48 +0200
Message-ID: <20261222112648.51769-1-janne.m.heikkinen@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] Add ne10 fork which is maintaned for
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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
