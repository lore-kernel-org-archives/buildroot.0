Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35CF2606A683
	for <buildroot@archiver.kernel.org>; Sat,  2 Jan 2027 09:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sj7J7Jh7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=E0PUbRIM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1045D80AA0;
	Sat,  2 Jan 2027 09:37:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YF_bqc9204jr; Sat,  2 Jan 2027 09:37:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3720880A91
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798882673;
	b=S2Bk3BIETATuJN+k0ldA9dVT/lKnVMRrcdPtKcCnDlfsOrj2PhCUXeOa3OaxwjsDWgN2
	 ovTK5/NW0oz0ytOLqEXxtYhi2X3ybvdyAT9nLhUZFGvRzzAd4CfmOMLyGLmMFzw4Iv2oz
	 d+r61GLxrKg0cEXJ82pb83uOm/KNIZ05phfaquHBnJ+SnyIWtm104V54ib/S7kQhpCF5P
	 0xBlrQdfNSy0OJxo8lq3TPkKs8wQaeS0XXzPkFAz4xhXngLmWQwVdt4FLOR7Cf8l/uPgc
	 0Ofw90kN959v1T4j9S3fuPJktecnwyyTeKm2RmwNY+oPCkuygOq++59xrAj+1s2NJoA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798882673;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=yfYcF/4fJ9wyQ+ms5NiyaXuZwDUtoyIMKT7xKQzzeVU=;
	b=SsQ+NGKDxSB8M9YEnHuzBXwW55g8zt0AscIGpHFpipMifrTpH+Xm2rLvmUFkKdqWs8M+
	 Pl/mPvE7tv9gxPGrY3NzPcfsgG0WCVZglYF9efG9gwtfQPRBucVmfUq0f4F62p+3Ou/1V
	 8YPXzkkLw05ps2pTJJfk0rMLsGCPyGgzh+r7f2PxK5/2pGn/XmX3wRmUIkReF6hCZ0biF
	 yXsOfSm2DjSYbsroVV6Gpvi+voAPB5T5dXpE/sclI1touGNkphJDYFjoseixQ7K+Ba4hY
	 W6YZdlNhg+Ivse/qhkizu9taxaRyFyDb3JzKBwwRvRfDb9Xl4PubvUhJ9yZnSLrqblw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798882673;
	bh=yfYcF/4fJ9wyQ+ms5NiyaXuZwDUtoyIMKT7xKQzzeVU=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=sj7J7Jh7x2OROugKwx+dRTPopRWEDIFozv+cZQ1X3oEe9Laf1RltZYsNGCFDPl6TY
	 40BtFOPwVKDbKKkp2odFqr8xCWngOluvkqENsOXzab5X2HosbnPAX1z655Ees0WWPJ
	 zp0fiTH4p2VKAqLEhF0Fz9gfRElyhQnFZO4jtiDaVAfDKXF5x+Iap8qIVrp59W1LJF
	 37xa5CagyKIz85aHc2NU7mM4Vzf37AJGCb/eOe9aYfYD2NaK2+ATt/XQhbb4PV1qwd
	 YUYTpCRuRfTxvwNf/Pynp1tSRlz8kjLXFZumtVlBtK8sOaFgXvOn3Y3XwNIJZrwen2
	 Rpl9J6FNyU/oQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3720880A91;
	Sat,  2 Jan 2027 09:37:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C76C8D7
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:37:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ACEC940684
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:37:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mxHK0NI00KF6 for <buildroot@buildroot.org>;
 Sat,  2 Jan 2027 09:37:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BCB20405D7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=E0PUbRIM
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BCB20405D7
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1798882667;
 bh=/52By022KVS+iZ/GEm+Q60BaQaNrv/aAea77XcP2Qrc=;
 h=From:To:Subject:Date:From;
 b=E0PUbRIMaqEWm461a1FSRndfQJOqX9LdCLuNz9oz+Pn5rYFiACJlfz0EEqBlwwTB9
 AwFx26MDbnkRm3ijyjk7Zk+RDUfkEzvB6n5KyFyO279H63kD9LM0wyeEcz3CfTWjkp
 m6NQApQ/iNrALucDs7fNI1hgLkzNrFtVMK3ep/s/R5pS+28rS5+CfZTOBKRF0K6IDN
 7OjyRlwgkI7hsErrmDEBf4+bb69RJHQcH9tAN/tGxbAGvSeuRrzMzE4EIwhvcGhLbP
 wAmaOiuG4620UM7T5NE84I9aR2tzgwnd3h7mnyOANyo8zTE1T4r249Y9JOIbpeQQn0
 akFChkGaqFurw==
X-KAS-Sym: v3:f51bdf72230551df:aQtbLMutGkoL1aqo/IkHfZQ/Xo0Ds/5vtZIMSAKAMb7JJ
 5u975I9/ycXYuq8Jix+I4/AFN5qE0H5Tem7k4RFdjNhy0jJtMBbdxEWzfuY32bfv10uf9f5xlOk
 hzPKtPYbzkLJJ/TdBfXKIV1yM6Lf3XHNIMorE1ZBbcHViOpMOIYjTAuIzSs9ubRrdub0ceMF5E3
 wVk6crlENrwlfCyYZV2A+gilSVd8iP+HoXKd8v/VIXZnxj5KQsSy+qceUww77N3A5t5N2RMfd/l
 dfdaFlDH229ZBskizFFuEb/1nMoURTMHOVMY1rr+vf03XLWCRNNb1xX7Vui2UVkqWqaKdgkw==:
 cfwJSnxHvrw7f/aufYRS5ItYYTuMDAewfr038OMUcezIJVRiNfdPGeD44ZAcjeu5ZTqmr2E6iYD
 JbLIFzQ5bz/YU4XWvh5iovT8eHIRt4YZZIBaMBf4mVjOOTXK+beklZrAsE5wri802BtjGRtmwrx
 xlK+KP9W9nWbWAFJuYBuJIwUJ4/B5NssAhb3tp2o/YnHA/t6FZVMRadStr6TcgM07DAv5Y/obMB
 Yc1C5ykK06USyu9uQv/UpiKD9HyI46eZg009AymaSm4jVd9imZH/smYdjVaI32GlK/3Zaqxsm9s
 eXbeh7eiPVy09DkzJYU5S95qoCEGhkcJxXkcshX31kODL/QaM7gVA8DiTpj5JXtAFSAM82ATkzU
 nE8uEhVdggKfU0uIrrgOEQZtaZjKKNT8+zWUsqualRTTMHQwaLHFF+uRAnVusyrTprYpA10nmu9
 ulg4Fc37R6ihtLiVKBlKL7PZJ+WM4+g1liGZdmJwgDuQAml+L+1YvL6eiXS7ynR4tpddNpPXJA4
 S05S+lwWOh7ajLDWX4Do0udN+3e90lkc8xsVxVo3srul1jmHgS7BZ0L3ADjLwPlNSLKUhNLX+Re
 MLoAM/G7hr1mwElwm0Cs3fDoJCDKxchwlgaPT6x55JE=
Received: from fli4l.lan.fli4l (p5b3a0afa.dip0.t-ipconnect.de [91.58.10.250])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id BBC62A4C1A00
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 10:37:47 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:52074)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.4)
 (envelope-from <bernd@kuhls.net>) id 1xjvYZ-000000002tN-22Mt
 for buildroot@buildroot.org; Sat, 02 Jan 2027 10:37:47 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sat,  2 Jan 2027 10:37:47 +0100
Message-ID: <20270102093747.40322-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] package/ghostscript: security bump to
 version 10.08.1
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

https://ghostscript.readthedocs.io/en/gs10.08.1/News.html
"This release addresses a number of potential security issues in the
 10.08.0 release"

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/734f41e76ed3b8fc75eb46768d48c38a361b3d31
with the exception of an unrelated build error with the
bootlin-arcle-hs38-uclibc toolchain.

 package/ghostscript/ghostscript.hash | 4 ++--
 package/ghostscript/ghostscript.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/ghostscript/ghostscript.hash b/package/ghostscript/ghostscript.hash
index 00cb1378d5..a98f56114e 100644
--- a/package/ghostscript/ghostscript.hash
+++ b/package/ghostscript/ghostscript.hash
@@ -1,5 +1,5 @@
-# From https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/download/gs10080/SHA512SUMS
-sha512  8006e2a32d03759a905b9548bdd83d4563173041006750e17e428b9eea24ad519aa4452ceecd7c073d3c420a68bf1b07ccc9e0533b1a05935f6b39ea8d9ce875  ghostscript-10.08.0.tar.xz
+# From https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/download/gs10081/SHA512SUMS
+sha512  e299d97805904fbc89931ec267302022fb3369635898810965af0530d055d55137726665d57b6179216aa206618c50c2075dd2d3d64955baf3883e914a8c8afa  ghostscript-10.08.1.tar.xz
 
 # Hash for license file:
 sha256  8ce064f423b7c24a011b6ebf9431b8bf9861a5255e47c84bfb23fc526d030a8b  LICENSE
diff --git a/package/ghostscript/ghostscript.mk b/package/ghostscript/ghostscript.mk
index 288efe2674..fc06a136ae 100644
--- a/package/ghostscript/ghostscript.mk
+++ b/package/ghostscript/ghostscript.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-GHOSTSCRIPT_VERSION = 10.08.0
+GHOSTSCRIPT_VERSION = 10.08.1
 GHOSTSCRIPT_SOURCE = ghostscript-$(GHOSTSCRIPT_VERSION).tar.xz
 GHOSTSCRIPT_SITE = https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/download/gs$(subst .,,$(GHOSTSCRIPT_VERSION))
 GHOSTSCRIPT_LICENSE = AGPL-3.0
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
