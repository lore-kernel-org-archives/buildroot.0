Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA99606A320
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=X/0aTxZ3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5LFbeoW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 41ABB60B57;
	Thu, 24 Dec 2026 08:30:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ugYCO9-i8gMq; Thu, 24 Dec 2026 08:30:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8E603606E5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798101012;
	b=ZLEfsxmHr320YrVIvGOj9FQ41Dh50NCA+oS6CAIMJkXi6IeX+cX5aBBDx6XYB2Rulypz
	 As6bYogo7957naWqAIFDs+fRQ11JT0PJpOmBwgJuisb9/B2LUv0YBqrd/D0/JhrKXGTkw
	 QPyxGJo84S1MCO36IfKce3khLmMate4NfCeuUFnoDkNBOO3sBh9pcyZ3CkmR987NuZAte
	 8T0CSkcXETHklqRF9NEhbw4Xm2jyNqBXsiFSJdytDsvGeKXIjpZmQC74On/Vnhm/DMUYN
	 R+kJ2RPEYZyPgjq9pglY9i7ClZljg7ldQwkLPSqWDI2Q0TfTuSPD6Zs25P9bO4T8kdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798101012;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=pSscHz92swf9oYU+tJSfdqq5O/vLRXAKRU/4sr1KF2s=;
	b=mQpbikRCi8TmDBljFvQdmoytYitgUpvHVMC1BbgAnrRA18B4OO0+KgSB58osBfg7BFSM
	 on9afGQzRosoGSYcHNe5p5Pj9WUvynB/GTgi+joye+UZ7VSFtTb1eENd+BMXFuVseb8hc
	 ERDq/4Abvm3SgOPmmEiLN5Frh1DjkHAE1Oo0AmGlcGk8N+JFEuB5aw4Jq6B+0xeRJ9oPj
	 UWd6NrPfa0NWKm45JodO4lInfGsqD2qRHEWxTxnM8VIFj5CKH7wx0QL1zNw9RC1J42fGg
	 9B2rtnPZgLLwhhCWVh8JDdqOGx61Sokt1VtwIy0nMTgZS40oXflo/F8ah5JyfvtId2g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798101012;
	bh=pSscHz92swf9oYU+tJSfdqq5O/vLRXAKRU/4sr1KF2s=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=X/0aTxZ3ANseooapeQdMq552q9zDye0Pc6ZPB5MaX0/bJZ7y8o92hlHknlB31wSyk
	 sIXCfHq2ToizOF1J5zd1GtC5ukl1pWBTXMvIhhZuGyRDetwBKcIe+O0oiOY4I+tKbr
	 UhJfLUMkHpjaVv5KofyZcrovyCjnSGV64ccPpOy/+vBO98mQX7Py/5/gSOzPn5kP6T
	 VEW8Xjj69zbg04Q1znaDtaZin2UtDPJmogDwDck+ShDVmQZ8hEqmzUf1QL4AuH1b0V
	 JA3CqMn/++UUkWLVlxHRTGsnYRG4JtsfwGVIlMCtk4iMbKwMq7fAw89nUZ2zAXOasz
	 lT1n4PUAisE+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8E603606E5;
	Thu, 24 Dec 2026 08:30:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 53A002F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:30:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4493081090
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:30:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yZeMHF9NwEBa for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:30:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 062988102F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=c5LFbeoW
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 062988102F
 for <buildroot@busybox.net>; Thu, 24 Dec 2026 08:30:09 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4efb90d8790so1693875f8f.0
 for <buildroot@busybox.net>; Thu, 24 Dec 2026 00:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798101008; x=1798705808; darn=busybox.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IYafZTIzZRON1ya97QUCn+6HZ1unSAJxItDKcD5TcTI=;
 b=c5LFbeoWz75QMuUUuo6h+KkoyDWh2Nh6Ev08CTUXTkR0C3+BtQ6vtNOhR2QMdOGYTC
 pcHviioINnRXElV68SfJivlS7ATpWEUjjRINH29rexS/TIK5gn61C9aAx+i5tmzc/7AL
 HTrIBpX82V5vHyFbdwTJIPDMZ+LtZtkZ9+ccvmNP7VvlXjAA3K+XrJd1E2gO1wwEio92
 /VOBUAqgJmrv8/2+4+jJzcwfGfuyIpNl45JMdHfcpXhesZACIh7SseSgYYAStda1PbIm
 ZRJy6cSELkwBnLhR1r4BguG86CybPOlzVxLpliiYhbFa4VS1dc6QydpFhFKZMClC5ZB8
 rUDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798101008; x=1798705808;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IYafZTIzZRON1ya97QUCn+6HZ1unSAJxItDKcD5TcTI=;
 b=0Qz8nrgPjy1ObvnzGlvs/X/wrOyRCVXj60JyiTS4J5RAaF7m6kGje3JTmvh7q54hZ2
 N1JQrFNzf4TtHY74skxK8GE1fqPaNFhiD30PEnEVastOEFapfA4z2TwGGBW1cS0liBXU
 CtBXnsdCdDRE9C0iSK0I0IuV4TIcgFoL/iXm/d2OjLFvMw4NPKLE7abpiw37PugK4+BN
 3yyHgQPsaWlTWJqdVp/lLDq1q15Zobjj3M/GzCj2yC+mX6FLwzAKlPdYP3ICetW7yLnH
 ITwjb04+nOAIQXOixyd6IR6DYLkBAb/e1NugrmdDXgKFeRrr6y5QpG01RT5PDcZTkJ6T
 nhOQ==
X-Gm-Message-State: AB4q+uHpDZP3++X0uD33gySOr80eVkK4TFYjiAeKfzBwp+ebO3zg9c0D
 WhiLLlaIFRX7TMmAofZKS5DIDOM2BbHw+HPBB9MyrJiioGbj/Vp5Yqb5QjsmdA==
X-Gm-Gg: AZFdTZfvlZ5iQokO/VyQSTqqjuqKokr6gqD5kd/PAvWWtV/PcygXRUSMzWV8VIaHdHh
 cRGIQZJZmewLqRtwFVsrNQCDh+lIT1VnbAopAnXD8CsNYGCpquwXOahgI94EUT/uz8Gph7zw0sC
 QBYrM7Gb9klui4PFHxur3CuDRFajVHvpkpBHaSWaoQmXZ6q7o7KffjKa/dlldy7ocAN+8kw5WtK
 F7WwycmiJB3SIJANojyv8xA3ApYoLexy9xbMj0HmDAM2VBG0iWna78BNfwlBI79NyvkEI+uD1FG
 0k3QY1WC+wVUUidgzpjmZuPW4X5Kx2QfK4EJGr9vvVRrHRt2QL6JEHopA1KYr+RVI8f/MVFSf1b
 XRSKp0iwhDSCxx0vbvl/fNbT0sEM1JNAUJJcUSM7Mg0ky9XBkQ64pAD0B0ltm1ZBMtFe+QOQzwT
 ask6GDgowsPWh6UOH32vtgphUWgvlf70z/Krl4hiDECx9e6k3lJC987W+/aIHinqGRwPyAaZxe0
 /Vljujtj7YGuWrxnwOVpUQukFIMv4K1m2xg/+rCiqQO1qWFCCwnYTUCG8sbbgS74Z9A+f2mSr7z
 4GS4bhCYBdqiqrw+iep5RsUFqf8eI1nMIxgVzAOZEkpR39jHoHWs4ZUB/iXpQk8CuzBnUOUfRA0
 vetBQ4P2hot4ShPJEvS+cl5bGagUqhg==
X-Received: by 2002:a05:600c:a47:b0:4bd:c30a:8d4b with SMTP id
 5b1f17b1804b1-4bdcf8e4c44mr146405325e9.33.1798101007443; 
 Thu, 24 Dec 2026 00:30:07 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d3a5f4sm363707705e9.15.2026.12.24.00.30.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 00:30:07 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad@gadz.org>,
 Francois Perrad <francois.perrad.86@gmail.com>
Date: Thu, 24 Dec 2026 09:29:50 +0100
Message-ID: <20261224082950.299066-1-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3] package/lsb-release-minimal: new package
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Francois Perrad <francois.perrad@gadz.org>

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 DEVELOPERS                                    |  1 +
 package/Config.in                             |  1 +
 package/lsb-release-minimal/Config.in         |  9 +++++
 .../lsb-release-minimal.hash                  |  3 ++
 .../lsb-release-minimal.mk                    | 38 +++++++++++++++++++
 5 files changed, 52 insertions(+)
 create mode 100644 package/lsb-release-minimal/Config.in
 create mode 100644 package/lsb-release-minimal/lsb-release-minimal.hash
 create mode 100644 package/lsb-release-minimal/lsb-release-minimal.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 9462f8e5f..fd7307207 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1223,6 +1223,7 @@ F:	package/lua-inotify/
 F:	package/lpeg/
 F:	package/lpty/
 F:	package/lrandom/
+F:	package/lsb-release-minimal/
 F:	package/lsqlite3/
 F:	package/lua*
 F:	package/lynis/
diff --git a/package/Config.in b/package/Config.in
index 49659b007..ca90675df 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -2782,6 +2782,7 @@ comment "Utilities"
 	source "package/lockfile-progs/Config.in"
 	source "package/logrotate/Config.in"
 	source "package/lowdown/Config.in"
+	source "package/lsb-release-minimal/Config.in"
 	source "package/minisign/Config.in"
 	source "package/neofetch/Config.in"
 	source "package/opendoas/Config.in"
diff --git a/package/lsb-release-minimal/Config.in b/package/lsb-release-minimal/Config.in
new file mode 100644
index 000000000..9e8da4d44
--- /dev/null
+++ b/package/lsb-release-minimal/Config.in
@@ -0,0 +1,9 @@
+config BR2_PACKAGE_LSB_RELEASE_MINIMAL
+	bool "lsb-release-minimal"
+	select BR2_PACKAGE_COREUTILS if !BR2_PACKAGE_BUSYBOX # runtime (cat, cut, tr)
+	select BR2_PACKAGE_UTIL_LINUX if !BR2_PACKAGE_BUSYBOX
+	select BR2_PACKAGE_UTIL_LINUX_BINARIES if !BR2_PACKAGE_BUSYBOX # runtime (getopt)
+	help
+	  Minimal fake lsb-release that uses os-release.
+
+	  https://codeberg.org/gioele/lsb-release-minimal
diff --git a/package/lsb-release-minimal/lsb-release-minimal.hash b/package/lsb-release-minimal/lsb-release-minimal.hash
new file mode 100644
index 000000000..3ad1785b6
--- /dev/null
+++ b/package/lsb-release-minimal/lsb-release-minimal.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  87bdd39802a7c15753f5c5187f2901b6b9df4dd11721e3762ca4b1701a421c85  v12.1.tar.gz
+sha256  89080b681f36c46c868001c21ec4b7f355acb517ce33719e0189d00c13175a95  LICENSE.txt
diff --git a/package/lsb-release-minimal/lsb-release-minimal.mk b/package/lsb-release-minimal/lsb-release-minimal.mk
new file mode 100644
index 000000000..168a4811e
--- /dev/null
+++ b/package/lsb-release-minimal/lsb-release-minimal.mk
@@ -0,0 +1,38 @@
+################################################################################
+#
+# lsb-release-minimal
+#
+################################################################################
+
+LSB_RELEASE_MINIMAL_VERSION = 12.1
+LSB_RELEASE_MINIMAL_SOURCE = v$(LSB_RELEASE_MINIMAL_VERSION).tar.gz
+LSB_RELEASE_MINIMAL_SITE = https://codeberg.org/gioele/lsb-release-minimal/archive
+LSB_RELEASE_MINIMAL_LICENSE = ISC
+LSB_RELEASE_MINIMAL_LICENSE_FILES = LICENSE.txt
+
+define LSB_RELEASE_MINIMAL_INSTALL_TARGET_CMDS
+	$(INSTALL) -m 0755 $(@D)/lsb_release \
+		$(TARGET_DIR)/usr/bin/lsb_release
+endef
+
+ifeq ($(BR2_PACKAGE_COREUTILS),)
+define LSB_RELEASE_MINIMAL_NO_COREUTILS_BUSYBOX_CONFIG_FIXUPS
+	$(call KCONFIG_ENABLE_OPT,CONFIG_CAT)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_CUT)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_TR)
+endef
+endif
+
+ifeq ($(BR2_PACKAGE_UTIL_LINUX_BINARIES),)
+define LSB_RELEASE_MINIMAL_NO_UTIL_LINUX_BUSYBOX_CONFIG_FIXUPS
+	$(call KCONFIG_ENABLE_OPT,CONFIG_GETOPT)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_FEATURE_GETOPT_LONG)
+endef
+endif
+
+define LSB_RELEASE_MINIMAL_BUSYBOX_CONFIG_FIXUPS
+	$(LSB_RELEASE_MINIMAL_NO_COREUTILS_BUSYBOX_CONFIG_FIXUPS)
+	$(LSB_RELEASE_MINIMAL_NO_UTIL_LINUX_BUSYBOX_CONFIG_FIXUPS)
+endef
+
+$(eval $(generic-package))
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
