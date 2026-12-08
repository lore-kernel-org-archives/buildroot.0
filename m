Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874A8606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 22:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jV5O/9vO;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=KOU68XIk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6396360AEE;
	Tue,  8 Dec 2026 22:20:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4cWYER-WZ7az; Tue,  8 Dec 2026 22:20:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 828D560AAD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796768433;
	b=YO8H1C2bBS23CfO0o1s1wZY2hylD0s8IGNXCFGCWdQV0HHTwz7TTyrim/WsouEjyEJDH
	 x3J8MXgk1CaDepceUKN1JnauhmXCQaeOayPtaSLFd4HJ/1NpU1ePSg9p4S7lXIHZq8vP7
	 jKUVRec7+5YRVvhKnDgMjvLoyp8J52BN3xDXbNDZl9OOms62cQLzMk22VL6U2Hsc0kA3i
	 S+azOQXjU5kmrAQFFED4hjfiUuWGPbdZg3MTW+OrI2zXxOSbinQupF1JTduA85k0U+Jxw
	 BleWPBsLTvncPB/WQBelajOEHU9VwKTeMfHDEdqLSulILEVuMX6g8IuzqZXacMB2YXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796768433;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=1Oj+s1YsNLUCLCnaqo+D8bKMOv1+Wxqa4w4xjatZJmE=;
	b=tDJB0X3VlZIK00Dsvc+DT1zZTACiCMzjDujBeuKIu2M8tjuXMJiirqyAFXBVK2MKzRkU
	 gU0ZZINTGh2nA6N8e9BoWb2mThyQEL0rT3XNRRGT8nDrZvNWMTs1ylOlPuWfubntXZGF6
	 n7RJuES+pvv5EdgJ6B94zqhj+2GUFC8e1q48mqCDZpTyJzWHv2StMdM6bmJff/sSZsNQJ
	 gy5FAA/FLCcdzjcXDyiJ/Af0GeoYdkWYXgfctB+hgOXY3RqTYdttQ34BqybR71xWaihPX
	 TNwpP9mA+xzdKsHrDKXVdKTbEqsDk4Q/mfwsUKGTIngGH9jKu+ZdeIlJiEDssAKogzQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=KOU68XIk;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796768433;
	bh=1Oj+s1YsNLUCLCnaqo+D8bKMOv1+Wxqa4w4xjatZJmE=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=jV5O/9vOwZy+LH4UQSt9wtjDzKtFbm3ZzVktkyaWpw6wXCn8LAyNzJ3qaTI/gnXbQ
	 xPVxmX2XN3DL3B2Ed5iYQ7CLH+Td6a2GYDxbEPupbEfoy3ki/Ss/4PgFqDBqegxoxi
	 gmlBOiSYZNGD4W3hWzKSrm7SKWRqjdLzdHOG3c71OxfTL7krkrWkvrz3qtUzuq1RVN
	 Z7toHdGKN3m9+R5kE6nGFWagwSXzjgPybCIALItX2JX4VJkn4kaOJvETF1VLbS0eEg
	 I6wtnIx5dQeQhmabqAo3+Y4Wpx41IwpwIx2RZVZOKyVmgvkyie+Doy97Zh+GS6jhdM
	 Kq++tij3vVfDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 828D560AAD;
	Tue,  8 Dec 2026 22:20:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A091F1C6
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 22:20:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9245D60AAD
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 22:20:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BxZs_ja7m2vS for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 22:20:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4E18160A8D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=KOU68XIk
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4E18160A8D
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 22:20:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796768419;
 bh=l0fkKzdit6sgB+AwhNjTOAX0n2hJ/4LdrE38xsXDmJc=;
 h=From:To:Subject:Date:From;
 b=KOU68XIkBxMgfFjkbBB7DDI0D1UmQMWl398MPfa0j2pZRKVNpvp/fZJbkHWpEwamK
 j9A4FYH8Wco32pSx6knF1i2RR5POOSTZwIdYqdHXJ2ejk3vAL3rEAfr5vvCWm6/nB5
 cBNLs2ikLndNPE3xPU3nx+QKHciXhBR99tpyOsfKM4YcPSGlsdA/DHD+0VCGsR1nqu
 js8tMbu7OIFJR1y6O8AU85Lb8t5PSugfWQo07ldyA0lN7XlO2JX4QaOWR1780I6pDS
 96++3+CCl5HqGaFXaII8erVxfuXahwzmL6bBFbfqX4+1e51faTeNntn4xUmTEOZLrp
 R/nU5iXkqU/lQ==
X-KAS-Sym: v3:f51bdf72230551df:LoNB+IfJLDRbYOTiVeIRSmmAyC0cc9bZ1VDVUfXdb9z6t
 tu8tVdjnOeY8/4GFsQayrbzA0p/ngr4dmt5UVempNxmhj2Gen42VU1nkceU0/1pUepdTUpIJFN6
 93GJvTj7yCsRT63g/YWE1S1eus0RVyQRdi45OxiPkvQnwyWmvXzYTT04YOzDybH07o/0lojJjtw
 0wwyFB/3quOBNpnoeUkt1bR09AF5LOLN6Ahd2VuxTgPNLGrhciIndOBes9t5fc+Jdjv8yX4n4Dy
 NGv+1pP8/T+9ou9mJl7yYoNysafOwORz/OTKTzOwC+0X9MLYQr/AM5LPTdLxEw02hEZxIyiQ==:
 yTNjBHX9K5SvXZPXzr0IQFtPc3an75MQuKKS8Mi9Q9ZnvvtsHQMr1tqXXIU8mEh5L7q8cb7kdpQ
 HMVecFxdBkzmkOv3//2K5LJcAkFjBEyHuX6KYda9ebRQkp20iDDCAyh0c3fVwCtAd/YR3v56aAV
 kfEAwqUO6n/j5GpFuioQeYLuGstyXX12rBBo0Us5rTdu5agOdHpfilnBshNFupwxx1WsiMPaVAd
 Uek3Gjivg3z1RHQ4HBvPwE9V8meQU8efzmtWuDqk42dlbYKngTTVqGTU3i/4DouDtL8ew5G463F
 3HlEu3QgYylNgNH9LkVa9xoiWe4p+/u5RFRrXRCWbrRhNGen6WROABxRFI5ExILa16UHewEmXu6
 4w2Qy5VBel6ef/TMPkmdEcci2vxSEQ3NOMtp7kCHgj0xXKMdbH87FA/3qYNLojlOUjiPkn+Jzad
 jX1RWtK2tuL+O2XiRckgfzB+ESI9HVAv+5zioMBQpbH9hYZSN5Ui7Rr4oPaugXinHTNcLdSHrw6
 dhN6Pc8xbTmF2MZCJGH3TYLz6LG0vuutAi2Wcnj8FqelH7Q2LSjU4kLSNqLxAG9nBLblWpK4aQz
 xBVnRj8dEzx+X1pDf1D6yGDQsEcnWLqNKhkvDinwXRtVug==
Received: from fli4l.lan.fli4l (p54a1b160.dip0.t-ipconnect.de [84.161.177.96])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 72371A4C5B30
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 23:20:19 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:34112)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xb3Xn-000000003Xp-1Bcw
 for buildroot@buildroot.org; Tue, 08 Dec 2026 23:20:19 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Tue,  8 Dec 2026 23:20:18 +0100
Message-ID: <20261208222018.3121504-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: +
Subject: [Buildroot] [PATCH 1/1] package/transmission: security bump version
 to 4.1.5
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

https://github.com/transmission/transmission/releases/tag/4.1.5

Fixes GHSA-g78f-m68j-jpcj, GHSA-qf4r-2hpj-q78p, GHSA-mg49-3ff7-v2jx,
GHSA-mqww-q6jr-6r8w, GHSA-64w6-85q6-37g8 & GHSA-87jf-vg7p-vwjc.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/29b79e28923cfa9697e3ba27293ff2157d251c56

with the exception of an ICE for target
bootlin-m68k-68040-uclibc/build/transmission-4.1.5/.stamp_built:
https://gitlab.com/bkuhls/buildroot/-/jobs/18778182304

 package/transmission/transmission.hash | 2 +-
 package/transmission/transmission.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/transmission/transmission.hash b/package/transmission/transmission.hash
index 7d207e28b1..efe02e69dd 100644
--- a/package/transmission/transmission.hash
+++ b/package/transmission/transmission.hash
@@ -1,4 +1,4 @@
 # From https://transmissionbt.com/download
-sha256  86e7aa020cdf64826447034bc85f4d3b7c848d8c0891d9dc9b9fddfb2c805d22  transmission-4.1.4.tar.xz
+sha256  187b86e72850fad36d0cc29ec8a7e7983668c497c674c09247be881efe386105  transmission-4.1.5.tar.xz
 # Locally calculated
 sha256  9715b55d11caa499d34a6e23498c766fe1ece4ace57777553313e27d688dee78  COPYING
diff --git a/package/transmission/transmission.mk b/package/transmission/transmission.mk
index 94221d5f71..20c897f031 100644
--- a/package/transmission/transmission.mk
+++ b/package/transmission/transmission.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-TRANSMISSION_VERSION = 4.1.4
+TRANSMISSION_VERSION = 4.1.5
 TRANSMISSION_SOURCE = transmission-$(TRANSMISSION_VERSION).tar.xz
 TRANSMISSION_SITE = https://github.com/transmission/transmission/releases/download/$(TRANSMISSION_VERSION)
 TRANSMISSION_DEPENDENCIES = \
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
