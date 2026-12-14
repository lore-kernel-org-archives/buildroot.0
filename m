Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795DA606A339
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 07:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kclJsTob;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=pIbTnOnr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 525F360619;
	Mon, 14 Dec 2026 07:52:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZKcHaZE_B0U6; Mon, 14 Dec 2026 07:51:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 288B06060B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797234719;
	b=lj2sM5c9vYk83MCzBYe6qEhEgo7+sJGJe1jPXxiTDr32KxA3MKTHVCyVjRX7Calvf4qq
	 MxEOUw2oeJeWJdy5xgcmppNc3Q4rwJsIOuQn/qHu9DqEoCJ947B8dyiqmoSRwfETKt4x9
	 oUeAIRGXxlQjXGXLaqL44+ayN5gRYLDjJuyXsZiTItFA0CHoCrxEZZ72SXqtoBxbiKx+F
	 TrioKNyJzA3KTzZpbeUjQbVmpgl7b9wuz5cqJvCShcuaph689yHPT7v7aQEqn3lC7eN9K
	 IsOnojCcUm52lcYasdpR0D7RnHjLKlv7VIKWESUMxq9pFEzc0V6r4P/UzLHe08a7gBA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797234719;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Date:Message-ID:X-Mailer:MIME-Version:X-MIME-Autoconverted:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Vl6EzOLD16YrV7sX5+LZ00OSkrsokj8uj7+tDe5eaTw=;
	b=WrrjivfOMpY1dYeiY/TGoSEDqZJEEhjzUpaOg/7NJ4HSeu9JRKyayQfpsuQL+FUb+3G3
	 zR9XaIfzIN/BuVMxWGKB2TwZ5XZ9eDBcjAAKfDEsjaXR8BPAPrLiH5JM7KW1Cc59NWT9V
	 PYNXIwQvILYijAHVTelFeB7EVg4uoIhUDm3u8px4xuU+ySch+8y0RpI6r1vxjPG6hYAqI
	 RSJDvDkOwrHZMv78+vIU2ClqJExjuWTZr2sdQvrTCgw7ImG/FNSZ7ed2c7i8dumdyucG0
	 GVWrAKIM1xnv/KE7hBCnaZG+8vCYMfvcbAWkwcZSf93py6ddlQoEpXwo8ARJk/t2ekQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797234719;
	bh=Vl6EzOLD16YrV7sX5+LZ00OSkrsokj8uj7+tDe5eaTw=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=kclJsTobgai59vV+JAgAkr2CRRXOXm6LPzU2b/tKE3EUAzVgzXHM+R8qPXH6s+Sbz
	 hxGtPqhD/iAKlSLLDc22xX7WTdM0IyDTEvYdvsVGezF0S7ay534TU/tMitHYxdaGni
	 /U4uP0UbEAn7SbmkT88Ly7tZ/Hvl47qduxN8Lfbdw4QfoDIw3JYF8DwmuYKtgcGfiR
	 NYlvMyyPyXgnakxlmn3YW1/wAMCqYY72ZMjvJpNgBHx4tVY7U+ED3V7mvB4sQ1X8e5
	 kTIdC1WHbZPS3SmpQspdtTVu3e9CvqFM7RB9HC3E9RMLIyUk+ZlReORqoeiqE1TPrW
	 vRXB1wqHIgPOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 288B06060B;
	Mon, 14 Dec 2026 07:51:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A4C2B105
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 07:51:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A1EC180BB9
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 07:51:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lmdItQZKHsvG for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 07:51:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8F1D580AD3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peko@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=pIbTnOnr
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8F1D580AD3
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 07:51:55 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=pIbTnOnr3JlzXQLy1O2pL/nwFA/uM0kIAo4RNV9AOY9CUNfDRkl6UepIVEALo04bXxxROdZJ5f9i03fmopzMYk+GEo5QwQRYQHi5rcOg6BRuI5WTqY7NU9bzc9vh3enddTVcR5VLhN85DR/SYF3UJ4xrODqe22w3cPv1fNnsdv5qYs1nu8oGCw2NRn90CAc/rBLRp/M48w8unoJMmMaqYy5gCKcVENITg3yFDNTOQmfrA+4TtXqM6YM7WPwklFoBJUxf+3AvVfRNGUkpJPZ/zQI556z+BFtWDRXZ7LiHyhUzQpaJ0i1CsGrkAujhlM6HLaCNyi3fbY47ripEEWPfLw==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=qjoC5M1cUtBf+4X8ObejuTM0Dcky6SBVuJn3bI4Dr48=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1789842194; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 07:51:51 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peko@dell.be.48ers.dk>) id 1xd0qc-00000001VBR-1xfp;
 Mon, 14 Dec 2026 08:51:50 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: buildroot@buildroot.org
Date: Mon, 14 Dec 2026 08:51:47 +0100
Message-ID: <20261214075148.358160-1-peter@korsgaard.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Subject: [Buildroot] [PATCH] package/luksmeta: security bump to version 11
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

Fixes the following security issues:

CVE-2026-107565: Incomplete gap-boundary and overlap checks in LUKS1
metadata allocator allow data corruption

CVE-2026-111555: Missing slot-range validation permits out-of-gap device I/O

For details, see the release notes:
https://github.com/latchset/luksmeta/releases/tag/v11

Signed-off-by: Peter Korsgaard <peter@korsgaard.com>
---
 package/luksmeta/luksmeta.hash | 2 +-
 package/luksmeta/luksmeta.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/luksmeta/luksmeta.hash b/package/luksmeta/luksmeta.hash
index 5936fb56f3..eba3b2c783 100644
--- a/package/luksmeta/luksmeta.hash
+++ b/package/luksmeta/luksmeta.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  a842538ba39680c8319c41dac0bcc082fe40fb43342561761925c0daa1a48f28  luksmeta-10.tar.bz2
+sha256  0a9649fec5643cdd33329bda01e1826754e653818b9532464c7dff49af47a3cb  luksmeta-11.tar.bz2
 sha256  4b72eb6b5a336cd3ec837cc2d6347c23bf7574168db6b4802267700b93021abf  COPYING
diff --git a/package/luksmeta/luksmeta.mk b/package/luksmeta/luksmeta.mk
index bfbda9fb36..23ff1cb9cb 100644
--- a/package/luksmeta/luksmeta.mk
+++ b/package/luksmeta/luksmeta.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LUKSMETA_VERSION = 10
+LUKSMETA_VERSION = 11
 LUKSMETA_SOURCE = luksmeta-$(LUKSMETA_VERSION).tar.bz2
 LUKSMETA_SITE = https://github.com/latchset/luksmeta/releases/download/v$(LUKSMETA_VERSION)
 LUKSMETA_LICENSE = LGPL-2.1+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
