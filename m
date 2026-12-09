Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1CF606A32F
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 08:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CMG6Kcs0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/UcAdx+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 71C2D40581;
	Wed,  9 Dec 2026 08:14:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HqiXizVe7y3R; Wed,  9 Dec 2026 08:14:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7E72A40561
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796804084;
	b=iKZUAtRcBVPDTVdrkBoHv51unevpMPpBD6q84EaZaHU5jTZaD0HMJryWqFDBfXROEmnm
	 80+hktcEB/kWZZJV/WkWjGcJAyPeEMdrjL66UQa/jQpPJW7TkAvzMGvXRv1lXLMFjyzr1
	 DnPuVKLT9Vqb9y3udKiIl3DOaqlt2XXX7cdsWF/xjR6+DUboTf8i1r58YV5d1JUpqJJ7z
	 oW5tlsPkj6COnTA5C42NS30lJKKsfLHLNuCY/FnCkTE+QViQFFm/Shg3HOo34CuTEmvzJ
	 Vsq8j5OOGzp5aahvRlvL5GdS5O/swKU27fHmYT9GWlaXVJyzNPrXbo00OgDYswc0Iug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796804084;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=gu/uMomwAYjefEXngPoX4rtUntw0M0o30D2p8P3lMT0=;
	b=HY3661UnOzD9dVK4XeXIVKz8HLoSDwy10HBNPuD2VtiZNPeaARBqEDG+RPzRSHy05ouU
	 jdhwdYOGxmWyVBLf+UVys6nuQNHLeP+LFLDktXJ1smI32MSvOYnUa9yosalRz8cqJW+p8
	 w6oPntFTiuP2YnJRZ8ClT+ha9cjXs4AIOitSKZjhS2qtMpfMYzd+T6Cg07QDWr19/gp/0
	 DT3w2imWrglb+TspWRLsagvYPHrRwsq7Gh6sXZRpwfSlouneEJJAQV+0MgxsQokYGbZu/
	 YwQMFof3o2rjKT4ywjrlON/t59g3a7umOR3oonQxnWpQxBpgbbeJlIAaGJmAU13fGrQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796804084;
	bh=gu/uMomwAYjefEXngPoX4rtUntw0M0o30D2p8P3lMT0=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=CMG6Kcs0lDpgqfHFjF+vVtSfSgr4RF3W4tt6bdr9H+PGUHTHjE0Zl11I9OGcg9ebV
	 FfXx0aA+w/6NXBLYonGxwoHoiMIcbBdmAhbXpy3XkJjATZbyuEj2lEefTYIiCLPMA4
	 ATz1ardipXgyoNXndqbTgzkl9g4hoiFPdC98KVYawhUiFn//YC4Vui+c7AkFA8USuz
	 StUkpmIcdF6BGDgPtcACdo8iVLVANjwzBtarFNWe+BwjAU3tCQJklS1/kTs9UOemK/
	 o2PQtqimr4zvWOWZO/01kbpUMxhg2fL0Skkm/Vi2xlXu1QQuAzJAoCwTa+P96qcdgY
	 TtlRnlxd4T/WQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7E72A40561;
	Wed,  9 Dec 2026 08:14:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id EB3451C6
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 08:14:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DC8D3608A9
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 08:14:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cvo5dKzWoLeS for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 08:14:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B58C160879
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::136"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::136; helo=mail-lf1-x136.google.com;
 envelope-from=pavelboshko@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=p/UcAdx+
Received: from mail-lf1-x136.google.com (mail-lf1-x136.google.com
 [IPv6:2a00:1450:4864:20::136])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B58C160879
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 08:14:41 +0000 (UTC)
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-5c39bb7c053so503844e87.1
 for <buildroot@buildroot.org>; Wed, 09 Dec 2026 00:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796804079; x=1797408879; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xO2I7oSFjaRQ+uL4Nj7KeaPy4Vr572x8O+aBoDbMWdg=;
 b=p/UcAdx+nuvRp8Rdp9fWBZ9+6gCmZn6NQNoz+QVpmbUnii8hmABXPQsMrpJFfc+eLO
 3Hovnr9IXZtYglSZIwgrvLjzBSUOPJxdQSbvPFswIjbYBim8ZYy2JZbDPgO7r9N6DYcg
 MVZnw17nF01OmMo6BU7+MKROrF+UrLAlJhn8rea8Xo+quaGqgac6nsqlzlzuYBzOrIrx
 GLX/1B9g7ig6flzZ2MvY29FjeZyCcEczpTRHNeyFK7Kbk6l3nX/38RXmjJ/cmHMEBjvI
 QKrTqmsS+A5rxEJTmLqXRRV0Nkjcd0EBWSycvpXR870RI4eQVM026kveriM99YXuShEi
 sGIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796804079; x=1797408879;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xO2I7oSFjaRQ+uL4Nj7KeaPy4Vr572x8O+aBoDbMWdg=;
 b=Wn5B5anMRhW60eIOOdRJV8hzSLo2xsXswrr+5y4hWPtP69a2d6NGVJ5we3G+lbjKCa
 My/bSon4BMMF2xjBthYZFxGAIp/wcQCTlm7OTjeji5jzxxyeNn3wHPluk+mLYKLVMO6r
 6jplAK3WYDNIbNg8bZom8l6+D1OPlT2kSTtSwGfURM3aN4gqJ4jWkYPeBWAqdYyJIAaj
 LxNhRLog1x8CuJ3qOBw3wQnO4P3Uab81OY+CLV2NSKYs5uhhRcMs1MwVVS+RCLlllF47
 /0QB1jfr3XlfGTmby3WBZvkBfmlknktnEL5GNLLOrI9CicEelN7TKU4QVUCmxV9Hm5Ld
 C39Q==
X-Gm-Message-State: AB4q+uH+x3gj/Biw1auPww14mxqSGAtIVZ62QR3PCgmD+g/PVzblSxgU
 cDYOiIosSnVtnXV5wIvi3q+6BiFms+bSTl66u1P5uIFvv+5ktQFQrxoUIwkQm6P2
X-Gm-Gg: AZFdTZcDgPSSnH1cmUu1grewXpMBcRGPlZRvZy8hbjll9O6k9DlUKpG3CTy5AjTB8T6
 r/pUsZMNUu0GDNgQKQnxu1ZU8yp666Pkix/3xK0l9/8+m4NQQ0jQvt6dH2KtjUZlN20oncopn5u
 odcZS3s4zonmgUATzu3a88NsCJptQJvdDw4ZgFjxb8eTEHzYw8Q/bN68gd9TYmWCMhQW5pP5zxe
 ojcBS9eVagSoobL9rtCQ3XYOlT6l5b/na6ziXy3C+k5+3rGrCvB+tNRvKUJPpHh2aVH5JIcCb3x
 JK4Rb5lM/Vs0uBVyIBtcWiPFYThakKQeeG4ykvzDnRprDzFcVIlFKBdRsPJEBXRAum3EcKzSXoy
 kQbgFMBy1b/9HQsXadqS1C1PuFlvTJ2WwN99fGToNjZ70g3zqc6cShgHq88VX2ep2/3e57oGPiH
 n0/78LCq2ePGINRnD8hVkvS1c7jW9C5xCA2SI0F+k+3HDnGduo9lvUttchIX9v1s8pPL5zQsfKG
 dbbB2scLNWoRE4KG7ipB7HQkY74RME/QD6cIGGHiT0+Nd3N9+TK7tTzgYKY4t3XsnX2kiutsuGj
 6jcMGMDt+bafYanQTRldN74ZGahjn9z4HsaXQ6LMi9ZA9Ks4+Ag4FUzfEDcAkEz664pDrnsGxFU
 LtNOktpL4B6fF8PpxHHTxwZIMr4o=
X-Received: by 2002:ac2:4e06:0:b0:5bf:a172:db47 with SMTP id
 2adb3069b0e04-5c3b4b2f58dmr555214e87.16.1796804079143; 
 Wed, 09 Dec 2026 00:14:39 -0800 (PST)
Received: from sdnb-mac-00314.sberdevices.ru ([149.126.100.146])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c3b4619b4dsm406015e87.70.2026.12.09.00.14.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 00:14:38 -0800 (PST)
From: Pavel Bozhko <pavelboshko@gmail.com>
To: buildroot@buildroot.org
Cc: Pavel Bozhko <pavelboshko@gmail.com>
Date: Wed,  9 Dec 2026 11:14:31 +0300
Message-ID: <20261209081431.10540-1-pavelboshko@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/cpcd: new package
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CPCd is the Silicon Labs co-processor communication daemon. It lets
several protocol stacks share one UART, SPI or SDIO link to a
secondary processor, and installs the cpcd daemon together with
libcpc.

Signed-off-by: Pavel Bozhko <pavelboshko@gmail.com>
---
 DEVELOPERS             |  3 +++
 package/Config.in      |  1 +
 package/cpcd/Config.in | 16 ++++++++++++++++
 package/cpcd/cpcd.hash |  3 +++
 package/cpcd/cpcd.mk   | 21 +++++++++++++++++++++
 5 files changed, 44 insertions(+)
 create mode 100644 package/cpcd/Config.in
 create mode 100644 package/cpcd/cpcd.hash
 create mode 100644 package/cpcd/cpcd.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 9462f8e5f0..0de7d29001 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -2703,6 +2703,9 @@ F:	package/umtprd/
 N:	Paul Elder <paul.elder@ideasonboard.com>
 F:	package/raw2rgbpnm/
 
+N:	Pavel Bozhko <pavelboshko@gmail.com>
+F:	package/cpcd/
+
 N:	Pedro Aguilar <paguilar@paguilar.org>
 F:	package/bdwgc/
 F:	package/guile/
diff --git a/package/Config.in b/package/Config.in
index 49659b007e..1ec26a9fce 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -480,6 +480,7 @@ endmenu
 	source "package/cbootimage/Config.in"
 	source "package/cc-tool/Config.in"
 	source "package/cdrkit/Config.in"
+	source "package/cpcd/Config.in"
 	source "package/cpuburn-arm/Config.in"
 	source "package/crucible/Config.in"
 	source "package/cryptsetup/Config.in"
diff --git a/package/cpcd/Config.in b/package/cpcd/Config.in
new file mode 100644
index 0000000000..19c48c0368
--- /dev/null
+++ b/package/cpcd/Config.in
@@ -0,0 +1,16 @@
+config BR2_PACKAGE_CPCD
+	bool "cpcd"
+	depends on BR2_TOOLCHAIN_HAS_THREADS
+	depends on BR2_TOOLCHAIN_HEADERS_AT_LEAST_4_8 # linux/gpio.h
+	depends on !BR2_STATIC_LIBS
+	select BR2_PACKAGE_MBEDTLS
+	help
+	  Co-Processor Communication Daemon (CPCd) lets several
+	  protocol stacks share one physical link (UART, SPI or
+	  SDIO) to a Silicon Labs secondary processor.
+
+	  https://github.com/SiliconLabsSoftware/cpc-daemon
+
+comment "cpcd needs a toolchain w/ threads, headers >= 4.8, dynamic library"
+	depends on !BR2_TOOLCHAIN_HAS_THREADS || \
+		!BR2_TOOLCHAIN_HEADERS_AT_LEAST_4_8 || BR2_STATIC_LIBS
diff --git a/package/cpcd/cpcd.hash b/package/cpcd/cpcd.hash
new file mode 100644
index 0000000000..acf1d63e6b
--- /dev/null
+++ b/package/cpcd/cpcd.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  70bb3be6a7e05a447d0827813b238905de3f639547a9a3b2f82be9dd01c29129  cpcd-4.9.1.tar.gz
+sha256  09e876c51563cc0a8c046ad468aeb7c2950a2e63c67466980c6fae3acbd131e8  LICENSE
diff --git a/package/cpcd/cpcd.mk b/package/cpcd/cpcd.mk
new file mode 100644
index 0000000000..299ac078a4
--- /dev/null
+++ b/package/cpcd/cpcd.mk
@@ -0,0 +1,21 @@
+################################################################################
+#
+# cpcd
+#
+################################################################################
+
+CPCD_VERSION = 4.9.1
+CPCD_SITE = $(call github,SiliconLabsSoftware,cpc-daemon,v$(CPCD_VERSION))
+CPCD_LICENSE = Silicon Labs Master Software License Agreement (MSLA)
+CPCD_LICENSE_FILES = LICENSE
+# libcpc is installed as a shared library: the upstream install() rule
+# has no ARCHIVE destination.
+CPCD_INSTALL_STAGING = YES
+CPCD_DEPENDENCIES = mbedtls
+
+define CPCD_INSTALL_INIT_SYSTEMD
+	$(INSTALL) -D -m 0644 $(@D)/cpcd.service \
+		$(TARGET_DIR)/usr/lib/systemd/system/cpcd.service
+endef
+
+$(eval $(cmake-package))
-- 
2.50.1 (Apple Git-155)

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
