Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3214606A333
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 13:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lSJdcUQD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1A6B780E18;
	Sat,  5 Dec 2026 13:13:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7zxH_KGjpvVq; Sat,  5 Dec 2026 13:13:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1989480ADE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796476407;
	b=rTkoJAxMw29IUsB1k5GH5/qeb/bG3zQ5A4KExoshaBvhrWoNuCIGTMpR2YCjw3pGt3QA
	 102OO2g/oiWzoDtghPrem78/EIFLd9V75ddwYgryyxCuDZRMrvpvRIZ67VWkNaW4IPN+M
	 sgzPnvX34yWCnl47edwPsYJlCJdOy9fOqfPP83nVIyDKCzcXV1nhvUf8UQUrn+oxLGUVB
	 ut29I9OsR2SKXcGgE2F8S5kBYnt5Iyxfsmv7EemqN/ePisyDCyEgBhmlXJ2liOM0HAshn
	 sr+CmJcGK0d7GPAE+itZWkItxgsf8CLvTdAe+2vgtLc28wKl3HzuIF+sik4nDxeGq7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796476407;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 To:Message-ID:MIME-Version:Content-Disposition:X-Operating-System:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=nS2EyETZaYrJiF9+TechAIbRvh+RBWL5Ua27l9zaBx8=;
	b=X03iRYtYiahQPtf4PYitv/o+NqHeJs3aw5gRBuCYHdf6/6ApbSM6gzWnyrB2zjb4i4ky
	 R4zjRqsoOYmvoG18UPElIjE6hhuKyXUY7sml8lEsPIBuQef6bAAGswm9tVA7GyFuB6THh
	 0mIBduQHaymo1Hc6MRX+6tYvAq3Zn6IGys18k4bhbMK3x8yBJflKlUYhhxf1BNw7y3QML
	 3NaeINJMkm7ChMS7RRe+glcgTSXrmbqlQPi9ql7hkP+7Cb/uScPyr769ULZ6gTgJwVMBa
	 rnHWZw0ydQZgo6a3MZxG+hQLqaG4wlGdlIa19G2WV2cnNzgzpLoRU4PIyp/Im0+1iXQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796476407;
	bh=nS2EyETZaYrJiF9+TechAIbRvh+RBWL5Ua27l9zaBx8=;
	h=Date:To:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=lSJdcUQDntho+Oggzxf+Yc6hmfN+CvK9dLRF8ZBBxx1HwCwx/H5pwNShkVdSCXUO0
	 LEGqa79ONK2CqVT37lsJXVV3F4L978i8aGnSjOKZn9dS+J0cDv1FuZHCiaU43pLBlO
	 x4l51iANS4LeaOD/yJF5lWOBACUYONzAVCS1OGDbf3TyTzhnMfQjnyWAZaHB+WAWyz
	 +asrsd1xGelvUhrT7qiJC+2NcxtQlRxtISTfdBxdMJHPuQ1SexmEO+tgP811SsE3Co
	 3j2uhq+3mV5RdNBgGDTrfT+iP7z+J9oJauSMGPc0h0syhX5zM1lw8EZ9rviF4nfmUh
	 DUhJII6ihLIwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1989480ADE;
	Sat,  5 Dec 2026 13:13:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 191162BD
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 13:13:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EFD7660657
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 13:13:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JD9PYQU0mij2 for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 13:13:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D1E5E6064E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=89.238.66.15;
 helo=helium.openadk.org; envelope-from=wbx@openadk.org; receiver=<UNKNOWN> 
Received: from helium.openadk.org (helium.openadk.org [89.238.66.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D1E5E6064E
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 13:13:24 +0000 (UTC)
Received: by helium.openadk.org (Postfix, from userid 1000)
 id 3EC6631E0ECA; Sat, 05 Dec 2026 14:13:22 +0100 (CET)
Date: Sat, 5 Dec 2026 14:13:22 +0100
To: buildroot@buildroot.org
Message-ID: <axQN8lA0Cme3Gytw@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
X-Operating-System: Linux 6.12.113+deb13-amd64 x86_64
Subject: [Buildroot] [PATCH] package/chawan: bump to version 0.5.4
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Waldemar Brodkorb via buildroot <buildroot@buildroot.org>
Reply-To: Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

See the Changelogs here:
https://chawan.net/news/chawan-0-5-3.html
https://chawan.net/news/chawan-0-5-4.html

Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>
---
 package/chawan/chawan.hash | 2 +-
 package/chawan/chawan.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/chawan/chawan.hash b/package/chawan/chawan.hash
index c2953492d6..0f2e46e0e1 100644
--- a/package/chawan/chawan.hash
+++ b/package/chawan/chawan.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  21201936aa3a5ff0117fd55bfa1805ab77647761f4341fd2f77eca15bb66c807  v0.5.2.tar.gz
+sha256  2be3e06668664e981569c22167543e61cd6ed1a3b114dbcbda6679020eb82ef9  v0.5.4.tar.gz
 sha256  7e12e5df4bae12cb21581ba157ced20e1986a0508dd10d0e8a4ab9a4cf94e85c  UNLICENSE
diff --git a/package/chawan/chawan.mk b/package/chawan/chawan.mk
index 8654cdb73a..0479f4e054 100644
--- a/package/chawan/chawan.mk
+++ b/package/chawan/chawan.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-CHAWAN_VERSION = 0.5.2
+CHAWAN_VERSION = 0.5.4
 CHAWAN_SITE = https://git.sr.ht/~bptato/chawan/archive
 CHAWAN_SOURCE = v$(CHAWAN_VERSION).tar.gz
 CHAWAN_LICENSE = Unlicense
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
