Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F948606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qJX91s8N;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGKqRnDb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1ACDB80FB3;
	Wed, 23 Dec 2026 22:10:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4cBfS2vNsfvX; Wed, 23 Dec 2026 22:10:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 22C6880FF2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798063808;
	b=XouLihu2C2sh7OEVp9PTceCB5qvFKyHQ6QF3cXGrhIiY0G75zuvqgMrirImn2f7PVp7t
	 iJ9yy0uOZJsdzlv620y20eKG2RVyUA3G4zA+WSg8Eoqnw2xmM9o8J2HODKf1ijM9985pv
	 eeyE5GyakmpLVFbpsDf1l4Xq5YmlQjeeOTULHqSCe2okF4iA4t/2Pa5xxWWbNs5h0ajpY
	 A7LX3PHW/Ujh0n/FiTq1Z9qAx3NIhv6az5SZcpPC6kTK4+MTMkuYEwy8x/wRirtf7kVe6
	 nm1/2DEasYKgCqxQs43qjxqK9n4V8nXmXXQD71Qu+rHBc3ALx7qV+fKl3HdpVN0QW/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798063808;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vHCoXyr72Ojliv7vM3OndUYQVY8hSwp8eAPgfvbFyHQ=;
	b=HGSg5tC65UY48DEgxFvYLdMrT+r/ezsV3kT1Nnkoff+q3YezmRPZ5UyaG8gxpdXjJh5T
	 m2MtQ58coTBMoAjnaEm5hJBgm8RCK6kfeCuv//m8mLldwjQgvfO+H4kfhX/RCK/Qkijtq
	 rw19DFQl1Pz5Z/+nh1TfKXl8133QAfTH5xDVCRftS12MbamfhSZC79f12BQAf0Vkx5xOs
	 iZeRfMQTXR/K28gZbQ2Zt4H2qLv5wKV5AwI/9nStORPJVdhW4qLNQICqoBEiQymuIPZr6
	 99ejRD3/Uwyan75GnSiLTFuwnlfbr5QyTNPeaE8nK1kCv2e6Iq5dAq+dzwqPMk5mSdA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798063808;
	bh=vHCoXyr72Ojliv7vM3OndUYQVY8hSwp8eAPgfvbFyHQ=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=qJX91s8N5MPIKYMIpAG4esFfjT8YKYb/FUe53t1caQr13SwL25ZSpVdbIY/qdt/ua
	 PEuW2CTjMx36mCOCKPOakVG49DF9pyQyb1QaCCg1h+nHsrciRffagOwcl6z410rGLm
	 MfVYQnuJ6nwVNv/SsAZwZ1ht/OXZGYjC1AxILK8QBqoGq0Y23QELPKR/cihW5zSycI
	 QAlIcRvvKNBFxDpKrHKvsLFvS7rN9dMrSiVnm346r/pGcfkadLTgibkbUfj1+oV/Oz
	 jzn2TZcEt5fehOqTILcTmUBzW7ujqKSOpBR0wQUsaO6BLK9FdHK3GSc9dNR1yso0D5
	 zOF1RIxKM73aQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 22C6880FF2;
	Wed, 23 Dec 2026 22:10:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DC4F33F9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:10:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C17FA608F0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:10:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0Z7agx_VVPzO for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:10:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E353F608E0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2a; helo=mail-oa1-x2a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=OGKqRnDb
Received: from mail-oa1-x2a.google.com (mail-oa1-x2a.google.com
 [IPv6:2001:4860:4864:20::2a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E353F608E0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:10:03 +0000 (UTC)
Received: by mail-oa1-x2a.google.com with SMTP id
 586e51a60fabf-475920b9ca2so775032fac.1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798063802; x=1798668602; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=1xE38eGQFUKrRZ47I/W4FkbjhxMN0F1FKcrubVB8en4=;
 b=OGKqRnDbT4xBZnBkGy2Kb/MPotQ4+a2//2xYEfiqgxjn06bxGgvnhvqGwRitY3p2IW
 mrRe86Htd+z4KcJvQL/iBc+PKuHt+IyKH7G9WLJbRpw8Bj5+Foh/LZxjZbR4mmhuKP+J
 iGp/F3CCNQUfhTltYU/PNN3+nrUD+e11Jo3EOVBznAtbU9P6Zpclc3HVn9Mb9s1IoRjk
 9GoENZzdZECZO+XQFpZAroQFSCxa4cIYN56nYi3GMYNxdnOM+ytRXDXESzi4unQE5gQd
 OJbjFGj7pA2at6ezOum9IMyUalAkB7EUVBOUOkcxhWAu7CppMJHTyUQlQ43BEA2K4ziY
 Ba8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798063802; x=1798668602;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1xE38eGQFUKrRZ47I/W4FkbjhxMN0F1FKcrubVB8en4=;
 b=jZN4jkgik9H6RAUQd5rxIlIOhZYx3cDZFFk/WmMU1GOJGf8fdD+0UoI4jH7TWnSQCG
 N6xand7PD7MFxb5ZBoQkvW9mFOa4uSnT/xAmbxQ2hpmsw7JCUKaKnYS+RXvWaykcpRt6
 lBqBg5eAJrjZs0YPYgHWj+6Bo2c998vz5gmuN9B7Sfz0ZArrJNTjNEp12czNmD/A6nwJ
 mwVGNo2VSD+YmEemti4Vm2vxUhrs0XjiGCUOU5U8iEXcIKG4HqMqRrRp57eY9je4PmZ9
 DxZNAnxe1AoVDOBQs9rBNolTsouniBH+AePkJDWBOqNI3tZahETym4GIoMbQwbLywLW9
 /41w==
X-Gm-Message-State: AB4q+uHmcDOr1dR2vjQU3Xge+qMXM/bqoFsnLdEQts5m8Fke1WxMXI4C
 0y+xB3KY4AUi0A0V1qo51EOIkXbu+2zqcOXwUdBkCn8fONX+dnhh/EN41oRhk8/V
X-Gm-Gg: AZFdTZf4XHJZZkJE6xB+oyGYtrZdxVGq1LM8QN+W5AwPY7/CT5bABEe9gzsgM6c1ht0
 w4j18Zh2zlIpO8y5GyQHK/jAOtyYOnu+qB6ApM4+KjQ/20EcsBgDL9JLLzDUkxiazOQ4uy2HfAR
 d6F6ador9M5F7/fpI+O+V8AeaxG/ZbUnMKas8okL7OxKiyC5/mI0Hnxxq+EvaE1YZKNYFCJ/GWV
 9ffRvDlcCwwlpsFPq5nlMlGwU2FK27YoID1yuXxzZCk3NhOGH2uVIdNOvlpz3yJ4WPmHm1rjNh0
 sOM2nl8vanLU5NCIC7cBKqZbohKpYYtPNA4unlwQlgzG9JN9NHa8tY3+2ukEo+sAXxgjP0YwJUB
 bmopQbo3aJq7CHmfQG2ljS/d8i1jvhQp6VcowatYjGhoSZFg6H2J6doh1nVDCp2CXZH4mW7ghCP
 xF6C3xIVkANnbC1BV+WWsVQMEb+xSKENrrWMOEJwVC6j6PG2UoQwxDEfgRaPtdgN8pRCPlDJoQs
 DLLXofzfQnMG1UKFr8BLeoklmnNpV7AvIVgPH+Ii5GPOkpkR+hB4ZuRrHYOwrUfAR3EzCQVnVoM
 ptpN94wqjZC21X2dqS8s6bte/dw+mk6h+KCX3O7UyRHYK4ofkWrc5cRRtTcwj8UB0BPuWdBa/9g
 JxySRwPpAriTi8zbgdAPtS5GqQtPK1HHX9TOi2sbde1u9p7pUeS0N/OsJRRsUcz3N78wgn764A7
 UtF8NR4orMWVunJs//rU25ToDKfgNDO2w7/CAh8VDfvLQ8GuKB1JqzR7UI8suXM5GGSsVaEFg/e
 r5y8485KvEDSHW1E/wzUjin
X-Received: by 2002:a05:6870:d411:b0:514:5ca:9b50 with SMTP id
 586e51a60fabf-51a76b3465cmr5850237fac.21.1798063802495; 
 Wed, 23 Dec 2026 14:10:02 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-5227b135d87sm1611579fac.10.2026.12.23.14.10.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 14:10:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 15:09:55 -0700
Message-ID: <20261223220959.552929-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/5] package/pkg-meson: share Meson setup
 options
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Xukai Wang <kingxukai@zohomail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Julien Olivain <ju.o@free.fr>,
 Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>,
 Guillaume William Brs <guillaume.bressaix@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Woodrow Douglass <wdouglass@carnegierobotics.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Romain Naour <romain.naour@gmail.com>,
 Fabrice Fontaine <fontaine.fabrice@gmail.com>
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

Move the host and target setup options into reusable variables so the
Python infrastructure can use the same defaults for meson-python.

Use -Dbuildtype instead of --buildtype to match the spelling used by
meson-python. Meson rejects both spellings in the same invocation.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/pkg-meson.mk | 43 +++++++++++++++++++++++++------------------
 1 file changed, 25 insertions(+), 18 deletions(-)

diff --git a/package/pkg-meson.mk b/package/pkg-meson.mk
index f2efbae2eb..5f7eed9edf 100644
--- a/package/pkg-meson.mk
+++ b/package/pkg-meson.mk
@@ -90,6 +90,29 @@ else ifeq ($(BR2_SHARED_STATIC_LIBS),y)
 PKG_MESON_DEFAULT_LIBRARY=both
 endif
 
+# Meson setup options shared with the meson-python backend.
+PKG_MESON_TARGET_OPTS = \
+	--prefix=/usr \
+	--libdir=lib \
+	--default-library=$(PKG_MESON_DEFAULT_LIBRARY) \
+	-Dbuildtype=$(if $(BR2_ENABLE_RUNTIME_DEBUG),debug,release) \
+	--cross-file=$($(PKG)_SRCDIR)/buildroot-build/cross-compilation.conf \
+	-Db_pie=false \
+	-Db_staticpic=$(if $(BR2_m68k_cf),false,true) \
+	-Dstrip=false \
+	-Dbuild.pkg_config_path=$(HOST_DIR)/lib/pkgconfig \
+	-Dbuild.cmake_prefix_path=$(HOST_DIR)/lib/cmake
+
+PKG_MESON_HOST_OPTS = \
+	--prefix=$(HOST_DIR) \
+	--libdir=lib \
+	--sysconfdir=$(HOST_DIR)/etc \
+	--localstatedir=$(HOST_DIR)/var \
+	--default-library=shared \
+	-Dbuildtype=release \
+	--wrap-mode=nodownload \
+	-Dstrip=true
+
 # Generates sed patterns for patching the cross-compilation.conf template,
 # since Flags might contain commas the arguments are passed indirectly by
 # variable name (stripped to deal with whitespaces).
@@ -158,16 +181,7 @@ define $(2)_CONFIGURE_CMDS
 	CXX_FOR_BUILD="$$(HOSTCXX)" \
 	$$($$(PKG)_CONF_ENV) \
 	$$(MESON) setup \
-		--prefix=/usr \
-		--libdir=lib \
-		--default-library=$(PKG_MESON_DEFAULT_LIBRARY) \
-		--buildtype=$(if $(BR2_ENABLE_RUNTIME_DEBUG),debug,release) \
-		--cross-file=$$($$(PKG)_SRCDIR)/buildroot-build/cross-compilation.conf \
-		-Db_pie=false \
-		-Db_staticpic=$(if $(BR2_m68k_cf),false,true) \
-		-Dstrip=false \
-		-Dbuild.pkg_config_path=$$(HOST_DIR)/lib/pkgconfig \
-		-Dbuild.cmake_prefix_path=$$(HOST_DIR)/lib/cmake \
+		$$(PKG_MESON_TARGET_OPTS) \
 		$$($$(PKG)_CONF_OPTS) \
 		$$($$(PKG)_SRCDIR) $$($$(PKG)_SRCDIR)/buildroot-build
 endef
@@ -179,14 +193,7 @@ define $(2)_CONFIGURE_CMDS
 	mkdir -p $$($$(PKG)_SRCDIR)/buildroot-build
 	$$(HOST_CONFIGURE_OPTS) \
 	$$($$(PKG)_CONF_ENV) $$(MESON) setup \
-		--prefix=$$(HOST_DIR) \
-		--libdir=lib \
-		--sysconfdir=$$(HOST_DIR)/etc \
-		--localstatedir=$$(HOST_DIR)/var \
-		--default-library=shared \
-		--buildtype=release \
-		--wrap-mode=nodownload \
-		-Dstrip=true \
+		$$(PKG_MESON_HOST_OPTS) \
 		$$($$(PKG)_CONF_OPTS) \
 		$$($$(PKG)_SRCDIR) $$($$(PKG)_SRCDIR)/buildroot-build
 endef
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
