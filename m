Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EDD606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 14:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YojLKtqa
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B9E2E8110E;
	Sat,  5 Dec 2026 14:03:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3Cw9nwGXg5zt; Sat,  5 Dec 2026 14:03:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E1596810C2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796479402;
	b=BIkLqAYkXMw17vlsNZcDeIiaDpbkf1RzneiQDn+fR84n6P0EfUZJzjc87GSOLWjeuhks
	 QnaO26s5LEbh5NSzLjF6/XLiaqnPAx87OKkr9hKWElRUwxHm/NIHNyGBeH7S7Ap0WSmXt
	 cDksnEZd6ZKpYNyHAVxwhhxNAb+T43bIaEr5w2NqWgUwtRq5qyFSxGKsEsWQm1wdKUYYn
	 4N7kYuht6zl+89X/aBST5fe2NbAJvwGLvXMlRkQHlm1nWXVTWVBdebTKY3dQC4RKzDnxg
	 KkdvzEbhwx4OeukZT3sqj6RnzJIuqUoqunlPgegYifHzmIxZo4fAml1x0kPG4Dzo4Kg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796479402;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3ijBZBt1ep+j3UBXvwMyrsOiR+f4V3oW2JWeskA3FBs=;
	b=QIXJzJCl5RVWhjGkrH0U8gFKsxr82OS7v+d8Mt6O3AcRHaB7GAbMajIWSVU1A1cbrUVT
	 /kL0qzMCBdfFoy5iZQJ88SpOvBFbOyF69KT+GWrIAQ3CXdjPAsfaLEaOjcs+UHL7JFNXy
	 y+o+xJjFyKTtjcRfxoFjUSNSuTae1PHeNnr5lY5xFktLg3m3jIJmGxFCM4qSaaXhKtqGc
	 RJgXL6qpkk/T803zP5fM6Nm1PQqyoAi5yKk+cJ0SRB9H6BJiqqj7+D/exF1CD1HmV/Vvg
	 1e7F8WOh17e2O+6+Y0XCbzuFxRKCrGYj7yzbjuoikDbLumB1WYeQJ5ODZNID7csYdbw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796479402;
	bh=3ijBZBt1ep+j3UBXvwMyrsOiR+f4V3oW2JWeskA3FBs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YojLKtqaBZZA6yET6N0dNIbugfm2iuCQw+caoQeC38ucN6p62JW+CE5sA0BR9XpAe
	 jz6+juzBL47ymcoiF3t5hAVCYBKhV47Yh65Iu9lxNbsU+bPRQS8f7Wcuv2slEXkmZ7
	 AWasBJOMEKMFJx0beBXGr72So+1lSglB7RRwYZfvebiLg3jc/EMdBEUNmgw/peu5sv
	 6VkDRJTPRfPpxS9H/CK42zyKzD1MGk0vuENaKBcpShOa5F2M+S01Eyd2+g+/YYFPKd
	 jAREe29zJgFpShQFL+AtCN4GcgBrrCbsd1yolb206XvzTJA6ayEwDlp8K+5Rw4MGp/
	 vc9pDGwSGcFbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E1596810C2;
	Sat,  5 Dec 2026 14:03:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 12E0436A
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0D510409BF
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U8GmHy6biP-p for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 14:03:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D82DA40985
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=209.85.221.47
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.221.47;
 helo=mail-wr1-f47.google.com; envelope-from=thomas.devoogdt@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=devoogdt.com
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D82DA40985
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:18 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so1592160f8f.1
 for <buildroot@buildroot.org>; Sat, 05 Dec 2026 06:03:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796479397; x=1797084197;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CejCqfsbyn1b1v1i5QmcW2gf0pA+D5iYeQTg/kQtTvo=;
 b=1dkZ6rD3NZDPhoGwuw0IY3z6PeFtGYxhPzzgCKy+1OWQAKNO4xv6/MZAcAqH2zNQct
 UZ5b+W+2WldEQrQBp+CTA3MnVIqBXTkdZmNSO2PMvIHhZ5aIbyppDeKTzwOV3HszqjSr
 PoHaUvkhKXsPYPyB3hpTNu72t1FAqUE8UgAHG0ylQzsVx1ow3yJFiKrN8dW1c8ngtCqk
 638ei2VekbhrW1DPPlv+mb2us2CPTcluizeaLVexf0x7ioT5rMDt2Jw6JcjTvCLfbG+4
 GNLsNSlnW+jgYpVPH5lPs569MakIZN92+QcV7KVqcIhQ52F2x0yLBABkpYQXjNtFclJ5
 UgFw==
X-Gm-Message-State: AB4q+uEM6BxoXKY2fipD9Gh8iIO9YNpmrpa9k37DBp+i0FoALhHWLLcc
 KPt6PrjaqsfgUHfVNWQzvNbnvBuiCwcmYsy/gDhhc7N3c+86l8ncMS+1t2eMLih6N++3kg==
X-Gm-Gg: AZFdTZdp2hWQ3xghGgBKNaA/n0v45pMmtDGzikY0etSxJelx4FD+Q/ftPPFAvR+IvGC
 95waTxssj98CluxzJVqzPvV7GejPSWsdEGTQ9Vp0caZ4HzucS57SiFKWylnbQ2yA8vNUuR1daZD
 jLOnFW1i8uuQscJP9sRstzo1HZImIJo30TDnwDI+OgJ0FqgSkjJzld85IlosD0g96r2ciz7Xg0L
 0NQaWnhjPp/oECOB/uWWowYkgnXa7cFcWogO9DW8n4Vfws/3JF8gP6rijX4w1qiSTHPoGEQGxJq
 KDM1/TGLMKD4sWzNWkucj1dFy6kyzmuS1sSHP2tGSvBpiA6fBXIciYfhiZBcjRAkDMSTXv8nQ/c
 Gx2NcppGIcvlWstwZowGNbzgFW3bWzURR3hnvvbjcQqAWS952JQLiuYQE8gfxrW2tmLSSo1qM7/
 EK9MCv9f29HAZxj0UQ2B9Y9Bub7rSsJv7mPkvA5q4XhZSlntzE8qtFAI0+Vz7OpCDMiOyX4yj+t
 YtxoRCrJnuzA4xsQMCGBHk8hDPHO7Dajv6RF+Qg3iMWpcE4uYdzFOGfLBTV2JU0Qin1OS3FlCik
 ZcVPmM1m+EEiYSHqJbu3bMUX4PAYKYtUVx2q/95+wpNasstpi3SNaVlvyorZFWGuoAM08TJgPE9
 RVKiA7w72cvC7bqD8Ca4nMtaag8OM6v02CHegcrDpfG2yiBRROGUZ3MlzcQT3he0slw==
X-Received: by 2002:a5d:5c84:0:b0:4d1:6718:fe0 with SMTP id
 ffacd0b85a97d-4d1e8bcf31fmr10231003f8f.12.1796479396623; 
 Sat, 05 Dec 2026 06:03:16 -0800 (PST)
Received: from KORLIN44614.barco.com
 ([2a02:a03f:eb5f:fa00:c0cb:2a56:d41a:ab8a])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0f6sm9246756f8f.31.2026.12.05.06.03.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 06:03:16 -0800 (PST)
From: Thomas Devoogdt <thomas@devoogdt.com>
To: buildroot@buildroot.org
Cc: aperez@igalia.com, fontaine.fabrice@gmail.com, gregd72002@gmail.com,
 joseph.kogut@gmail.com, ju.o@free.fr, judge.packham@gmail.com,
 thomas.petazzoni@bootlin.com, thomas@devoogdt.com
Date: Sat,  5 Dec 2026 15:02:59 +0100
Message-ID: <20261205140310.2400263-1-thomas@devoogdt.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <85f2856a44d51d39836c38b1b475affd@free.fr>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 01/11] package/at-spi2-core: bump to version
 2.62.1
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Release notes:
https://gitlab.gnome.org/GNOME/at-spi2-core/-/blob/2.62.1/NEWS

Signed-off-by: Thomas Devoogdt <thomas@devoogdt.com>
---
v2: regenerated for 2027.02 release cycle.

 package/at-spi2-core/at-spi2-core.hash | 4 ++--
 package/at-spi2-core/at-spi2-core.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/at-spi2-core/at-spi2-core.hash b/package/at-spi2-core/at-spi2-core.hash
index bcf3de9a440..5704d0d8783 100644
--- a/package/at-spi2-core/at-spi2-core.hash
+++ b/package/at-spi2-core/at-spi2-core.hash
@@ -1,5 +1,5 @@
-# From https://download.gnome.org/sources/at-spi2-core/2.58/at-spi2-core-2.58.2.sha256sum
-sha256  a2823b962ed16cdd5cb1fc5365029fd218394d852acd4098b321854bd6692f6e  at-spi2-core-2.58.2.tar.xz
+# From https://download.gnome.org/sources/at-spi2-core/2.62/at-spi2-core-2.62.1.sha256sum
+sha256  cca6b6a86e4389d89b370288761ce2385ddeceb10c4412da78689bc30c88af2d  at-spi2-core-2.62.1.tar.xz
 
 # locally calculated
 sha256  dc626520dcd53a22f727af3ee42c770e56c97a64fe3adb063799d8ab032fe551  COPYING
diff --git a/package/at-spi2-core/at-spi2-core.mk b/package/at-spi2-core/at-spi2-core.mk
index 72703e923cc..a1e17a6e5f5 100644
--- a/package/at-spi2-core/at-spi2-core.mk
+++ b/package/at-spi2-core/at-spi2-core.mk
@@ -4,8 +4,8 @@
 #
 ################################################################################
 
-AT_SPI2_CORE_VERSION_MAJOR = 2.58
-AT_SPI2_CORE_VERSION = $(AT_SPI2_CORE_VERSION_MAJOR).2
+AT_SPI2_CORE_VERSION_MAJOR = 2.62
+AT_SPI2_CORE_VERSION = $(AT_SPI2_CORE_VERSION_MAJOR).1
 AT_SPI2_CORE_SOURCE = at-spi2-core-$(AT_SPI2_CORE_VERSION).tar.xz
 AT_SPI2_CORE_SITE = https://download.gnome.org/sources/at-spi2-core/$(AT_SPI2_CORE_VERSION_MAJOR)
 AT_SPI2_CORE_LICENSE = LGPL-2.1+
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
