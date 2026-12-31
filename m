Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3DB606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 22:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NIGyGyRV;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=naver.com header.i=@naver.com header.a=rsa-sha256 header.s=s20171208 header.b=lUjvf/S4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4A175405C6;
	Thu, 31 Dec 2026 22:59:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gk4w9RNG_mZt; Thu, 31 Dec 2026 22:59:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 013FA4055D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798757968;
	b=UjlqSg6BfHvnb+dAiDmSS/k8jT7ZdN/OXOn1Qli4DNYCW8o/mLiOz6Wy2xdU1DSttLgs
	 BP/xnuQso71TE0Fhd07+qOpjgD6H6uS61Fso6kxlb0KIbYYglFa7sOSstsysoCSMfez8x
	 YuABvWJZNL3A3WgW5Z71Mut+eptyrskcqpZAz8OXzZo32QnJ0uANJOoEEi+7L5k0Otmiz
	 9V8gqttq/4URuu1JtpiDYyc+iqfC4/w09ijH0pBUzySDn99Ve7bxWQwkomSvGYv37UXYS
	 66u44gUgwB6r9ugl+0EuDA/yBGdTCqxb6aJzxp5KTcWMh0cD+GXF/CGnEMehDqbE1cQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798757968;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 X-Originating-IP:Received:DKIM-Signature:X-Session-ID:
	 X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:Received:From:
	 To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=uVsrafpxh8mI/PJ18eJfUQZ20fYHO9V5ow90cA+BKyg=;
	b=kpBgXqO/GXY97scoUlGbT+87rEdxm2WSb3AVu2dbKUto12vFZXwiWwmfy0zNtbRLpG8R
	 EWC26k1ocn9truSMpCqhFxJEjdeA1stfP3IeyclvXJHjzaqf7UbsSkvmNc59eWM4tdpaF
	 WrKvIblQEZYuJaRUhBYzhcnteL64ZSnPxedIkdDBCQohDCr2h5m/Sygp1lkv167msaeyI
	 T/gEOWAOC3asYRj2SeFLe+ER7AyJIyu1KDb86ZtvAB5pO2LGH9M5waxmt8M/N9OcQ8oFI
	 fjAjgxUylXgQWqNrZh1cj1b8U/r7WwQwocr+0QvXF6fCazCLb9jh6CIqtHYN+soWBLw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798757968;
	bh=uVsrafpxh8mI/PJ18eJfUQZ20fYHO9V5ow90cA+BKyg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NIGyGyRV6XgRBIekKdPBf4pQw3TMVLmjvwE0yX6CkHlj+L6evQRchZYqvqXYIaVZt
	 s2AFtmRmKDZ8eYezlWqioOonGAdzm0vrYURTgskeFGzt1E7r/ymFJ+kLKvRUXdC2xD
	 vz2GwfAu7ViSGzDbMgxwL2GCEC6QwC2M6v1FYjiak1JkArwNcWYE6PxXZyiCGzXrGb
	 z2spWPv41U4TPBSGyVtGq+cao3AVvHJNeQGvw5Lcdd1iH1+kwN+DirvJjUE5QOGgc/
	 xDDS3EE1C9R1uuZeN8cZPW9OVgomLty640ukKu6JT/Kigm/baWLjFnav5TfIaCMkEx
	 9Ji2AJ7ia3nNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 013FA4055D;
	Thu, 31 Dec 2026 22:59:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C18A2448
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 22:59:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BBCA76066A
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 22:59:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eEoEzlU_VBEo for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 22:59:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E9E2060665
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=114.111.35.37
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=114.111.35.37;
 helo=cvsmtppost25.nm.naver.com; envelope-from=dungeonlords789@naver.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=naver.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=naver.com header.i=@naver.com header.a=rsa-sha256
 header.s=s20171208 header.b=lUjvf/S4
Received: from cvsmtppost25.nm.naver.com (cvsmtppost25.nm.naver.com
 [114.111.35.37])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E9E2060665
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 22:59:23 +0000 (UTC)
Received: from nv1m-hmac-real-24 ([10.174.201.121])
 by cvsmtppost25.nm.naver.com with ESMTP id TEdrYRmIR-WoikHMcxh3NA
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 22:59:22 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=naver.com; s=s20171208; 
 t=1798757962; bh=Pln0ZkK5nrwBrmH0i1uHVqpXhTHEJlRfeTgWfSPZk0E=; 
 h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
 X-Works-Security;
 b=lUjvf/S4DIKRNavTKs8docDmmWNv5IkDu46GqfBwqBCSzF9WNQ0X/UV3+bdJ/k1tf
 pXe5SBZlvEZA+97irLX/MDzO6QvsDlnesLBTInQWKBZ+NZv+PeldcA4CxPVb/bcKUJ
 q1390mDSKzMANnUcAn3daPRWIxBoqebC2PQYP1z5ngZScgvTSU7rRTCT7QVB31JWPp
 uJ4+Q82TWc7/qG2BKHdfEIn+5AFQ0fOwn2jQ7Z4Gyiu/NoRhGCeLN+xje/pbMBqj7/
 pZiuz9BV2nNTudLpaMnYqqfg/ogoppU9Yl+dXldmo1W3XKRI4sdd35o4E8/MeHaZ34
 sqCySjzBzmj/w==
X-Session-ID: 7YBTbnxNRuitQDaZI9rFdQ
X-Works-Send-Opt: 4ZeNWNkvjHwvb4enW4e0bqb/aBmmjAiYKxM/KxulKxgXKBwkx0eFjAJYKg==
X-Works-Smtp-Source: J9K9Fq2lFqJZ+HmZFovX+6E=
Received: from Linux ([125.132.232.68])
 by cvnsmtp009.nm.naver.com with ESMTP id 7YBTbnxNRuitQDaZI9rFdQ
 for <multiple recipients>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 31 Dec 2026 22:59:22 -0000
From: Cherniaev Andrei <dungeonlords789@naver.com>
To: buildroot@buildroot.org
Cc: =?UTF-8?q?Vincent=20Stehl=C3=A9?= <vincent.stehle@laposte.net>
Date: Fri,  1 Jan 2027 07:59:21 +0900
Message-ID: <20261231225921.1375258-1-dungeonlords789@naver.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229162548.579195-1-dungeonlords789@naver.com>
References: <20261229162548.579195-1-dungeonlords789@naver.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] configs/hp_9000: simplify PARTUUID handling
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
v1->v2:
 - fix 0x issue
---
 board/hp/9000/post-image.sh | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/board/hp/9000/post-image.sh b/board/hp/9000/post-image.sh
index e489e0bf9e..66d70730b0 100755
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
+printf -v PARTUUID '%08x' "$SRANDOM" # like AABBCCDD
 
+sed "s/%PARTUUID%/$PARTUUID/g" "$BOARD_DIR/genimage.cfg.in" > "$BINARIES_DIR/genimage.cfg"
+sed "s/%PARTUUID%/$PARTUUID/g" "$BOARD_DIR/palo.sh.in" > "$BINARIES_DIR/palo.sh"
 chmod +x "$BINARIES_DIR/palo.sh"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
