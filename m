Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC22606A325
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XVCaI+Zp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=CZGnBou5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9B457606D7;
	Mon, 30 Nov 2026 09:59:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XNZSo19Y-xqi; Mon, 30 Nov 2026 09:59:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C5156606EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032749;
	b=rU5Tewdb3c5ff3pTCz3dg6Si0k1EtlLqAH+078iiM++QgS3lqt8vPCJLHpbd45Yn5Pd8
	 gsPTRS9uEwPSxP4HByqMpw5uSZaSBUsiijUSTzrXYXCRHdWxaU3LtPqdPJAEcgY4LvrE9
	 M6EGrbwfBOxAjZe91wMRbkNMFyqvER84EW003c4PLFt2tf5fy0QExcbLeQaHlFYEFLokR
	 zKBjZzEy7rQFH5v7dlAWGDfqkWoUscmwrHOywNNHdzVHGGdf5n4yDGRTQeatDNKZJQ7Vi
	 rCZXd2yVXaFkBOBs+YajBi/WnJtiJYNiLbNgmSCC6wIYjho8l045pEDSyu9cb5rPbsA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032749;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=hKkOJLZaBkF0wWxP8EEde+2kqT0YPwvQuLFgammz5ug=;
	b=dKYFjjYmzdagZaW/RnfsgvwzLD/MvBsThtDuMd1/lSC4tPjWG2WodmQ5OHNnN9H4GtXV
	 xGEo2kRlR10mLWNjAwLLdj5aH+KIko1Je+3r6RZE//sjHlu/lls5TXfdFvx1CakuKMK8Z
	 uT9p+4iUVjTK4rU4ykj6odBlNbPcTimnv/hloMxv4pBcNjboytdbSW0rkFsRJikNBNN7r
	 II1osehDk2sRwaAkhidPUYsqUKWIkjtewD9WclS2FYDCwlwRzFmChrXUxUdbc75b1jygF
	 FPmwyh+GMFbHGQcx52R6O46SJB3ksUDoE65lAYHyq6sfym+OIAjQrC9VfCi2p+n/OxQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032749;
	bh=hKkOJLZaBkF0wWxP8EEde+2kqT0YPwvQuLFgammz5ug=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XVCaI+ZpzFUpV68+SXYqimOZhqyKfjlUcwFwoPsPqEyr/3gjAYJWRBcW+/cJ3jSJ2
	 0nazwY1AMIGE67C+F3KkGlat3NKBjsYAQUujgSlaeQPyeFc/o5vicHjWAGYlPd4TWQ
	 K/t/KWR6brO1eDzw6cOjFMgRefXsQ42ifYv6UNxZkLnxx6rUvQ82L3ZzEyg0z837s0
	 2ki+tUUPbfGuYGQ6xnATXqG9fwJVhBtteQnipINHpmXQtXk/QArzE6c3p0jB1ulGg7
	 C23rjQ6XOVIj0e/IJYlmwA8zsYEySvgWP87v1EF++6FWmFky0aCXMVmVlDTjJ2awl6
	 ChV0JInS4XOZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C5156606EC;
	Mon, 30 Nov 2026 09:59:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6578849D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 57B8940122
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id en4nLft5Tzx8 for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7DDED40064
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=CZGnBou5
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7DDED40064
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:01 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyA0x1emC7fl5XyA1xu4xK; Mon, 30 Nov 2026 10:59:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032741; bh=1zkYnoKNG5+WCK5f5eiw+eSA6YQufhGEXe4aemNTcZQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=CZGnBou5/h83CicVTudFAM/Hwvraz+zIIoP8hQMLqnQXzCu3+2ATXF5rSbkF5VAVS
 4HBvlC54TP4Og1S2+GKPnM2CrKVi4nE9m7vocunt7wAie2iKXwWabBjSqsRMhe9m/S
 mk8oSamWcrcT6BEH22X6xnD5tSDjj6up6mCICKCiiSZZS38GWIcwpEZSR/7zRRMr0H
 xBCKAj6t4fB8OT9ku5HMW0ngoyzzYoIZ0FisynVVGHBniR3nX77tTOUFuqq/ZCEs1Q
 v/3bBGGLSQpb7i943NtN+JXB5NKBzVKXoACKvSg1G8/Yi/4MoBT4WtlPBZtGw7V/BG
 NtaAX9+M01yDA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:38 +0100
Message-ID: <20261130095900.2656857-5-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFhWiZqgsZM5gJVS5/u5HhHKD9iDdyLoq0YTDnXVLwpxsl1v57Ozc8vKuvPnVSHermdcIJfulPj78debUq2WRFuuVwixfM7gram0orCgBhjj4ViqJBNP
 XvdM7ecqLyLs6aE3I3sQL+NxPHb9gGqniC6Rby8GyHahJ7cHz8mpWObF5ZQJZG45fNYD74hQIcmhauI23MTcuxybWeetANx/kQsNAqJgZlb6cTz0ShVIaLYH
 LUf/ZNcVP8ZDOrskecAg+T5fKJYyUjpPbXxCA12NfBahNmTJDxh+p/7ABnkSNO2V
Subject: [Buildroot] [PATCH 24/46] board/minnowboard: fix genimage.cfg
 coding style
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the check-package warnings:

 - add the missing empty lines after nodes

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore            | 1 -
 board/minnowboard/genimage.cfg | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 422838c6df..718df45d4d 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -25,7 +25,6 @@ board/hardkernel/odroidc2/rootfs_overlay/etc/init.d/S09modload Shellcheck lib_sy
 board/kontron/bl-imx8mm/post-build.sh Shellcheck
 board/kontron/smarc-sal28/post-build.sh Shellcheck
 board/lego/ev3/post-image.sh Shellcheck
-board/minnowboard/genimage.cfg lib_genimage.EmptyLineAfterNode
 board/minnowboard/post-build.sh Shellcheck
 board/nexbox/a95x/post-build.sh Shellcheck
 board/nexbox/a95x/post-image.sh Shellcheck
diff --git a/board/minnowboard/genimage.cfg b/board/minnowboard/genimage.cfg
index b169d1d067..ef737a07e6 100644
--- a/board/minnowboard/genimage.cfg
+++ b/board/minnowboard/genimage.cfg
@@ -4,6 +4,7 @@ image efi-part.vfat {
 		file EFI {
 			image = "efi-part/EFI"
 		}
+
 		file bzImage {
 			image = "bzImage"
 		}
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
