Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A21E606A31F
	for <buildroot@archiver.kernel.org>; Sat,  2 Jan 2027 09:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YJM4saMu;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=Ol5k4wtp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 62DB86065C;
	Sat,  2 Jan 2027 09:18:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EAz5JUtwtDlE; Sat,  2 Jan 2027 09:18:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 856A760613
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798881490;
	b=dXuOqoL11pECuw5K2GydmqY9EHRzmeHlJpm0WpM4NXwiE3nCThA6nF8R9qgAAfVizAnG
	 3ugs2rXdxlEXeDVvyJuFkwiOOMgQsxPYiytzO8+TKrFZNlv61+1LcnnPjmfFRhE1b/XSf
	 AdpTGLCFeBU2DYwc3CscRxgeyYsd6yABGNDSKM6dO7tHz4leWt1+am2Uyuufrop+TDqpR
	 kqa5/RkbkRewOn0O6XuIM+0fgBK9HCwKBjiGCZweUfWSQQIElSY3EeCmHbQNHBsIbmdxi
	 xaZLkcxkzEcjEMsXapFwd4Rvi1+mPWsxNf2UGJp2/Zwjp7LGOXqvTFwS2wWTlIWmAbQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798881490;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=UvqFBXfpopxIMhJCRLwPRQUtc2E9jav3BSNjNDGiNIw=;
	b=BZK43T4fP2FEdPpxTGI6WvTaW58P6kF/xMKw8pbPXjQaBPSLK/LTmjaGNGQDh9vbOWVL
	 Bi+7gfSCe8H2yngMRE8TbUElZjGyJUSkPmKTjWfmv5KnErkGSw77B06Z1gKWYhRmARYWp
	 /kU8AsHGiSav83XLda9RlJ2AKvA2uldYdgm2eEH1xiiBDpTE8aF7vct3oWtAK0SI+PElQ
	 ABpbD6xoLsNS+HRVazafEhjubt6NcBIFUK+iqiOd8CpNy1pk6G17YwOxDs+YZ+vgJx4bc
	 oheL1qmOwKTO0PG/eDHI8fH4O1kkx6zBHJgenP50HTKj4NVgd8cjgWRL8xUTRYmBctw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=Ol5k4wtp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798881490;
	bh=UvqFBXfpopxIMhJCRLwPRQUtc2E9jav3BSNjNDGiNIw=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=YJM4saMu0JPz5KtT4boppUZ+OrvE6fYb6dhohJfvOU4folNqS/Rty9hlcaHoFvk9S
	 0ZF7Q532bxJslQDg5nySd/9Qb3GWmv88RfmB6FYKKOe6WjbWyy61gOHQrCE9FhaHGB
	 YGhSl97feitOX0fB/27lWmTX75xfq8tHA9XglsnZth3Fjby5kgXNyrpFLeQ/wzP9v0
	 GtBPeQkn+oYpkHyv8Kf3EDSHjGQbANbI2XRzdzQ+uTYouzfpw6nTVUNBMvtnfUzrD7
	 LE630xl3yyMypAIIiFH8PllbihyUxgpZ9lEnhrN22Dy4GPrb1yC1JmoDvcf93z6ZQg
	 z/wPe/KCVhafA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 856A760613;
	Sat,  2 Jan 2027 09:18:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D82D5D7
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:18:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BDE7360613
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:18:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uQOI4VSYmY7m for <buildroot@buildroot.org>;
 Sat,  2 Jan 2027 09:18:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EA104605E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=Ol5k4wtp
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EA104605E0
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:18:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1798881481;
 bh=PO1hl7LcM8l1KLLpVP9R1CODQPA5xNcKwklL2WDG+50=;
 h=From:To:Subject:Date:From;
 b=Ol5k4wtp0jlwL7SQYLCPsGQbkIirLreRlYfZGfSfwPW+k4o1aSyBOU7H/nYv7Lg8r
 fPOkuPlisuoul2ddZL/i3XJTFfPnbiE7R97pKyEEfplTbF/TOzYHEyWCEcwbefn2eE
 UIA/mcbn3ooUhj0EmoTpLCKeHDM1PPS7ALEpLxbTNkN2oDKiUtAU7iaJDOz/8+tyxO
 yga9mUbHuheKn32AhhcPbnwnzN7BWtvmkWMaCe+odCEdxecMor+KbTEd5/d5JVxYvA
 Np7B8Xmm7svDs6DZOX1aZLViSAQL0CFu8vO6fI2pRSLaFa3TXxDh5v4Sm85vyeaqia
 HJX6gU/S8DiRg==
X-KAS-Sym: v3:f51bdf72230551df:Y4BkunrBmAquWqwfFF4XNXeYNtOGgqbw2Uks3w3FDuxNo
 zvw25XidsPlBG+0edv+o+HcOQsnED94CxC9ShHc0nPpgLUtvCo+SIgoIZ69O8D/n/z5brKMg7kN
 bOV0SXxYiMKRXzg1vzhUuW5DZA8QLgZO5txWyzdSwnIGd91NBXgouExioD9W6Pn5+DlDQi8twfp
 D7t2K62Q43GPPpp+lKmf35VZOVvcuOTAdt1nyqeNNnazaC4C+FkZOd3Ga8tmLputcybuSQEoCNg
 jUAMOnMF4cWJJT66ECRvTZ0glAHzVoNqFAhKqhuJi5fYeUbypq31UzTI2OI2xxJltxjZoe6g==:
 s4ZAZi6IK6jzVGU/mkPrrbDGn5BNKh4g5/2IuZfLCBl/6zjB99JPnQuFjKi0rcLuxuLyoguohnH
 9u7Jc2w3FcqTw7Mlp4cuCs31PJGF6QJ0Dt8G92I6ZjY1MfK2q3XKLj1l0xF1E78JbKZ12GQQBVw
 ezJkEBpq2QYBecLAsmHGw9p7s4EwwaAFsrQjHy+uNDnIR29jDwoqT8mY1DRUWVn0R2M5/CErp54
 4jGDgCjm2paeMRJG+vJ5G1WxL+HrCTzRLH8LI4gLO52Cga/sfXWhC/PiPYrxO/B4utlm6Y2DWYY
 Rz3H+Ulv7YcmU1kdz0jkD+iwhT09/CLekXlzjcRZI8lk4BJIWM5W7aygF9X3XNpwTqS7maf3LYh
 o+eCuxzfE8yy9bri7UO8KZGljuhwbreTnyZllNFNfWu2cwahPESCkZZYazQZg/oGWGbqUXCwTAw
 tOOcSITvRiae8TkVPhCYcznvfJBCFnX074dgDLPAcy1Ux7mdkEy9Oz3qqVEUe5tzyFy1/mJOKCd
 WZszrkw7FroKeQ6uWORR25nWY4j5PPQrDGrzlzBKFNwTAogYwcbwb/vK/tbVmsqw1VccjHayRzm
 jWlcsiN/rgB7L5P9A0QN4pt6YkZLKcLRvLrmNV/9YHE=
Received: from fli4l.lan.fli4l (p5b3a0afa.dip0.t-ipconnect.de [91.58.10.250])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 484C5A4C1019
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 10:18:01 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:41188)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.4)
 (envelope-from <bernd@kuhls.net>) id 1xjvFQ-0000000076y-1wFX
 for buildroot@buildroot.org; Sat, 02 Jan 2027 10:18:00 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sat,  2 Jan 2027 10:18:00 +0100
Message-ID: <20270102091800.24649-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: +
Subject: [Buildroot] [PATCH 1/1] package/dav1d: bump version to 1.6.0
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://code.videolan.org/videolan/dav1d/-/blob/1.6.0/NEWS

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/8bd08cc125fd47136ca31a081384a573e269a05a

 package/dav1d/dav1d.hash | 4 ++--
 package/dav1d/dav1d.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/dav1d/dav1d.hash b/package/dav1d/dav1d.hash
index 789294d8e4..8c9d419273 100644
--- a/package/dav1d/dav1d.hash
+++ b/package/dav1d/dav1d.hash
@@ -1,4 +1,4 @@
-# From https://download.videolan.org/pub/videolan/dav1d/1.5.5/dav1d-1.5.5.tar.xz.sha256
-sha256  ca96b1d0ba3f01f55de7231d775892b64994ba061aaeeaaa4f662a390b3abf9e  dav1d-1.5.5.tar.xz
+# From https://download.videolan.org/pub/videolan/dav1d/1.6.0/dav1d-1.6.0.tar.xz.sha256
+sha256  bf6e056c1260cd0de03bacc41a49c738809750c7c3544ec2629070dc512562b7  dav1d-1.6.0.tar.xz
 # Locally computed
 sha256  dd92c3c2247c5651606fc23a5e2d6a1ebc5ace9a3e49cbde0e12f05ad1cb1ee5  COPYING
diff --git a/package/dav1d/dav1d.mk b/package/dav1d/dav1d.mk
index c70e50055a..e125e18e0a 100644
--- a/package/dav1d/dav1d.mk
+++ b/package/dav1d/dav1d.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-DAV1D_VERSION = 1.5.5
+DAV1D_VERSION = 1.6.0
 DAV1D_SOURCE = dav1d-$(DAV1D_VERSION).tar.xz
 DAV1D_SITE = https://download.videolan.org/pub/videolan/dav1d/$(DAV1D_VERSION)
 DAV1D_LICENSE = BSD-2-Clause
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
