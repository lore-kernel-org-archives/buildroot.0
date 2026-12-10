Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC21606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 16:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Nd1urTJe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ix+koLHD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 11CF781FA1;
	Thu, 10 Dec 2026 16:25:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fno3NwqHkmCt; Thu, 10 Dec 2026 16:25:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3E00E81EA5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796919913;
	b=sQPABfuH3yAww5hbGoOGTC1+SRIAva2BQgIbso0hRqejJLM+CKQmUZGnWggQkbYaCl3g
	 pg+xu4E44kPjTEDDmrt4D1+ULmmR7xx3VEOZd4rmlobeCYIjKvcKr3kcxonyspmS5CcfV
	 cCT5CRt93ayCkbv4UuqOYe7NWAfvrUuPQ9uRmfx9y74aIFe67fl9bihgQ5q7ot/4im7aK
	 /9Th7YAOtUNQskgE/4TXKyBT4LnOeXs575xFV163uvUtLF4HY1ZaAcc98OJxIDQsEKCCH
	 zFiY+3GcJQ+Qo7dwYDFdesPN4hzo9KdzIw7bLiItmw9o3NSpD3iwy16BQPa9QZV54fw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796919913;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=QpJXOLahVLgSV99f5TvfSR1vPWgS2LpUJhRfFiV/2j8=;
	b=j/MjZzpvMNexPF8spt7IQpo6StFNCddGtrvr2Kp+rTEJO5LLrH2F8pwlzKRoCP6LudAx
	 iTD4NIz0eQjGYfhOonFbaEp+GFA+jqaKtjNpW6ZWRgRC1I3TlBTsU+tZBEDsWwnseeau1
	 EcnCFRaa0waSpaQV+O2XZhDQyxiBoXIf48UIiw7UJDAZSl9Ay2sfaDqDBccnad6/Rjs/X
	 My1z6XYpu7BwoFUvqVxSNxsRAUzu3aXSrcJp8tHHCU7kYqNPffLi9rmGy2/gwmMrb2GHn
	 +WV3yCnJlHMr6T8jaPt41GiO+xc1XlC7J7xwWPKviAdagmZhhlOygadD/OHaWpUoWKQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ix+koLHD;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796919913;
	bh=QpJXOLahVLgSV99f5TvfSR1vPWgS2LpUJhRfFiV/2j8=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Nd1urTJe+vinkveOXDg4v0oEtxsIBW7QbVAl/6AVM+ObWliD6mieyqfplFGAL/Oj2
	 VTfyc0IseTyG1C6bmV6tDQDVzggAJFicTF7HrkV9LWxF5n4JinI6Gd5U+HA/q1ZqAf
	 QXgAS6cag673aUsYyQyRkHtvNZ0X/Aaq/OEnX4SaPXOWtO0wjAKKIGpl4uCstY7DB6
	 ggatr485ZKxpKY5rs5SGiyNnCzzYcukwlPBtWM/VI+5bQSbd115WrxxPA9m8H0hGn/
	 /cNhA/fBmaLQyKB2kHNjFKImkmK9rvB0QSELfkp9g50fPmwVhcvvmaF+4r/yMbG/+c
	 kLGBhpIBA3Vkw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3E00E81EA5;
	Thu, 10 Dec 2026 16:25:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 24F502FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:25:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0AE7481EA5
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:25:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tj-uzq0xM5xQ for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 16:25:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 43DC881E9A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=ix+koLHD
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 43DC881E9A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:25:09 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bgx9xeYdx6VShbgx9xYAoB; Thu, 10 Dec 2026 17:25:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796919907; bh=egFvJRyaXBwBhloS1cRavjpVtxL5SyFHUhc69L5AZ7I=;
 h=From:To:Subject:Date:MIME-Version;
 b=ix+koLHD5RXSr2AqBMD3DQdosyCazxyqruCZwLud0Ahk3rs4or01vtj0mzeSPlCTG
 N3y2HsCPPrkjbgMfN9pQGaEtK/WdfAKiA+Z7kxjBTXy/otu74hhEp8BzNTsl88W5/g
 HbNoLK3Geh0EpYuSuNwACf1oCpYNoYmDwAwkeCTOyIML02VKBNu409Ew0liM2iPRDz
 c7HUTiWOIfyjhTZtUSdMOVRiufV7Pb3bF5F8K5HjYAA79gQIBv8yLrw/smZZNnMoIE
 EtuIjk3aQKjaCNqd1NIdMZXa9Tw8a3lOfO+pq6Y8y0D/MrhxCqTKeYiSELUIJDQblN
 u48tceajezdcA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Louis Aussedat <aussedat.louis@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 10 Dec 2026 17:25:07 +0100
Message-ID: <20261210162507.1974423-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIuCBrPDNZ/6vMUNdzzvQp6WrsUlKmmZli1zhBM4xbu6sp7Jq5PAemW5X9MRo3WMk5a/9YBUTsrY3DdOCI+Hq1ckxwfb1n7HgSmj6Tz0TR5k/FYuS10h
 sH+FBy03IS/KCmhnG46xYIM3OY5gjYKjNyGF0QV2umdV0jdBytAOUk5/3dr7KfRZDT2UtgBzp5IC+BiuiEdnEZYCxISoDxRAmrr9/oVrtDHGyHz05HuijJVp
 kVpWxqcsEq3/66KyJI7nJzJU4ie8ek/7Ht5DeXQqA5v0ipwuGixZibZk7RC9lSCBYYRi4BA7IGTgU2reyjsSOA==
Subject: [Buildroot] [PATCH] package/rtl8189es: bump to version 2026-12-10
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With gcc >= 13, Xtensa code doing 32x32->64 bit multiplications calls
the libgcc helper __umulsidi3(), but the Linux kernel provides it only
since version 6.1 with commit:
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=8939c58d68f97ce530f02d46c9f2b56c3ec88399
so building the module against Linux < 6.1 fails with:
ERROR: modpost: "__umulsidi3" [.../8189es.ko] undefined!

This version provides a local __umulsidi3() for Xtensa when Linux < 6.1,
merged upstream with:
https://github.com/jwrdegoede/rtl8189ES_linux/pull/133

It also adds support for building with Linux 7.4 (cfg80211 key ops
prototypes and ndo_do_ioctl removal).

Fixes:
https://autobuild.buildroot.org/results/8f41b0f1e08ea5d8edfafdfbcd64188343df3f64

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/rtl8189es/rtl8189es.hash | 2 +-
 package/rtl8189es/rtl8189es.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/rtl8189es/rtl8189es.hash b/package/rtl8189es/rtl8189es.hash
index 218feac40c..0319b4aa57 100644
--- a/package/rtl8189es/rtl8189es.hash
+++ b/package/rtl8189es/rtl8189es.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  c65493802f1030756cd6978598819937b0a78f09d1210622c50847c040113848  rtl8189es-f4712611578312fcd67795a0d43d78eb70378238.tar.gz
+sha256  544933e991b5499ff09b720351d7a74bb63bf38accab9ccb940c1f514be349bd  rtl8189es-d4303dc9e9c7a61bf96dd3183645f365aedc8f0c.tar.gz
diff --git a/package/rtl8189es/rtl8189es.mk b/package/rtl8189es/rtl8189es.mk
index 26d8aee690..3fee383273 100644
--- a/package/rtl8189es/rtl8189es.mk
+++ b/package/rtl8189es/rtl8189es.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-RTL8189ES_VERSION = f4712611578312fcd67795a0d43d78eb70378238
+RTL8189ES_VERSION = d4303dc9e9c7a61bf96dd3183645f365aedc8f0c
 RTL8189ES_SITE = $(call github,jwrdegoede,rtl8189ES_linux,$(RTL8189ES_VERSION))
 RTL8189ES_LICENSE = GPL-2.0
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
