Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F61606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 07:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VIzKZ8Db;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=LnqT4wkv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1C8FF407CB;
	Tue,  1 Dec 2026 07:46:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uR9wLSgUmA4o; Tue,  1 Dec 2026 07:46:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2CE04407C5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796111185;
	b=S2v0ZBc956gR0siZZShMxSSnwgj1pRP33ZdtrB9aBLINICpfx1iJpqsa6Wjira/3SDIi
	 6fqHStnmh6lSQ2/D9dAWE95CGWoPUx/bensRKuBGJcAsieMKNz9S/O6PXkFzdXTuYD+8k
	 seHedZTMYtjomSEgZRMjYgnzrZGMJyii5N/RF5YcLQqxF7DJWGvRPyOvdkRGL0voCf69s
	 EnQX0qSw7fTsNuqV3nJPQEGPOlukUcYX7TZOpE/+5LA5ASgPwaFubgrcD3z7QPteepoh2
	 IN0FwXw/kTVqZluxtWkZMA5XZSFdNmRhfdyIyNW2CHVCfrO5nPpzbkz4pItTQ4670Eg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796111185;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=OH3YllwNf/RmxyBjsh0hKfdtpCLr7ph3W1qFw1TMMUM=;
	b=rWS1f0unxhAH/GTtiWuLCRtbUxGuIVLPSqo8ab40I6IOjL/iDuU9q+7VOrtn5cpUhQmM
	 iWQIAh3QOALWkudj5gXQN5QixSPMTtZfjoXMoTaa5WdLv9fRUce5ZZZi79Vd5xlsGaarc
	 YVqSg04fleSyKhNIGpvKfI6Yp/VwWMgS+uNeVEL4OJH+7d1Xs27NKTtiB4d8yjpXyRlST
	 MGiYBcA8b14cJ5gID91kvh8o0WXjsKPR5b42JEjOYNG8ZpLfkIfjFSwRJLNWDcHAR/+Un
	 cov40pzD8jppJysmYSQc3RMY6CjdKspJpveqzbmNe5XXeFjQ5PBf2J136MHSbsTyNUw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796111185;
	bh=OH3YllwNf/RmxyBjsh0hKfdtpCLr7ph3W1qFw1TMMUM=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=VIzKZ8DbJ+B/L1/uffcuAkOIGLuL0yl0XNoxIzyGomq7QsZGNhmB73ujHXyLsS9Ii
	 d90UPEAkTZplsemfoYDsbOi/OXQxluje64f6YrAs2P993Rxasp83yGBMK+YW9bJPzs
	 6l11rCfi9d1O+f44QKPvUtnR5I6w3EjUoVpKdM/VQfNzyCM/WLyCMs7kQlEMHVVelI
	 1llaiawHLC4jTYKCBHwAcWQaOqJuegkuLByUqNbmJiSa+mNsHow4W8eCdH4Kn/vee6
	 3Eog/68eoQV63WTxNKO6jwlqO2G4aFBs+doNa2xvgRL2m/H7IFp/QWqz0w5g49JVFP
	 LORniGpOcGoZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2CE04407C5;
	Tue,  1 Dec 2026 07:46:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id EF81F325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:46:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DB9CD60837
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:46:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eb8OfSUW4eTy for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 07:46:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 461FC607FA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=LnqT4wkv
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 461FC607FA
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:46:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796111179;
 bh=iI2rRdiZFi55AhPPGCdURnHrGzSmuKVs01yiBzmUyP8=;
 h=From:To:Subject:Date:From;
 b=LnqT4wkvD1dLexdjqilH2/rBJT0YfFHbXHwhHTl8U2TWixg7pDvIpMqnbkdSqmK9K
 0YSYNuBHlBq1Xsn2tLhtfOSbvp2w8A7i7n1nekq47tvaFgTarj4aZYusyU1JMZrBTm
 nm3heWoLURvffvkK+T3GeKDvCOR+S7ad5gu2rXPppc/V9y7jukcIYTgbP0+VYtNqfg
 6qAwX0vcSdL32ivDd0dBabd4lFaeVOVdSkA9J/Ey2gWPW3wQYsxyG8Ynx5LY3NYVUp
 NR1pG3vq2rA5P0rZQZABD035cEo4UBGQTAw8KaRF03NOrf6xwIslu1BZx0neHZdqdu
 JuRw+CeX4ahxA==
X-KAS-Sym: v3:f51bdf72230551df:NJAJ69fCMWphq8xgYa4NqS3i7bOk4CzRVuFChJhf+zts9
 mPP7nGyXU7Ei4hpfsbl5RnQqBi4sdac322vpBZsDsweQ6sn3oTZuEVBHlwYLIulovlUX2FLBH3X
 lLtRkp4mjc1r4yzVsjw+YREUOeq89TvuKEKrG4tw/MLVBPNarHXCwHFKRH0SBXFvgWZAoixEZtu
 w62oXxZpASUGoTjgu4WJng3lz3hw5bMBxqFEQSDmUi2Qb357ud5nWZzeUET5QT3vF73gaTkHkco
 Dkm61iH+8qmKebHFNxLxm7t8EBqvZIAW3uaRNwQvCQoz1YZqO3+G+x1rpOFCY2oNLhGZ/uyA==:
 ZEpokt6cIU2pK2nlUgGNgBB9qIp4/F0uVvuV9UidoJ44wTa5BSZz4ts2X6b5fehDUh5xhxfMknA
 O/GhBObFWhkknz5g5uhZqQIbNXXo3D4yn1qQ2ejGoTLipPFqMAVncVox44dYbyckcpHGKncDuGv
 UaS42q/uny90im4/qz7CIFmEmZp0u6xSkdEuqG1GTucN1wAf64u09CWA8pWO10iPEhm87hZUrnS
 r7JMqMiwb0MI/MuVC6on6QLfW4I/6RtjHSxUHAj4qB+Y38LMe80DXhJjorVnXpBE4a8SYla6/0m
 a7+lVQGGeQPExoetpTAZp3RhEHzDmV1Bm3xD6dLH334xzyRf4YzeqvQ1Q8yhvkA7Rm+Z522DkjC
 CfU9WvM5Omgg8+zQhIFlO1zi6KHvk3oW31n5GCFLFDm+ZvWcHWWgwviU3ek+5eM9K6EVBOaNPHR
 M8fwgkcvWYTnekmn81Ek/BptVMG5AP/d6Q7mS5w+efYtidFP3FDUR/mBsbiwBTt3nbiWz+wljxt
 7WNgSZfOxKIWHPaI5yNd1b3PH74Eb7Vpw9E7yLuxHi/ERVDFpoWJJ4ivEZ64Tp/puJMGJt8Wqev
 2/foeGWYX/7tiIEetbJC+Q5Aij0tM3OcwuTvXGYFJeMC
Received: from fli4l.lan.fli4l (p54a1be41.dip0.t-ipconnect.de [84.161.190.65])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 70B79A4C4DB3
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 08:46:19 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:33010)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.2)
 (envelope-from <bernd@kuhls.net>) id 1xYIYz-000000002vK-3IZP
 for buildroot@buildroot.org; Tue, 01 Dec 2026 07:46:19 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 08:46:09 +0100
Message-ID: <20261201074609.18379-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] package/samba4: security bump version to
 4.25.2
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://www.samba.org/samba/history/samba-4.25.2.html

Fixes CVE-2026-120377.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/7d7b08d25cb121430fb9143f227bccb60ca9f144

with the same exceptions as seen with the bump to 4.24.7:
https://patchwork.buildroot.org/project/buildroot/patch/20260910203818.2550925-1-bernd@kuhls.net/

This bump does not introduce new build errors.

 package/samba4/samba4.hash | 4 ++--
 package/samba4/samba4.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/samba4/samba4.hash b/package/samba4/samba4.hash
index 5b4e95639f..cef1e90b57 100644
--- a/package/samba4/samba4.hash
+++ b/package/samba4/samba4.hash
@@ -1,4 +1,4 @@
 # Locally calculated after checking pgp signature
-# https://download.samba.org/pub/samba/stable/samba-4.25.1.tar.asc
-sha256  7f367545bca69aa96897628f82f0f04d4b66b3bcb36cb978b9bb952c4b4c428d  samba-4.25.1.tar.gz
+# https://download.samba.org/pub/samba/stable/samba-4.25.2.tar.asc
+sha256  d9b01dace5cadbc39f103eec4def471edce9af6c84f5ade95ecf47ddf0509f26  samba-4.25.2.tar.gz
 sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  COPYING
diff --git a/package/samba4/samba4.mk b/package/samba4/samba4.mk
index a1f056b0be..ce1912269d 100644
--- a/package/samba4/samba4.mk
+++ b/package/samba4/samba4.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-SAMBA4_VERSION = 4.25.1
+SAMBA4_VERSION = 4.25.2
 SAMBA4_SITE = https://download.samba.org/pub/samba/stable
 SAMBA4_SOURCE = samba-$(SAMBA4_VERSION).tar.gz
 SAMBA4_INSTALL_STAGING = YES
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
