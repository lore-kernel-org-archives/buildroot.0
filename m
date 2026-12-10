Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745B9606A325
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 15:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JFnuZqW1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXTlgniO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4827940B46;
	Thu, 10 Dec 2026 15:10:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EccHTp9ZI4w0; Thu, 10 Dec 2026 15:10:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 59459406B2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796915431;
	b=b9kyb8HaOBH8YkkWIUPkk5eRUfl5v57/mrM1oMOX4BoSLcPz1xAiT2bdeIw2mKPtHBVE
	 FEtyLI+YfhwvvudzRhq8TMeS3fdncgkZZmYFJhO7xMzTZk/XLsqdpHjBYa4EUsgzl5Hmr
	 dkw/0rpwRfxhLwEsQb8HT+d1ZI2Amb+vewtj8dRJrcflqDtxRNnb14Ny6Ph7rTdq6Pq/F
	 QN+aYN5nyqJdT4HjoHwyvBuXUpNmxuzBalaGJUAaJn58VLxtxs8BUwj44XG1gfIFjj+Xx
	 1Og0QNRXyWdWOLycBpAykuZjqg7lBqTsQeMCTl7uY1qCMMZSqgl/t07qhCasHaWOymw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796915431;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=CUSoYYZ53d0PeQVhKRzWRQ+knBDXLokAcbtqKSkETPM=;
	b=niwhwGQnR5maxE+mAnSAnKTBhazH0TJXzKv+b6rtVeyB+ufKDtmXYdnK/m6L7SCgI5k0
	 1h0EAGdMMqsGeYII7FC0GKAUC2RkwJ54g70OaPYB0k1NSph1fXtxPTWyiweSjTMCeYtzl
	 0V/b11Sivw0Fi39dhu4u01jJNqkNSFPPnBjhq3jKb3A23OczkCVU+Q+BVrezX+gTL0eB1
	 X/gMl8mZQKvfHji9MWg5OT+kXSOjPv/7cDc1DYBYP0eQcltgq0Pzh9vNcYBEzvxqYDqVC
	 g9OWxEl5Geukjqzw+BNj2XDJhcCxMeqI0yFcXKbkbALQYe86K6c/CdFabuqo6nvLlZA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXTlgniO;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796915431;
	bh=CUSoYYZ53d0PeQVhKRzWRQ+knBDXLokAcbtqKSkETPM=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=JFnuZqW1Z16MY1FOb83pV/Or9QoRC0PRZKcJeMeh6K4dz4mS3eW74vl92YRRU8r+L
	 GiPgyGefn77X4qAx1c/6kUQlaXK/1Nc7/2uZOOIhIvR9//s7BlmOxQU1NA7Py5hKRe
	 SYlRigakZefFXz7Srduyeap5eJbNA+sCWAALf4J14j7nCofjVE5sEZFf4odRJYdu/o
	 lyz9Lmomwmykm6O3XapF4JUcUlHRUL+/gkzudHjyTIBFxl3rizmeoWFDeHEL6oASTM
	 bbj8iD/U2kDG8lxnGsA8L66uJgIc73VNpMN4DbAnG5PCID+2z0Bm4oCA6heTTzVigW
	 1DM+K/Rq71kRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 59459406B2;
	Thu, 10 Dec 2026 15:10:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 48253478
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:10:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3A12C406B2
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:10:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iKLYERBYzDJE for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 15:10:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0F9D540645
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=LXTlgniO
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0F9D540645
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:10:26 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bc1e2f1123so8805155e9.3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 07:10:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796915425; x=1797520225; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6M8mw6xVMq7qPicnUSJUcVDo3msSNwIXPJcnbuJwuak=;
 b=LXTlgniOm0xoUbrQZYUsbcEjBLpbzD0V6rtEaxSxwiqxEYKjk2mcWYpckdS+ZjuaxN
 tut7LEvoJj4YEYDLEijWLc61Bxe6+rxn6UN739BB/+ou7w1SULnkD5fn4H/DUl/jb86z
 p8w7JAdoM2YtQ9TWccigKwc24Q6oVQUFq8+QbunsdxoJvi3dt7xb+o32938avnFeRr+9
 vjtDZHyNOj2hhXCDhiBvly3XdX7mTTlmWpAOBi2p+rp0/UxgrTsb14baP7W8FcwRNFlZ
 uVdv8nDPTLjbUC4fBFTkxHsTO+1kkrDKKwmWvtD7V7Y5qliw35ZFPhkOfLZ4FLfTnO39
 QoeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796915425; x=1797520225;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6M8mw6xVMq7qPicnUSJUcVDo3msSNwIXPJcnbuJwuak=;
 b=Ban0cVjJaHjRpjOTHuB3iv/8gEYC4ybAyYf/zQtxwaP4Dle3xXlEIGvgxgBHYSjKqH
 Qcqk+c/2RqkCibqecUSwjSq0yCHzYowMwRiqIjavGGD0wCYR13Do9GcNEIawCE3YF3zT
 bhdUJhkphYib4k0oHbqKcrFe4oaoEoqRW5s9fBGXul8cVuLbzulyA0r88D98TCbKnAAS
 8q6p7/ElIfncdLToVP9e9vll6ZR0v0vd/FujsC+gneG/pFZYWOuW0+Ir7WCYrYjMAr2M
 yo9moRhz5J6ZWBDarhba8aXMc9BViu5lAX0x4v+WSvtK9oBLnAsIQHK2tU0fRMiM0m58
 vtzA==
X-Gm-Message-State: APuU4Z9yfPk5sZhOmBYy8AoFI+oiuJp9Mxw1J5j8kulg+J6oAG3TJxU/
 FTHfX/iATipTH0zMxoHsU27wRtPz0uhCZQ0yzhCTSnmJSET7Wduhv0nS+0j3ZTZmhTU=
X-Gm-Gg: AZFdTZc4EkP5KHYe/A5YA/cktdMuqElJzQ2LrTtQedWqvCDn2CITRrqn3KieWq49Hkq
 FCgOgzvPykNs1ABIaQeX+G1lZXh4SG3NXoi5UvnRdajFFXkNK6HkRGb6gSKNNP3oR982B7l8OIM
 p+cb3O2G7JbYXz60hPWt/PA7SsYHPaPVdGvnAck9TE04fBsMwcZSXv/YEPZt4/8Ztbw3dTQJS40
 GKnRzttAUN4QVfDII/HnoVhxqPXSQ0qspFROgplDyT7flQMYsrBk18QZGxqkvoUpgk+6iZmLXB1
 K8bxMGwxUvq0IPniFg3fyYEu9sm9L/6XE94o4pTnnTKwWQYVm0SNcdkdXzjJ6AHKgbCX3IShY5K
 57/s4B1JioQewqZmAqohPbM8b0VtJdwJY1LsQV7HCTc76+7ionifXYVTKlEL8gw2x81NTVFwj95
 zvBW1tSAvSsjS4cgpaCHXmyaVmtPJGUQe9hfzZ4TCmGRNk+AdXActqpGKA6HElHq7/4sQWVHMBg
 LEy7vgBl1yOzcF2HfM8PvsQgKkrrKuO88KgRoU1fqu6zobvvFAw2Ez4/0u8lnCibnYW94eAPZGO
 ksraJsTIalZWmFiiACN5NiGCI6N+db61Sy9Xoe9o5hCL8sL3zaSh
X-Received: by 2002:a05:600c:8b10:b0:4bc:5e8:80ea with SMTP id
 5b1f17b1804b1-4bc0ed192bemr120060275e9.18.1796915424519; 
 Thu, 10 Dec 2026 07:10:24 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc19de62e7sm62908995e9.1.2026.12.10.07.10.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 07:10:24 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 16:10:21 +0100
Message-ID: <20261210151022.2419640-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] package/libraqm: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>, Bernd Kuhls <bernd@kuhls.net>,
 Julien Olivain <ju.o@free.fr>, James Hilliard <james.hilliard1@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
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

Raqm is a library for complex text layout: bidirectional text,
shaping and script itemization. It uses FriBiDi, HarfBuzz and
FreeType.

python-matplotlib needs it since version 3.11, for text layout.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 DEVELOPERS                   |  1 +
 package/Config.in            |  1 +
 package/libraqm/Config.in    | 19 +++++++++++++++++++
 package/libraqm/libraqm.hash |  4 ++++
 package/libraqm/libraqm.mk   | 19 +++++++++++++++++++
 5 files changed, 44 insertions(+)
 create mode 100644 package/libraqm/Config.in
 create mode 100644 package/libraqm/libraqm.hash
 create mode 100644 package/libraqm/libraqm.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 569d5e475b..8f8aec7404 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -245,6 +245,7 @@ F:	package/libb64/
 F:	package/libdill/
 F:	package/libkcapi/
 F:	package/libp11/
+F:	package/libraqm/
 F:	package/mender/
 F:	package/mender-artifact/
 F:	package/mono/
diff --git a/package/Config.in b/package/Config.in
index ba36f00707..0d18c7575e 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -2363,6 +2363,7 @@ menu "Text and terminal handling"
 	source "package/libestr/Config.in"
 	source "package/libfribidi/Config.in"
 	source "package/libiconv/Config.in"
+	source "package/libraqm/Config.in"
 	source "package/libunibreak/Config.in"
 	source "package/libunistring/Config.in"
 	source "package/linenoise/Config.in"
diff --git a/package/libraqm/Config.in b/package/libraqm/Config.in
new file mode 100644
index 0000000000..727580a540
--- /dev/null
+++ b/package/libraqm/Config.in
@@ -0,0 +1,19 @@
+config BR2_PACKAGE_LIBRAQM
+	bool "libraqm"
+	depends on BR2_INSTALL_LIBSTDCPP # harfbuzz
+	depends on BR2_TOOLCHAIN_HAS_SYNC_4 # harfbuzz
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_4_9 # harfbuzz
+	select BR2_PACKAGE_FREETYPE
+	select BR2_PACKAGE_HARFBUZZ
+	select BR2_PACKAGE_LIBFRIBIDI
+	help
+	  Raqm is a library for complex text layout. It wraps
+	  FriBiDi for bidirectional text, HarfBuzz for shaping and
+	  FreeType for font access.
+
+	  https://github.com/HOST-Oman/libraqm
+
+comment "libraqm needs a toolchain w/ C++, gcc >= 4.9"
+	depends on BR2_TOOLCHAIN_HAS_SYNC_4
+	depends on !BR2_INSTALL_LIBSTDCPP || \
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_4_9
diff --git a/package/libraqm/libraqm.hash b/package/libraqm/libraqm.hash
new file mode 100644
index 0000000000..cf9dab8033
--- /dev/null
+++ b/package/libraqm/libraqm.hash
@@ -0,0 +1,4 @@
+# From https://github.com/HOST-Oman/libraqm/releases/tag/v0.11.0
+sha256  3d0add115f7d4a9410d3377462ed3c05e86342193ef984183e4380e3787b2d4c  raqm-0.11.0.tar.xz
+# Locally computed
+sha256  f6baa5c872ed0c35cde377735f930d97a23e08065d87cf34d766b3aad5beed1e  COPYING
diff --git a/package/libraqm/libraqm.mk b/package/libraqm/libraqm.mk
new file mode 100644
index 0000000000..be10652d67
--- /dev/null
+++ b/package/libraqm/libraqm.mk
@@ -0,0 +1,19 @@
+################################################################################
+#
+# libraqm
+#
+################################################################################
+
+LIBRAQM_VERSION = 0.11.0
+LIBRAQM_SOURCE = raqm-$(LIBRAQM_VERSION).tar.xz
+LIBRAQM_SITE = https://github.com/HOST-Oman/libraqm/releases/download/v$(LIBRAQM_VERSION)
+LIBRAQM_LICENSE = MIT
+LIBRAQM_LICENSE_FILES = COPYING
+LIBRAQM_INSTALL_STAGING = YES
+LIBRAQM_DEPENDENCIES = host-pkgconf freetype harfbuzz libfribidi
+LIBRAQM_CONF_OPTS = \
+	-Ddocs=false \
+	-Dsheenbidi=false \
+	-Dtests=false
+
+$(eval $(meson-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
