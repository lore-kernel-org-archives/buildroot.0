Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A399B606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hLJqE/yR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXyP7/cu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 809914071D;
	Tue,  1 Dec 2026 00:54:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tKQOD8Epnbny; Tue,  1 Dec 2026 00:54:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 861534040E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796086474;
	b=cIv69wSwuLpFHNw7hKJnFlPYjccW7jihkiHqT1X+RGs4oAaauz3cN3mJBwAAznHO/X/v
	 TDAc9TGa22A5gPv4Vwj9ocO5aqziXjxNIf4Dys0vy6PaxwDVzrpS6wpBIELDPm4Eo61bG
	 lxpStGpVEiTo52pWEXjkye7a7zaUuhYVXw/GgASgsGnAoBQ5tcu4Tj85ZtsjDPLwfHkMu
	 rmdA7fePqpCS/DgJFYR4u9nR0/aimGEIK/67BK99WKn8eP7/JvgINxSkO6SbfTxFP3PrR
	 Mreq9zyyT8e0fBR/vIE35478ar5Xmko+6o/+c3UyDkbUrwn7b+ZxAPp/ewhadofRurg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796086474;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=WzbZZ5w+d5WKUq9PR00HCEPhq65M4F5DypW2uFt5uIA=;
	b=huHGO03vdirG/s4o1c+Caryj69GqzTphxEGkyn49BIv35qiP2j14JuuOoiSrELBgSrbF
	 hR0zkc1rylUIPcW/l1/enLTgxzGlFib0RJNt/EAHazFBESD5/ZBEQcoAF3JpvO6CovfGS
	 BlNHd8YlKAtLkG9LbllxROeojUknqbrmvL8T39UKAUEfLklbg5Wrx6tPknUsDKg2MY+N6
	 fGgTEuvgHlBrdLi6548bprnOv9ZPF/9ZSnH9nQTHEJYIqBYq8hTzT6CYqJTrAl7Po6i2u
	 bXwJUGQauc6Sh0EVYDTwAE33AMnGOm8PGeZVenCKsG/XTt1BibG5smMkWHPaqeyCcIw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796086474;
	bh=WzbZZ5w+d5WKUq9PR00HCEPhq65M4F5DypW2uFt5uIA=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=hLJqE/yRAMsH8RL5GFu1QoOkOqCKudOCnhY/1Eo0G0P+V+nhbQKkEA3DCnyjlqn/v
	 JsAnuS5pYvow5XXTX3BhfqPeHupXOdmvGLBty7sanXeAXfqLfTnk0juph+CCJiiA6j
	 7u/AiLGksu1r8qCFuMifcHXP7/SMA6VjZeEW5Fo+r38hxpps1ZPR8hJs+hqMDZOjeO
	 2UkT+GPhKQf3LMJOSoj9Ldlh2PA/pMKJLHFstoKNqd9c6tRxQXe+vJxYFWhYk6oppQ
	 MdEWL44N+0+0Cq7tvNSU38ZW2VkbVCeto4ihhcKtD95zMm3bmlk0+EkuTw7KpjjGq9
	 NjQAlNuehSTHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 861534040E;
	Tue,  1 Dec 2026 00:54:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 83D1D26D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:54:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 815B140349
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:54:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O6iXXEXYwEOG for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:54:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8A6064009D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c30; helo=mail-oo1-xc30.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=jXyP7/cu
Received: from mail-oo1-xc30.google.com (mail-oo1-xc30.google.com
 [IPv6:2607:f8b0:4864:20::c30])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8A6064009D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:54:31 +0000 (UTC)
Received: by mail-oo1-xc30.google.com with SMTP id
 006d021491bc7-702fd86d674so7295681eaf.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796086470; x=1796691270; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6wdm/Of9dv3V/xNZX25c05uqViH1tQsSgaIh/Abte5s=;
 b=jXyP7/cuhb9DBWUK8c4D5IU59SrSx+n7XYrukb2qv5BYOstTNYRLPHymRV2adbZyKA
 yus3YybRKvZfIb+v1OjtvU0ggCIwl7u6X3IiZAwEgjNc+0Vvnd529fPoYlV7H8WTLHJe
 /ktqd7xDJJQH7ustyOPap77QMYD7dBHzSvcAKllyCfJu63lRjnTRthZbSjbxg17dop4f
 8NX399hK24Bq1qwdot4+x+E2t3FSjHIGK4IrQAWH8EUu7j8n/D0Oh3HMhSJzvhQ20q4I
 CgJleHfjrAigsk2R4JVmOhCaEMombvr0cvO+bS8J+pgzGP2cUil5fB1x/8fkC6RtOoBG
 B4fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796086470; x=1796691270;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6wdm/Of9dv3V/xNZX25c05uqViH1tQsSgaIh/Abte5s=;
 b=cZNzsT3WDE33gS2K5VGX4RmY/mSyO+Q6ClK/7jK9yd1uAjf+054NRYEkCrCp/IfXme
 ARgH0OlgC5M1+Ku+dH+uVf95+IqurpddLwo0v03vBBHtLsTz73sFqjYdgZB4kut1ghBe
 r1lfYCCdHGSlVZgiFxX7EyO/EY73sYMUCF8Czcy6XL9X3qqH1GzbkbRn3UYc/A5Y5BP9
 8ZEhuQRtpUdiZfQJNtc+w31sz0fIne+RXkeC8NEbnKxvkpCGAyGiUaWLsPHM2VWw6oPC
 2ujvpyHC/2124K85mQRht2H9OjsMSc75xQh5EtmMs41UxTpC7tfpH+9gwa4UtW5UShdk
 Xsug==
X-Gm-Message-State: APuU4Z+84H/ZJFQ2T5+CDGGftju2iI7jYEjhxvRs4iXCALf/VepFuxQx
 bvuSqK/pXawfvgXMtPTNUjGZve06ahqoxEf/wmy9Qcvt6hnCr48mQgCtmxdkmofN
X-Gm-Gg: AZFdTZeXBx6o+QgDli4OalViVJCPXK7BoDW2mvj4trEL89pigGfkO2CensMbk24tVTD
 myWemmGBIGQdu7UAsYBa/a0M/4oO+BJcEHGYdCFzhbDOmyuUGOJ54Xbufm/nZl/ii92jteKRTCI
 0UEwePq0vGHi9cVRxd9SJ6yQ/ELLFz1zOH09KcobLsVGBvsEkgL7X9Dvq/PgiWvjNsiyQ5QKfB3
 Nq+gZMBfLIX/lHBIDVlNYsn5vanB0sNdmYj7BfRePJmme/XYhn29D4ZhVm0bz7UWEhGYIzUHBU0
 yfl4uleLZpI8x1ThtQhoXyIEI3JhbRVIAmyx0kH4l35WLS6nvxB/fv6vsQI3eDzN4NLuNNf9r0W
 ENJAkjolnuCuoJXIS9ko/Dj22qiLWC34dHKFZClkBQK44hB6nYoiV3q5zsqN/2sAnpalr5Z0NfU
 5Sipjimsmy8TD0aj/dGWhxhWHVMREb1p+GaYlxSf8LULIt1LYbau6aJV8Ugm70s1tX0LxgRF1DP
 7xA9JwFq9IgEGgwtX5lFj6oJmD2RKU54cyWZ1yNjVm3XUrXFqTHdXzYuqf/lbxRWipxSftXOByD
 MDw4EmDLhjs5v9Vy0iRBPcyG7zABOd/FPl/6KSoU50sH96786OtcBdHUKICwwGWKR+jVuCTyDc5
 zfFuKLU1r+7Wuq1VE0AxbCWlP3hz5boWjPnukB3gOCd5kGMAmxWpu3kGsuyPH2dIw2BRQlOOpRx
 9VEjowNj1N+CnyVhYe900Kr3m7JvTr6ili/t7OmamGWU8bfw6GA+mmoTZTQHUkn6MLe8t2kWZW3
 q6TkBMMkvUzILVDdrEarRzISQ==
X-Received: by 2002:a05:6820:2204:b0:715:453:c6e2 with SMTP id
 006d021491bc7-71b3956c219mr31628599eaf.33.1796086470085; 
 Mon, 30 Nov 2026 16:54:30 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863168bdc75sm27044360a34.8.2026.11.30.16.54.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:54:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:54:15 -0700
Message-ID: <20261201005425.1554017-3-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-passlib: bump to version 1.9.5
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The maintained continuation of Passlib is now published under its
original PyPI name. Switch to the hatch backend and update the
documentation URL.

Select Python's SSL module for hashlib.pbkdf2_hmac, since Passlib no
longer has a pure-Python PBKDF2 fallback. Its utilities also import
unicodedata.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-passlib/Config.in           | 4 +++-
 package/python-passlib/python-passlib.hash | 4 ++--
 package/python-passlib/python-passlib.mk   | 6 +++---
 3 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/package/python-passlib/Config.in b/package/python-passlib/Config.in
index ed4097c562..60f882c925 100644
--- a/package/python-passlib/Config.in
+++ b/package/python-passlib/Config.in
@@ -1,7 +1,9 @@
 config BR2_PACKAGE_PYTHON_PASSLIB
 	bool "python-passlib"
+	select BR2_PACKAGE_PYTHON3_SSL
+	select BR2_PACKAGE_PYTHON3_UNICODEDATA
 	help
 	  comprehensive password hashing framework supporting over 30
 	  schemes.
 
-	  https://passlib.readthedocs.io
+	  https://notypecheck.github.io/passlib/
diff --git a/package/python-passlib/python-passlib.hash b/package/python-passlib/python-passlib.hash
index c0652865aa..ee83ead52d 100644
--- a/package/python-passlib/python-passlib.hash
+++ b/package/python-passlib/python-passlib.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/passlib/json
-md5  3a229cbd00dfb33e99885b43325e0591  passlib-1.7.4.tar.gz
-sha256  defd50f72b65c5402ab2c573830a6978e5f202ad0d984793c8dde2c4152ebe04  passlib-1.7.4.tar.gz
+md5  9bc8e0ca75c637bcc8f8d0925fd5951e  passlib-1.9.5.tar.gz
+sha256  15d39a9b2044a86f341a2e443170e4e9a6d71fe0266fe28b91032a8ca723f8aa  passlib-1.9.5.tar.gz
 # Locally computed sha256 checksums
 sha256  a95ba8f1af88ff8d5f0d0c33519f430b7f9d8992b69d4bc369ac0423a7a05a89  LICENSE
diff --git a/package/python-passlib/python-passlib.mk b/package/python-passlib/python-passlib.mk
index 013fec74de..dcf2e2d420 100644
--- a/package/python-passlib/python-passlib.mk
+++ b/package/python-passlib/python-passlib.mk
@@ -4,10 +4,10 @@
 #
 ################################################################################
 
-PYTHON_PASSLIB_VERSION = 1.7.4
+PYTHON_PASSLIB_VERSION = 1.9.5
 PYTHON_PASSLIB_SOURCE = passlib-$(PYTHON_PASSLIB_VERSION).tar.gz
-PYTHON_PASSLIB_SITE = https://files.pythonhosted.org/packages/b6/06/9da9ee59a67fae7761aab3ccc84fa4f3f33f125b370f1ccdb915bf967c11
-PYTHON_PASSLIB_SETUP_TYPE = setuptools
+PYTHON_PASSLIB_SITE = https://files.pythonhosted.org/packages/4a/05/0c74404b2e028a949ab89eac270203dc151d3033656b60b2f71db9fea6dd
+PYTHON_PASSLIB_SETUP_TYPE = hatch
 PYTHON_PASSLIB_LICENSE = BSD-3-Clause
 PYTHON_PASSLIB_LICENSE_FILES = LICENSE
 
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
