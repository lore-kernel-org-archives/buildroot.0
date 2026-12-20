Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4862606A32F
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 01:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZdAYpQ+4;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=n621.de header.i=@n621.de header.a=rsa-sha256 header.s=dkim header.b=p4vvmTEj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A0EC58128E;
	Sun, 20 Dec 2026 01:54:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1iQdNJhlUQur; Sun, 20 Dec 2026 01:54:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C48A48123E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797731695;
	b=i2K6m+L0rP40/x319hNRKHb5x7dqGrphkqypjRcZvJzENX0G3+kmUQ79sVIyMJ7FNB34
	 g5Ya2ZqRc1sBsDuBAqq/Rxue5WAGf0IRW7rsHJTrC6bsn/EFfIS1TVREKlXDtJy2gn6jS
	 DThQNygHCQ26GeeIzd3n/oSM4dS3SQACu39XaKZd4Wn887iBHUZWysMfAZ64F39LylMXL
	 6/csIJdf7Ra5PurduQ+OHHO+Z66dI4nh9xrYcU3nstyJWkghFM6cOVwfnP66enlIsGDFG
	 Zqbj+N7naiKRqUu8aBzxn4cui8iiaICgtblGt0Ovx/mk7KNfkldU6nHBO5IbnlxNAww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797731695;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vXIeHUm2XOKTx8d09hiAxYPEE219532oi+rkbyugyxo=;
	b=mZwBHl7nL89stNYwTXBxcn6w3+kYEAuK/Pcz6qODxORJ3meW8RtqkqhLGlGCvjB8zdiq
	 mLZHvDJZrzuTtaprynhH/wz3Q/tu8AoUyZvUvEidxw1C/utBlOKuh/53Sjp5dYhdTde5S
	 BD7QUfyBHsoBZ4YAsXlr7AqhfXqY/juUrWJyuhVgVwB735eqzAp6y3cPtT8s5qMML+Zuf
	 j2KVttj14lmwzGXXEdAgP1J1UfgJlK6RN/cpLTTlTH9+NjmivFijjIGl4OawEO8ZqOxV4
	 mCF8Bi3TJo3uZNlh+PHHE2z72mQr/Tr+mCZldlmRIDoAsv+l0iVogS48+wONsG4ZwCw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797731695;
	bh=vXIeHUm2XOKTx8d09hiAxYPEE219532oi+rkbyugyxo=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ZdAYpQ+4Gepc2hLZ+OeOdCfxkFYimPCLTy/2ON7u4bg/eX23T5B1LIy8khjajKtLR
	 J+VjnoZuQTGnpbgtGvL5rywAvCwZMW68neTB7skxAuI/G8TLgc1rMuRX9MCkdLFzZO
	 YZRpOWgrc7E/F+8X3/pksA1Y3UF6o4VieypBMTuhR+n80XWe3OWc1guL6gsKVEiYgC
	 fg7u1gH+py59y7y8M8JjHLfvGQFZgNCC8KeWpoAlWmMC7k2mXxVZ5yKqa0eiK/KRD7
	 DP+L3udT2P/xayBgIJZuswSL+2g6M36AQ8sP8GgWBY8b3W7ryqrBdqlt6AHNLfp7rz
	 sAFdZ/O4oS3PA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C48A48123E;
	Sun, 20 Dec 2026 01:54:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 20B2C111
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 01:54:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 049C0406D4
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 01:54:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GKQGKTHaKOYA for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 01:54:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9D338406C9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=136.243.2.102
X-Greylist: delayed 421 seconds by postgrey-1.37 at util1.osuosl.org;
 Sun, 20 Dec 2026 01:54:52 UTC
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=n621.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=n621.de header.i=@n621.de header.a=rsa-sha256
 header.s=dkim header.b=p4vvmTEj
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=136.243.2.102;
 helo=nyx.n621.de; envelope-from=fl@n621.de; receiver=<UNKNOWN> 
Received: from nyx.n621.de (v4gw.hekate.n621.de [136.243.2.102])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9D338406C9
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 01:54:52 +0000 (UTC)
Received: from eos.home.n621.de (localhost [127.0.0.1])
 by nyx.n621.de (Postfix) with ESMTP id EA277E0026C;
 Sun, 20 Dec 2026 02:47:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=n621.de; s=dkim;
 t=1797731265;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=hChQn8GhhsDjkL6BN0T1mt1wKKzwqqI1iHcVRARMp4Y=;
 b=p4vvmTEjCauj590aRftc0D0vk8+npKNF8U//9uuNL+zjYdHmS9kgQYySfj+BtYE2w1qfsw
 PH1W1yaiPmCTSDbuf3TwC++3VSTwMf59ouww6D+hOBV3fBZZ9uSTttmUSmWMjeXmn0Zffq
 jM/7i5wwgBCXG6SB0ihBps0/+PS6HyI=
From: Florian Larysch <fl@n621.de>
To: buildroot@buildroot.org
Cc: Patrick Oppenlander <patrick.oppenlander@gmail.com>,
 Florian Larysch <fl@n621.de>
Date: Sun, 20 Dec 2026 02:47:03 +0100
Message-ID: <20261220014740.2164-1-fl@n621.de>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/minisign: bump to version 2.0.1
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

Includes a year bump and editorial changes to the license file.

Release notes:
https://github.com/jedisct1/minisign/releases/tag/2.0.0
https://github.com/jedisct1/minisign/releases/tag/2.0.1

Signed-off-by: Florian Larysch <fl@n621.de>
---
 package/minisign/minisign.hash | 4 ++--
 package/minisign/minisign.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/minisign/minisign.hash b/package/minisign/minisign.hash
index e918891aa8..a4028435fd 100644
--- a/package/minisign/minisign.hash
+++ b/package/minisign/minisign.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  796dce1376f9bcb1a19ece729c075c47054364355fe0c0c1ebe5104d508c7db0  minisign-0.12.tar.gz
-sha256  01aa50818d6609e85a9610b7d04da037e8b28bcf3bb5b5b4963c0c3f7abdabbd  LICENSE
+sha256  7e3667e239d991f4741e2ad5471e789007fdd76bc753a20e9147c942ff47a6fb  minisign-2.0.1.tar.gz
+sha256  5f3843b900b6c2c3cbfae81c6e952d6a805ad0630a877352760341c1c2e6e9c1  LICENSE
diff --git a/package/minisign/minisign.mk b/package/minisign/minisign.mk
index 5cc8e14cba..18ef757e80 100644
--- a/package/minisign/minisign.mk
+++ b/package/minisign/minisign.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-MINISIGN_VERSION = 0.12
+MINISIGN_VERSION = 2.0.1
 MINISIGN_SITE = $(call github,jedisct1,minisign,$(MINISIGN_VERSION))
 MINISIGN_LICENSE = ISC
 MINISIGN_LICENSE_FILES = LICENSE
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
