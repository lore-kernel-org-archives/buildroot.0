Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B0C606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EPjQER4n
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AE616404DC;
	Sun, 27 Dec 2026 14:45:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wBD04YHdcFND; Sun, 27 Dec 2026 14:45:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C4A9C404F4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798382755;
	b=qmOCctSAZUd11C9D93wyKMxLeieIiJDb74ZNtdgW4WNKxp/o+R4zL++hJFKdIC4cwTz/
	 lXQ0sjHznEU0FqYcokN43lEpUsNYcqpVcaoOau03M8PRwUWOH5WdghAsUFvqKzor5ItKY
	 +Gi/LMAZTUl7IozYQCPg5rzvrN3kU/Eah5LF5uc7Tm57wvSm0BMLbROvW9JudljWHyRtP
	 ASXbZSpQDaPLltfL6vHDFhkQn7RCvGZ4oPKSok011sjI42mzwZZElgwqbthHGJhY8q72A
	 tVG5//lsPzoYzXuc3rNlOCbAmB9XUhMnWQCKTOxZopWASmRKCAPlSJGHljrbVG58f/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798382755;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=byqMLDTyDaO0Pg8MRJu8ogWJ1NDcMckn3SakxLguchk=;
	b=ZnHTlj4jCoHlMxiHJRbkJi2PJTnbEMWiPcQfr43WawW2qzZl7jQc0vxnwPZ5ohmW+FwY
	 QINzsFDBVyPioAIujQ2AdEQq2NdsX1Po+FrYxKHYaoKO2+Z6BF1YsZQCYtxOSb+2S9lsf
	 whShCYZUJ3hsKa4HeBig0Ld1Bu3wTZ4qM4BiMtN6kdvqrGHvg0IDbTdqYHv9HRho4TNUG
	 x5dUsxNenDM6TO0I3thoIe/XDMPN6l9vTP8GlB+/dHiYcyuH1LoNco0AFoausb7IUe3O1
	 RP7TUFp/CJ+RxDYCCTtoGRHsQsqZ8j1CwoMw94JN9eMe1Xy8AKE8an4LnvhYz/TcVbQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798382755;
	bh=byqMLDTyDaO0Pg8MRJu8ogWJ1NDcMckn3SakxLguchk=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=EPjQER4nPskvA64Dh8/ymO4MSin9pQWKZyE4N4me+fBgJmBESwyshNI+oyHWzEI78
	 7zrmKGmMRiUlwpz3AUHfVXPjagIvA/+4X5kvTbT3MgVUNwd+HmIMKH4oYm8AH0n1tZ
	 +ik5Ka48lMayVbouktpk8hu2wp+wavl0HRv2ibGP1ZUCqnvClJzXOE93Vu7y8FKwlj
	 sWkH4p5q7ajlT1AOEdl2W9IPEgwD3EolKcrfq4YPErJ8hEUq3iAeO6eiAuHVbuy+je
	 vRZ1M2dtaKClji6pOKy7JP0S7aDsuRYOSdHoWKh5DXfB6ovfrbzu06WpXgC8Ryxp4I
	 hapFvkmvRwD+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C4A9C404F4;
	Sun, 27 Dec 2026 14:45:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D61C8A0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:45:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BC95C404F4
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:45:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 889McGE5_OuC for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:45:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 78029404DC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 78029404DC
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:45:52 +0000 (UTC)
Received: from home.juju.sh (unknown
 [IPv6:2a01:e0a:1065:2100:52d9:65fe:2df3:c492])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPSA id 284AA60136;
 Sun, 27 Dec 2026 15:45:49 +0100 (CET)
To: buildroot@buildroot.org
Cc: Julien Olivain <ju.o@free.fr>
Date: Sun, 27 Dec 2026 15:45:40 +0100
Message-ID: <20261227144540.774773-1-ju.o@free.fr>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/fwts: bump to version 26.11.00
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

See release announce [1] and release notes [2].

Upstream commit [3] updated the homepage to github project page.
This commit updates the package Config.in to reflect that change.

[1] https://lists.ubuntu.com/archives/fwts-devel/2026-November/014240.html
[2] https://github.com/fwts/fwts/releases/tag/V26.11.00
[3] https://github.com/fwts/fwts/commit/67529f63a4e6f7144d100ce543856f7666946dc3

Signed-off-by: Julien Olivain <ju.o@free.fr>
---
Patch tested in:
https://gitlab.com/jolivain/buildroot/-/jobs/19339003391
---
 package/fwts/Config.in | 2 +-
 package/fwts/fwts.hash | 4 ++--
 package/fwts/fwts.mk   | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/fwts/Config.in b/package/fwts/Config.in
index 2d9b09a53d..8f747f6cec 100644
--- a/package/fwts/Config.in
+++ b/package/fwts/Config.in
@@ -29,7 +29,7 @@ config BR2_PACKAGE_FWTS
 	  For testing EFI runtime services, the Kernel config must
 	  have CONFIG_EFI_TEST=y (since Kernel v4.9).
 
-	  https://wiki.ubuntu.com/FirmwareTestSuite
+	  https://github.com/fwts/fwts
 
 comment "fwts needs a glibc toolchain w/ wchar, threads, dynamic library"
 	depends on BR2_PACKAGE_FWTS_ARCH_SUPPORTS
diff --git a/package/fwts/fwts.hash b/package/fwts/fwts.hash
index 6b606e4db4..ecf4c94329 100644
--- a/package/fwts/fwts.hash
+++ b/package/fwts/fwts.hash
@@ -1,5 +1,5 @@
-# Hash from: https://github.com/fwts/fwts/releases/tag/V26.09.00
-sha256  dd322a2392665113576da3392fd422884646f261dfbef72f741d7f6cc87c6503  fwts-V26.09.00.tar.gz
+# Hash from: https://github.com/fwts/fwts/releases/tag/V26.11.00
+sha256  d7cdacebafafa552ed9eca41c2695ce555c3ebe97101ad1b8c14b15f99bc7250  fwts-V26.11.00.tar.gz
 
 # Hash for license file
 sha256  1ec8cffc8cf213afc5d854027d746c80e638a13b1688f2a352221490c681c54f  debian/copyright
diff --git a/package/fwts/fwts.mk b/package/fwts/fwts.mk
index 3c2fe96e11..b004ccad79 100644
--- a/package/fwts/fwts.mk
+++ b/package/fwts/fwts.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-FWTS_VERSION = 26.09.00
+FWTS_VERSION = 26.11.00
 FWTS_SOURCE = fwts-V$(FWTS_VERSION).tar.gz
 FWTS_SITE = https://github.com/fwts/fwts/releases/download/V$(FWTS_VERSION)
 FWTS_LICENSE = GPL-2.0, LGPL-2.1, Custom
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
