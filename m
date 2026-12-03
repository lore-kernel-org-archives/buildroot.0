Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B4A6606A322
	for <buildroot@archiver.kernel.org>; Thu,  3 Dec 2026 21:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TtUXuMZf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=aXGvuVsO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E2C79616FA;
	Thu,  3 Dec 2026 21:02:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w8f8FEEch7Sq; Thu,  3 Dec 2026 21:02:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 64190616CB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796331761;
	b=Y7Ka6/w7FxeYKtvEEeQKCdn2WUZx2D9wRpDmIcpAQI6YSJpR+lIAcCTiNcQHaC7sxR2/
	 kFCaw3kKo0y3vu7N8YsHk4k7bwg2cSu0Fya2jj/NzjyYMoBWZ0v5gZ37twY6pIPXNC6iU
	 P+jCYbbPFsaORPnJ2ZvYFIrGfzWOWuW0zbUv4Jy50HjNbjxQ2tCN5fPmKPyQ8qxERFUE/
	 i3cQirvP5Fo0WnBzt6ORESlglznetYCe8Utgxaodngq/UKOJOMl7aFyzBHb8AwMPVXb3Q
	 G36tvKTq5hFV0Hw56GdYhLj2aeyorCxOLndrsDBusL+Tboht4zREzOOlmupzCv0kb+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796331761;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=h68KM+Csq1QMhr+hkP4xQCWiGRWcNv+BBl/iLqpqpDE=;
	b=bcxLLaKg8Pu47hXxFgy+e8R1aHJJ+h5POgleZc7W8ykJzG4GyplrUdpDmUch9M/UUKN9
	 3dNqkgjU0DVnESccqIXPIi6V6c+4drAysq6nqJbRLyXwbn1SF39J2GdplGsI8Kugmgk+7
	 UpmBJQXf1fofoZTdTwHQWH7XgtMiPykPAKOS+wbcrIip0QEd+3tzDWQh9MXSi8E5bHwJ2
	 u7PdIYK6PcHeXp+i+90ey4zdnrEpAxvnf5GozCe3GaG0Pbrjt27CYj3Jq222HW/04Md1S
	 rnZ6JTw92acS6UPznQNWfgr9vnDXFGp73W+jpbeX/9B9jg5/s2JpUeclIwJuoaiJH0A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796331761;
	bh=h68KM+Csq1QMhr+hkP4xQCWiGRWcNv+BBl/iLqpqpDE=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=TtUXuMZfmebgBw1sTrDiT+CZMaiJ+R0ubuPXNePR3k4PBTTI+jZrig+teggKmaDA1
	 4zOQ+tMUN3bWtFV54ggQCRUVe3pXIwKJccW98NBHWlCl5iuVkouDZUqJw7nspK+y5W
	 qbHQQw3MCqY4R/tB7wpyIdXWETzQReqigQZoPXePVksgQptWAqbQ+K3pWbeEyPhpnh
	 ibj80tDSRXGKtMnMspa9qWKD1YNOc+w1riIBaC9sD38o3XJyslC2XmiW67/VYCAQrU
	 JDC1xrgEqdLNHIK3K6eoTLMBOFpvJVk1wDGq+3/X6TDzm0z+08V6VXsHW5x7P2tnxc
	 ZiCSWEb+ApFng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 64190616CB;
	Thu,  3 Dec 2026 21:02:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6D49939B
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 21:02:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5F68B40A46
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 21:02:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Gec-Dx9fap3 for <buildroot@buildroot.org>;
 Thu,  3 Dec 2026 21:02:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 28E8840A2D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=aXGvuVsO
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 28E8840A2D
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 21:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796331755;
 bh=Le1xNEJ/zG4U8nESDXda02TAAPI5AIWCj0aSKO/qvaI=;
 h=From:To:Cc:Subject:Date:From;
 b=aXGvuVsOAcStbTSXfoJR1WdXjUwk/RE7gCgYbVHYzAGy9TrL+jiNl1kSzelEtQItR
 06XcaDqUqrOS1effEwg4LyldYWs6bV1hxw9PrOCWmn1iE+xZwzWI1Oboi+m8oYmExb
 oLnQ+nBiO4Onp3GAdfJ9PZpsEPU/+6w6vffSHQWXSzy284dr25B7b6tdVK14i8ceIQ
 y0MyUsTiiqI6xudEJ18KITFTuerAg6TXisT028WkOPbgc1oOba1GVKDmwgcqVyTuat
 Oa8jaxdzICrouj4Fcrj1DKhmgMGQRmMzrar9TELo8aVUR2zR9KAveqXDAoefALvSYh
 ZY2OIkdM2CeHg==
X-KAS-Sym: v3:f51bdf72230551df:e//EOzcOVXbYWa16AlfhwzsJjLhevHiiCsT+W332kR8v6
 Hf3YGIdGjRhhAaupd4SzYpH3w3IDvCba1otI7g8hdc147L7WGACQeM1eAwjeaein0Jv2AHpW46Q
 hkR1aqXXZfDmLqCm2xoDm9KCSxwxon047stb+TUsqvXh6iCSQp1cFe5av10iUb4ycRhKnbAzpUN
 fXMgUyhq8PN3E4JnT18bwAHipyO0PgXBzRWoB10BSFtOPYx83jTn3bTBfwosSeUUZoiy5Y8F3Vo
 dzD/x93mR8xtCi8Wxjp2eRiRirUptd9xEoGJC1qgd/+qZl1pnuVPUXSOt3gGqaWqdNPJuZ8g==:
 795Y3dNzxhqUwua9tXJ4jvml6MWeN6B4uC5RCOv/2/VUtAVi+t/OqmG7PLPjUWoNGAkt/aCTqkJ
 G7N0B/SEGSXFzLfmxMm3Qh6CO9LUcyfwSxuLDV67y0rb3ntEOZSonECWu25Px58ZPuKAlTKfklW
 QNCWYcLtGeGMuBrls74cNr2pjSvlUGcQcJUrPw5e42NvdqKVPPNP1XX/1q2rAiLIZOA024OL9Me
 9uGNAa78Chni6KHXDteV1DaGns+PJtlxVs3CW8vdVaYNmaBloGuapP22WQyo2RIbJbeR4XH74Qw
 VadcilaXoT3I8r7n/PZe1G6tdBtkUAnjGOCH3QwjCtQCJLgrdWK1XyroC41PVELoi8kw3HQ8tsm
 8DlcFhZcHewMQjMzz34dZnMeeQ7hwQXwRhQpzN6glHoJXIhVpOU2oKOMfF/y1yqe68pYpLPPA1q
 zWzHcrjZdbv6tBYiFux3EXaJDm+bzKr7XvHiuvMhCMZVMZ8ErnvsvH/gwGG2DpHie/VDQZJXcUI
 sIl6V/XKPLhj+rMlv7gOyo63VWHGkJDsru08qP5bc/oTcXHgnnd6fK+uSd6/S6kZkmMH8jEaNim
 2Q==
Received: from fli4l.lan.fli4l (p54a1bec0.dip0.t-ipconnect.de [84.161.190.192])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id CB9D8A4C5C73;
 Thu,  3 Dec 2026 22:02:35 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:48392)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xZDwp-000000000op-14eI;
 Thu, 03 Dec 2026 21:02:35 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Thomas Perale <thomas.perale@mind.be>
Date: Thu,  3 Dec 2026 22:02:35 +0100
Message-ID: <20261203210235.93636-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] package/tor: security bump version to
 0.4.9.18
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

https://gitlab.torproject.org/tpo/core/tor/-/blob/tor-0.4.9.18/ReleaseNotes?ref_type=tags

Fixes TROVE-2026-074 & TROVE-2026-076.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/da2f249a8d3ba15a0cdbf4aada17a3241e8fe432

 package/tor/tor.hash | 4 ++--
 package/tor/tor.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/tor/tor.hash b/package/tor/tor.hash
index ece9622824..aa3e68e0de 100644
--- a/package/tor/tor.hash
+++ b/package/tor/tor.hash
@@ -1,4 +1,4 @@
-# From https://dist.torproject.org/tor-0.4.9.17.tar.gz.sha256sum
-sha256  ff372c41ee7013557fe5b7acd96c909950b27a7959c59fcb87c02591682fabe2  tor-0.4.9.17.tar.gz
+# From https://dist.torproject.org/tor-0.4.9.18.tar.gz.sha256sum
+sha256  d40321e3b9fadd8783e2c9d1606586592f2c65184b1c6e81d1fbe3fd586cdc59  tor-0.4.9.18.tar.gz
 # Locally computed
 sha256  5dc29ea302cc75db6db4a7c88d7b5d4638b4e0f5f1d2e6d21ce71f707470b766  LICENSE
diff --git a/package/tor/tor.mk b/package/tor/tor.mk
index fa505b5284..9d69ef5da4 100644
--- a/package/tor/tor.mk
+++ b/package/tor/tor.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-TOR_VERSION = 0.4.9.17
+TOR_VERSION = 0.4.9.18
 TOR_SITE = https://dist.torproject.org
 TOR_LICENSE = BSD-3-Clause
 TOR_LICENSE_FILES = LICENSE
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
