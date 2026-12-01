Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361F8606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 18:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jAOHhVhZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=P6lR+ZGJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1008E80C45;
	Tue,  1 Dec 2026 18:23:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vl6as-k3_fOQ; Tue,  1 Dec 2026 18:23:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1660880CCC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796149411;
	b=ZgySUomFDY+Y1EvbpoHW2u1pPEzK3K/R6Vt8PN1C40UqvYuCd2G/4sTtAuXZHtVoIFbK
	 gMxHW0MgeKPD6ULuVWyyQDQoWgStCnV8zbzRxxaGJqC3aQwGxB47qrYFCQeMnoFj3W+qe
	 cugYhpWX3bVPjxCBa9TKi5qFeNrAnAGwmQN2JXijRcyjFNQ0M060B8/foIK7kXUlvXrCv
	 YWKIe9dNVbi5mrazQ/0WckLpHJ5/lv1xoKGAVBGUdKopGvbLm1syL3J5OV2M0iiJt5iM2
	 /3c6SusZz1VT8zJZJp7SOUMYCQ2Bt3IwqG+4xqqsNqUxbmPX/bfTW+FA3EOBSPGixbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796149411;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=nbakjC2luRZ0E5VmIolSJ0LHaBvoSo5RPbMlVzI88bM=;
	b=hNlGnGKilLUqDMgeAMJQGT9HC1tXVL7En7e86YmfDvH373oyxKvQJPgaxrbJTLuKrdel
	 XOPRYvE8D4jIcmFStX7+1CaonraVFSdQTSTug9DZx+9O8ljEXgXGqkGQgqOEhyE881Yxr
	 EJM6S66K0mjR7WkrECRl0makY+4usJx76ZOjZ0+JoBVyIv+hE5VEsiv3HFDrKOoKP4wnt
	 xe2SYfjtVcxK4QjOaFGkqPhGWQGfACx5itFpA95LSy+QFmGWeQlbdQKGYF0azXGsnQpG5
	 CjXzUqQAtcr+xf/cOPEBJFZdAK4JVcjVCEqzwuz9EU3NmeYpwlGEe97351tyF3qePDQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796149411;
	bh=nbakjC2luRZ0E5VmIolSJ0LHaBvoSo5RPbMlVzI88bM=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=jAOHhVhZRG3QeDQxHU6fi9SkDiROXDoSAk5Fwd4qvjKQ3O6aKeR8oLlbqYeXBgO1g
	 aA99a7dyAKJ26OqfwX0IDqgW42buTteArhp4jBuG9hnRhPaogAwM5WpsqRyIs4ReIb
	 MpPfX0+roNfQ9fjrAnKkczquPARbdFS7c31njW8lMV3kY5u7XHf425o3RoFQogKd+1
	 xFD45fMuJ/s0+FoU4rGgZHTF5DAzCZ4r3DPENS5LG4dKlo/4LqtfvDuTE/xMv3Fvk4
	 MuJ+J1BYUfMsyBhIcMg7Ei/NIN2ONZ0OvGf1RqtAX4PIbxYMvcP0COZHI/FQNbJK8N
	 SQZfDXqdSPKXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1660880CCC;
	Tue,  1 Dec 2026 18:23:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9752F49E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:23:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7DD97406BD
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:23:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ehEyK7OYZ2E7 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 18:23:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 84B1F406BA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=P6lR+ZGJ
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 84B1F406BA
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796149406;
 bh=KDvPHQuCGryLwR3/dUYTzOkehva1N2aq4lkERwlLpiQ=;
 h=From:To:Cc:Subject:Date:From;
 b=P6lR+ZGJAK70+rfdjUwrppF/FBdmpcUOXJVvaPb1nMp84KTYN0Ka6mZrqHo5zZVvc
 oFWeWbbA4GspD55Qeks95pXOLdsL4+gIpsStflSBqAt1ON2CI6iAoM0VXszRgpaw47
 lUEXL1v9fTbG6jKJkGqy6twtZFS9YhGaebLO4EZLivC7w7cZgA7DSoZIdEwtLvLp4Y
 aix3kJLyH2sL2ck2JOwQF0eqn4b+wtaorCehvadDcFy62Au9Uam6pMGJ1UfzRIgruz
 B6mikv8BMezRthc0U3NrLf0N8azHoLBXTTizmRWC9RWlo6mkUksAns2dT4L/paXsBV
 HfdX+f4m/dgBw==
X-KAS-Sym: v3:f51bdf72230551df:WfUsPrVOjUbX899a+PnDFs/K/iyNIqQbaf66wfHdye70c
 uDN5huU7M1S6rzLtiAdqshiVJJ68p3xWSMNi6NhJ9eUHyI/xVidJKZk2VuztSf+icJdyz11CQ1v
 JWhRhTf3ZvU1qMk5tSkNqPwJOWsPH7Qo5iWBafjdKNdNBOUBL+VVET2eKI5Mq1Fg7OI3FusWC5F
 norNdGq2rMiLUNZCJbXvstP4vKhPhp3Aw6qdVYcOgNvlGPFmXolki0/ohNF7NUi+Ah74erFZ2+p
 KIhgo+ZPkAxY/Yxjvn8Ai/4kzxKQdQ78RsPrNZhGV0IWCE0RAQ846ZBrfyuhycTotD2js6Lw==:
 Kq45GQS00Ogd2T5G/nKEQ62qpq1q15msq82R6J0LfuufJWuXMthOEifpt5goDO5dXRnDpF2fjdb
 lO8yAnhUAiHRifSXC3zVcFHRWuleFm3S5cPL7X4bB4WXmqkQ8fPEXbeyvPhXvW2efsHSTmY+JNc
 jPlLo43NqNvhlmptZySudhiTPJZINALhb0p6oqOr4cNj418JH1gydtrjd630+Ck+WmsUYtmF7VF
 10urPKh1jmeI/sSaDqp6WWUJMoiXWJ/6wykCTnryVVnocAAbj4yWNxCP87Zh3kn64vJWfDlvGZZ
 xoTf7pAgSiMULTEnfRoc7Y3q6eEOZYfcq8XY7D+5/2DwNden2Abfgp6/XuNfgdFcH3HOOlag5i+
 M4hqiMrIO3eiBDBz8RXBEmI89D797LYvpC1jwkIf9peliFGdTVEl7xK0R/ZLZnBNd2LE7KT+CET
 /rzP6t4uSjzEgxXGLawLl4QebXFhoHBtSkLsr/pGHXV533l4LRjKXJ8mFNZ/vAY3dQ23BhC5zDd
 NRgZzOX1JKVYWMNDGgtUqdn03D1p4yQrMV/mxEmhu2LGkTDgl4FUWV8aKP4xX4ONZ4BuaZr3ZaH
 w3M=
Received: from fli4l.lan.fli4l (p54a1be41.dip0.t-ipconnect.de [84.161.190.65])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id A6852A4C5867;
 Tue,  1 Dec 2026 19:23:26 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:51162)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.2)
 (envelope-from <bernd@kuhls.net>) id 1xYSVi-000000005at-1aYs;
 Tue, 01 Dec 2026 18:23:26 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Tue,  1 Dec 2026 19:23:26 +0100
Message-ID: <20261201182326.104053-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: +
Subject: [Buildroot] [PATCH 1/1] package/exim: security bump version to
 4.100.3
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://lists.exim.org/lurker/message/20261201.121301.5e115441.en.html

Fixes GCVE-25-2026-11-82-1.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/017235f7f5e7d82e3710864abe0bf5b415bf7c28

 package/exim/exim.hash | 4 ++--
 package/exim/exim.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/exim/exim.hash b/package/exim/exim.hash
index bff206a903..305caf6d75 100644
--- a/package/exim/exim.hash
+++ b/package/exim/exim.hash
@@ -1,6 +1,6 @@
 # From https://ftp.exim.org/pub/exim/exim4/00-sha256sums.txt
-sha256  04c9958bf15e7e3d518fb55f8b343cba4789447212bc699a9be2b1d11c1016f6  exim-4.100.2.tar.xz
+sha256  7eb66eb6b66bbf521e4bc3e30df6e4d8d7773447853916c0e0b4f290ad2a8086  exim-4.100.3.tar.xz
 # From https://ftp.exim.org/pub/exim/exim4/00-sha512sums.txt
-sha512  2c51c952dc873497bc33387299d016da5f46a504374426cff1ce3a79975bd8e2036d2ba800f8fa1cf619ebe242deed33c6b10a4a7ec2fc502d748703d9820de6  exim-4.100.2.tar.xz
+sha512  720505c03b2b6931f112dbf5cf662cb690a7d29addb0c7d3c348de73df61e12704d7f3dd1f6f424afd83fb96d249ed0f21ef9cb5bdc0ce88bb3dc34360367b3e  exim-4.100.3.tar.xz
 # Locally calculated
 sha256  edaef632cbb643e4e7a221717a6c441a4c1a7c918e6e4d56debc3d8739b233f6  LICENCE
diff --git a/package/exim/exim.mk b/package/exim/exim.mk
index b8f1698a74..2e8954f635 100644
--- a/package/exim/exim.mk
+++ b/package/exim/exim.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-EXIM_VERSION = 4.100.2
+EXIM_VERSION = 4.100.3
 EXIM_SOURCE = exim-$(EXIM_VERSION).tar.xz
 EXIM_SITE = https://ftp.exim.org/pub/exim/exim4
 EXIM_LICENSE = GPL-2.0+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
