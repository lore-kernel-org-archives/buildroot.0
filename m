Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E60606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 09:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=T74YgR2s;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=CFgIA8cN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 62EEC60669;
	Sat,  5 Dec 2026 09:14:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VaPWoCrRGZ2n; Sat,  5 Dec 2026 09:14:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4CA0060657
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796462085;
	b=M/O+O0rCTTFLGzDDByXBTHt1xl7Pi5TCQezd5tfDOy+Yabm99zldzY0L+vhHJHnYx6OI
	 o+8vLP+HNPxJojxQGwS/OQvXU8NUHldR0SdgKxephms2C0a2Bhtw3um3oCTVoyFLSYRyR
	 arDvaZOEQicy+IIzIq8qDqtN39yxD35RUhmiD61GyCHVd8GpvBfc2l1j7zPxunOKMs5Oj
	 WPeZnUODZRnXLWlIV0cZXHQO0lRfSgUXTxtMZhd+DCjlArqmL+29nyyyUGqT04mgmbR5l
	 IE7MLL2DLpsj+Nd0mn1QmIBsjJLVT0GO59tKbNucSoEOYGt3iDezNP0Cv/17O+W0eXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796462085;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=lE6OBufLAM53Of8De8usSwY77o7tgGTyrAstOovdIJU=;
	b=kAkHuetqowQyP9DXJMx23aYSJ63eLIRT31KUquYDcj0iTvKw4sMTnG2els2F2pYZ0dE8
	 MH0JZy2HNQA7gJPSJUJr1hgOTurgz3vCx6xzC48fhFYF1ViZvIK591rtLjkC5YRE9LgkC
	 xpeulKV4EJUvaerRG8L2Vk1N1F3rsuIXhDeycbmVav+ZELZUHYxQ8K+blpqx3v7l4Sebd
	 YOaA2H4aewqlRxhucNumYDmQ0a12DbHyYAcK063IOt8wIV5jOwhm3EJC91GX7ONjHiMRq
	 0FJ08YyZGaw8mqDqVcsG+5xFvLliNRWyCEzlH2iGDOsmKPldWxGWNurJKDKmxee16ow==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=CFgIA8cN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796462085;
	bh=lE6OBufLAM53Of8De8usSwY77o7tgGTyrAstOovdIJU=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=T74YgR2slERQSdEWHRzFdTAdtdy+icJ6zzlnZMnQtfnaJmcvIAKDje9RhjBQhMkX3
	 OJpMxVzJZjtZF0uOf15/ot6pGQg24UAGzvfHl7Ir8SIZanFm+Qb3OJqhhjQ/2Lm70Q
	 AAINeLWuiQFthjbX4uCIptS9IQN+DzogoK61N7DHttno7ERnAIxDwVKqor9dKO5MqV
	 rBbooEYCUqtglwAS1AWFEBNIQyHYivZUAn3MmRHZL3eFpuu+M0unIurSe3K5T+8uZO
	 pekMMux5VfZNEikm6UTTXXyuCn99+v33+ZnQ0V8IvOSAKJw7fU3pe02tGfiYqUMTko
	 yPv1zqh4FRoVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4CA0060657;
	Sat,  5 Dec 2026 09:14:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D5F6158
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:14:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2F24860657
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:14:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 16vvGQDoojhR for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 09:14:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0B6D06064A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=CFgIA8cN
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0B6D06064A
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:14:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796462080;
 bh=baa1XeVYHcXwkCxTiE3dSF5k4PPvpf4TNuamwNB2Luw=;
 h=From:To:Subject:Date:From;
 b=CFgIA8cNuAAx4lBXY/x41jRXklgm6DDXnu0wFfSEid4S4V1a2ZN+WaNZAvGl6LpyZ
 EFuMDQcXW0fze/3TPmCoDtC9i2UKa0QO6sxUtOrjq+ms1a0Dl/H70a4lX1pJJVhyKD
 oa12wnmSFzxYdq+/M3D+T3XEnsF9rle7lT2rrou2nH3u9NcTiiap4NNUrajRKii5+p
 LTrBKK26Ymkj+V3ToQQQuH0uw4EXg/7x9RFaAyZZbqBWZFKdh0llLIsSQrvZA9t7mz
 /5h/O5D17l6b83winwvhWt7uO9OjPJkviFOb0eh4ckxoEGI+Gfc4IOKzYd3N7KMnFH
 wojz7scO3/kIQ==
X-KAS-Sym: v3:f51bdf72230551df:g2jM7hdByDYPaNm3hOpFkHRCbLoLo98GvV31sHmfHG3iP
 nS3sP1MYwRHbXkNxk6RSHSYXIiVByttc/tAoJ9DjWmHamfGHBOdAesTTgnUrBo9XU36JQgaO5mM
 Xf1zy+gwaXpPpEe76nWv+1DQgK0OO1h1RNjiOSE7VbR3Bj5GIbk/fJk5kG59Ctt5A7gANTgXSlE
 ywCpCuAbjWF7/4P0MXMXNwOiwY+UvB6xQnW6UJk9q06x9W+agC8sljPkjYBVhzXTtnbzmSwfC8F
 SEnq5+yhNL2mDUP7lwKj9MlzzGtfRmxY5VMWZtXqefPHXjcovcb2mCPuHmbR8TmGoCz4wzxw==:
 5tF6U4NMrFjzi5Rg4+jXXQvIuvhopXm8HlcNcXLTl3u8vsnvMgp+xQD/RKNRNoQ5LtwYv3BZBBd
 ZVIi6sGjmj82UKRtxA+8znsZf588iDgIlOVaFvwDASXBBUAmAgbJtBVm3TKVqK+GSYMjyKQB/2R
 mq1aKR1AFWDnhd5+4T73zPitQAAXrJWnFXv+kk7MpThrQIoOLx72Sz3H7HB8WsJkYlVWnCq1Qwf
 zuvs1t7Ve5er/TsgSjtnwgkhL/XJaGGb72vKzpvrMqp0SvMBNkyB6LvaHIETnL22wbscpfdPaMz
 9SmaMppEpvBJLUqARY6m/GVlrknHg/iDISuaMlY+V0Yjf1aVR4JqJYlL31UyyP1UgGtdmr8J+jb
 JwkxdT8yy0UUzavA7lZ4HyTGnVNBGcqMaTKnlCED11UgfFJm+ysxwldheL5OF1Q0Ci1dATvmTFa
 DSF2TEgORFRD+hOGpr0a5LIxYfgqwnLmFdK+di5WRv5vv4pvxPKfuhZRWAR97yOCQzeqKymI9Nw
 qSOYQ8qFi7lEjIiWkq1fW6nwrpodZgzLpP6Dzd4LOvH1QKnWUSmvDjIAityVdbipuPsi7pQ1YvU
 sgs=
Received: from fli4l.lan.fli4l (p54a1b636.dip0.t-ipconnect.de [84.161.182.54])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 90B30A4C507E
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 10:14:40 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:46054)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xZlqq-000000003Ug-02gO
 for buildroot@buildroot.org; Sat, 05 Dec 2026 09:14:40 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sat,  5 Dec 2026 10:14:40 +0100
Message-ID: <20261205091440.25844-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] package/hddtemp: bump version to 0.4.5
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/vitlav/hddtemp/blob/v0.4.5/ChangeLog

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/c98ee9cde4f3618d4c046f5fcf7d0beb8e854f71

 package/hddtemp/hddtemp.hash | 2 +-
 package/hddtemp/hddtemp.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/hddtemp/hddtemp.hash b/package/hddtemp/hddtemp.hash
index 0348a05990..996b4740ef 100644
--- a/package/hddtemp/hddtemp.hash
+++ b/package/hddtemp/hddtemp.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  e4a60223fdec5adcbf4cf6d2fe5c4a5c2eef256c7b89f8deab0e921a1f631daa  hddtemp-0.4.4.tar.gz
+sha256  cfb715a8b264baa4afc3754c0f8a0bcf39165d31818501fcf2f32cfb55931ee3  hddtemp-0.4.5.tar.gz
 sha256  e6d6a009505e345fe949e1310334fcb0747f28dae2856759de102ab66b722cb4  GPL-2
diff --git a/package/hddtemp/hddtemp.mk b/package/hddtemp/hddtemp.mk
index 56c04331c7..cbbc52dea4 100644
--- a/package/hddtemp/hddtemp.mk
+++ b/package/hddtemp/hddtemp.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-HDDTEMP_VERSION = 0.4.4
+HDDTEMP_VERSION = 0.4.5
 HDDTEMP_SITE = $(call github,vitlav,hddtemp,v$(HDDTEMP_VERSION))
 HDDTEMP_LICENSE = GPLv2
 HDDTEMP_LICENSE_FILES = GPL-2
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
