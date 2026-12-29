Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 807F0606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 16:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=a9/jHqLg;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=naver.com header.i=@naver.com header.a=rsa-sha256 header.s=s20171208 header.b=Yj7mUpta
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E1CB86079F;
	Tue, 29 Dec 2026 16:25:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tT4PVYCLSDYO; Tue, 29 Dec 2026 16:25:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F417E606E5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798561555;
	b=Jg3HyxZ3FOvZUemxHMJbgQyVWoG+FB4VCvF77//ElQLhqJIcrEmq6IeEeSZlV7T4HmzV
	 Gr3V5W/otqKikaTxqHUNcTWTC3Aeqe4mBPNhMk2PBq3NRtZnK/jtus2/0voQ2YYqxAeze
	 jO1KSfHCDhardl3dsjKfFCKICpOB5+SAdhpeCR8/ymk1kdGz2t04Hrim+DTzQj0zeXa7L
	 +8SmpPePJfWz47SVmCVOTvfdPq9jq+4mnb+hc/zKtkp1apOtHPvSCB4avmX8tqcFgwbgO
	 fxBcnAE60/6wKlUXA5bYMQIfxFsGsZdz7OEGfBcJ0cbUTyu8PTFHsNDygqtxdZIj2ZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561555;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 X-Originating-IP:Received:DKIM-Signature:X-Session-ID:
	 X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:Received:From:
	 To:Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=v9jSINxH5fRCgvEcKa6Vnr96sXoNEUkDKRQiqLSbnhY=;
	b=ouX3N9qZHbffSBRNdEFtHev71Q0Y8qgNuV5UGaHd3+IdnxAw/ILl3dV75Z2DtWrr1Rja
	 xkWtN97HqwX9flj4M+cNb5yTe42PrpFKf6lYK0133Z3Q6GXOcKOkW53iN66TfTWMky17V
	 1YLWMFwBE91ifZ7IlF0D70y0FejeNu8X0KQVY9bAQPk0ibgPHOZesdP+gygngZV4GHOaz
	 srKdQCYVgAD7/w8ZZD/gInwcekNsqq6dBbuTzOqW4THzXqdSMqUQiMRYts1VH4UYJLZAG
	 CQ96IlUWNIdTKR2+MMZ3gNdHdIdQu1aLlqcsfVo2MShAcfmFRtt0eKOwPRHYbCzj1+w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798561555;
	bh=v9jSINxH5fRCgvEcKa6Vnr96sXoNEUkDKRQiqLSbnhY=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=a9/jHqLgrZf3zlTso5QmIKB23EUCj83n1DEbhf/xCQsQsBnov0Ke85tEp2HG7X5KD
	 UxMIdodVAvHfnlPkZIgx+6/dtPs0WcqA1a3WBemkZPfzH4Qz/ZLhLSuKZPZnGye+8O
	 Mf7BnMR66qDyF0rS0u/K8fgg7P5Q5ltuVFSVBer4NmcxSJWDYdwDBjrvpS2jGcErdo
	 IUQBICuFXk8To6vQYtzqvYe0wb/kGAO80fol7+Vot3h0NB+BQiaMk4VJU007AuiZHa
	 ARel9Yut/f3hehD9Wel4Mho5S/aR5THH+MLLHJxYT8wsvp+tAJhzk3JrGLvkTpvTD8
	 NlMNL0BfmHSYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F417E606E5;
	Tue, 29 Dec 2026 16:25:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C74D643
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:25:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AD4A9403A7
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:25:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AdCR0ca8tS4Q for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 16:25:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5970A40372
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=114.111.35.37
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=114.111.35.37;
 helo=cvsmtppost25.nm.naver.com; envelope-from=dungeonlords789@naver.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=naver.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=naver.com header.i=@naver.com header.a=rsa-sha256
 header.s=s20171208 header.b=Yj7mUpta
Received: from cvsmtppost25.nm.naver.com (cvsmtppost25.nm.naver.com
 [114.111.35.37])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5970A40372
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:25:50 +0000 (UTC)
Received: from nv1s-hmac-real-5 ([10.180.31.91])
 by cvsmtppost25.nm.naver.com with ESMTP id QBzviqKZTgepROJqN917aQ
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:25:49 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=naver.com; s=s20171208; 
 t=1798561549; bh=0lqiPt8GWACqLnQsjZRXZM9hKq83AWjR4Gc1vjisCcE=; 
 h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
 X-Works-Security;
 b=Yj7mUpta6LnQ9XvQD+k4CStrC/C/y6ejZpXmbUlVE+etNuPJDFUEaIUMFb/auo76f
 XBRqgRusGJFaFQkceGMGFB/Npcjo7T79Bni/RL4NRZ182Ruj4c/3cg8BmyCEN3Y/W1
 6RkzTUAp8hRlW9SO0qp1xYNy+AF0UFOMvEDcj3888PdSWDXSMfwEnznDQ7OeFjHrkO
 vPxQErqdePtl8rK0uQ3D+ZvtbSmzItrDP/SQYbAMh3pTYCo1OI5oPYsiVO6x6mf9hh
 r2K/S3Q8DsoTEQHkl24WgodZURNZiUPlt3c1lIs4vdg3eFcaxABW96T98AjtWicVdz
 iSgpAT3m/cWkQ==
X-Session-ID: PkuUXtoaQtWLuP-PqbSC6w
X-Works-Send-Opt: 4qRNWNkvjHwvb4enW4e0bqb/aBmmjAkYKxM/KxulKxgXKBwkx0eFjAJYKg==
X-Works-Smtp-Source: uqnrFx2lFqJZ+Hm/FAEw+6E=
Received: from Linux ([125.132.232.68])
 by mvnsmtp02.nm.naver.com with ESMTP id PkuUXtoaQtWLuP-PqbSC6w
 for <multiple recipients>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 16:25:48 -0000
From: Cherniaev Andrei <dungeonlords789@naver.com>
To: buildroot@buildroot.org
Cc: =?UTF-8?q?Vincent=20Stehl=C3=A9?= <vincent.stehle@laposte.net>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Sven Schnelle <svens@stackframe.org>, Kars de Jong <jongk@linux-m68k.org>
Date: Wed, 30 Dec 2026 01:25:48 +0900
Message-ID: <20261229162548.579195-1-dungeonlords789@naver.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] configs/hp_9000: make more clear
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

make code more clear using Bash 5.1

Signed-off-by: Cherniaev Andrei <dungeonlords789@naver.com>
---
 board/hp/9000/genimage.cfg.in |  2 +-
 board/hp/9000/post-image.sh   | 18 +++++++-----------
 2 files changed, 8 insertions(+), 12 deletions(-)

diff --git a/board/hp/9000/genimage.cfg.in b/board/hp/9000/genimage.cfg.in
index 468f0d5ea7..18f349de7d 100644
--- a/board/hp/9000/genimage.cfg.in
+++ b/board/hp/9000/genimage.cfg.in
@@ -1,7 +1,7 @@
 image disk.img {
 	hdimage {
 		partition-table-type = "mbr"
-		disk-signature = 0x%PARTUUID%
+		disk-signature = %PARTUUID%
 	}
 
 	partition boot {
diff --git a/board/hp/9000/post-image.sh b/board/hp/9000/post-image.sh
index e489e0bf9e..476f0a2c5a 100755
--- a/board/hp/9000/post-image.sh
+++ b/board/hp/9000/post-image.sh
@@ -1,16 +1,12 @@
-#!/bin/sh
-set -eu
+#!/usr/bin/env bash
+set -euo pipefail
 
-BOARD_DIR="$(dirname "$0")"
+readonly BOARD_DIR="$(dirname "$0")"
 
 # Generate a random 32-bit signature for the disk image and
-# substitute it in genimage configuration file and palo script.
-PARTUUID="$("$HOST_DIR"/bin/uuidgen -r |sed 's/-.*//')"
-
-sed "s/%PARTUUID%/$PARTUUID/g" "$BOARD_DIR/genimage.cfg.in" \
-	> "$BINARIES_DIR/genimage.cfg"
-
-sed "s/%PARTUUID%/$PARTUUID/g" "$BOARD_DIR/palo.sh.in" \
-	> "$BINARIES_DIR/palo.sh"
+# substitute it in genimage configuration file and palo script
+printf -v PARTUUID '0x%08x' "$SRANDOM" # like 0xAABBCCDD
 
+sed "s/%PARTUUID%/$PARTUUID/g" "$BOARD_DIR/genimage.cfg.in" > "$BINARIES_DIR/genimage.cfg"
+sed "s/%PARTUUID%/$PARTUUID/g" "$BOARD_DIR/palo.sh.in" > "$BINARIES_DIR/palo.sh"
 chmod +x "$BINARIES_DIR/palo.sh"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
