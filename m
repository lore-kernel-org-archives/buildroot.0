Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F880606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 20:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hcMDb4QI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E54FF60631;
	Sat, 12 Dec 2026 20:30:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LLzy-HAxeX1k; Sat, 12 Dec 2026 20:30:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ED696606A3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797107433;
	b=CsxJGzcqhXiU1O2XKXECI8VY77MMN7nFejkaZvMCJDftu5Bjcq8jNqwW4KZ0MsWnrT4U
	 4I1iM1m3Cku49g/AaMG0ez5+9VsKHVV4/q+8VBYG5gPmfoX/x1iwJJReo3/ocEXGJobRD
	 idnUDYwsOx4CUrC1aWqZabMq/x57FYirx+vERUeRKzXv1LyDp4a4DcFcaJ3ntC9qz1kgM
	 2E2G7oadc0vOylW55eK3cfidSDhmKkclmR8ouMvilQCDWW6DfKzoY5/EwcjW8L4HAzCo6
	 rzB2cm+aWeynmhsvz5x3fLze8ILbFk90V1CaILIj1NGcs4PJism3pX+b1+WMksvK14Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797107433;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=BT+T8dutKNOIUdRD9Umtq/nltbEIDFvhTriYoAhixmI=;
	b=ihQDkOJSrVKDEn/3LWRj3GkSeONMn9OMvzXrNvYy1in2INA2ONL2ie7BwHXdKEIbVbo2
	 QAhuj/+2uyo9GEryprq0FENDPCYUZRVMP9V+qhdyI7Pvt0Gfj2udsDml+M7xSV95yateQ
	 wFuHMHpwbIGmU0JUiLNjWxpbZdGnD5Qk+rd8/e8DYBIlGQsUZpbFpQ8/ZayTKNA5fPg3V
	 tn5LJWfiQ7m9q/xShhCsWLqmg60Fc1gVdwgRUUAJ5V3zWsttz4OR6kemWrwGf9fNtHr63
	 I0XjXYFlwm0yiv8PYyVNzloXAWjkRJrT3rEF5dN1cgJbwC+t7MUGJwf3t8UHraiYKlw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797107433;
	bh=BT+T8dutKNOIUdRD9Umtq/nltbEIDFvhTriYoAhixmI=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=hcMDb4QI3ArAPtfZoB7y70Az4X9GJEpmjDZVM8U70QPZb/jGHpXj4A1Pkar+5W9Ks
	 MovWESwEPrBtedxW9LV2sfW8SdpZmGKIjrRac4W+TdHVwCA/ZlBEttPPZpQdlR3a9M
	 8p/iXWPAiwHD7HUYm/F9P/L2SYL0S23GHKDzgppt1jLOEMwOKfguJ8nXvOZWiW7Rbx
	 Vh1sOSVnKX1QhyYPV3M9yeCLHvJPey5i4HupK7lnaU2iZGYm1k7HCKhqkJ1qhqiMGe
	 qxQUvQiHum6TQCYkCu0JTMl3m6FrzjeeEgj2XkdcV1ct3wDsq2f3T1Qk1Nyfd3ouBP
	 IiG4VcITAT0VQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ED696606A3;
	Sat, 12 Dec 2026 20:30:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 256C025E
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 20:30:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0A69381275
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 20:30:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xVq3MRHPEs-J for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 20:30:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D93EB8112F
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D93EB8112F
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 20:30:30 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c5588e01920so276426166b.0
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 12:30:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797107429; x=1797712229;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ucL13j+Lt6VPHKPjIyjMQOB31zlDZFX5a8PhOCOQAHA=;
 b=H9Kf+OOmqUvlBKfOucEtd0Ia/hnGLr9SzZZB3PW45a6LKumrJyLBcfVFpmu5kD3Vad
 YA+VeJ3qK/mfusA+ntem1nLfelW2jFbryU5a7AMHNrBQukKaqmlJWf9ytFQKPvGsaff+
 GAzDw5AVmvW8KQ6X3W1I1x9i+teA+ANFHKK6mQdmkH6P28cH4HLkD1Y88yuf7MX+gUjK
 r/hL5FfO3PK5A7MFkljseeHv4SF+ZrZo0f+XIWW16YX1w7qbQzD+DKCr+cHIbQ/lY1KU
 R6T/p5NLgDg2vhiaGLffZP5ff/DTzesL+GOpzvy2rz0EIQgh0Q8nFg9kpHA4XFINO7dA
 Sppg==
X-Gm-Message-State: AB4q+uHDhYDjCYLbQpyyMBUa61sugFx86TPq/6jnBE8mFEySlApAYvb7
 F+sryjBTUyzaEEoLyPw5awUt5/wALtXelqR7jYQdxo4AbkPqKntXa3ABVk4IhA==
X-Gm-Gg: AZFdTZdaG7ETWS5vvETh3gJmrTCv4d/6rE0E8aPXLqvbsYVAh56Zb5kdSPFRWtOwlXQ
 rSwkJztImcrE+DSIn0qDKi8UnEb8cI/i5Wtb/1RtGSVTqLwuw+kWI7l7QsN6SeTukX6JZZHL0gZ
 ICxcutsDijLKnXtNpZLSmRQazWGk86Pxe/9iERq0d/I0PzqrC2t3B18dPdxhUg8m4PSowdlvHOL
 lSNtadMUg6Qi03w3aEm021LpN8HWypd39JKdqP+ceb4V1/oFk15JvT+3p8iz7QlotNpoZlNBF3g
 NTLQJ9nrmhR0uFHvrE4vCa0K4GRMARgse1HVfsP9v/pnR/Z/eOKvfdwTIAlNCR363qjBa6eHuKC
 NL/JTy1Bi94TbXdUuEjGIR+9MyBmOjGRyp7sjAi3cHAIg97GjHnjmSY+xGruIuu+Jh/SYblgMUG
 6O5cpOjtYUQ17cXZRjz4XRySJBjHT+TlgJ+5Z5s+AHYu0dHrgAmtLrsFtOs6Mx6JV3gc+NU5Ugq
 KpQHwGSoRZtqz5vr8GoXi+WgNVW6x2VRUmVvHUpHOI9pue9oWXJdJd5rxmR8mWdnso3sv+JDOKU
 m/sVr77JmoJ5fcRWx0E5n2xtPPouxr+kiP9NqvWGXnUxec16xBACht4/ctqsDIUZ00nLuDONldi
 X4V01Pxvf
X-Received: by 2002:a17:907:3f04:b0:c55:a2bc:f847 with SMTP id
 a640c23a62f3a-c55e977b703mr235127766b.0.1797107428470; 
 Sat, 12 Dec 2026 12:30:28 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55fe5a2a63sm6688366b.13.2026.12.12.12.30.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 12:30:27 -0800 (PST)
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 21:30:26 +0100
Message-Id: <20261212203027.2398330-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] package/libubox: bump version to git
 859f7dc923
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This bump brings many fixes, among others:
- integer overflows in the blob/blobmsg buffer handling,
  blobmsg_parse(), __calloc_a(), ustream_vprintf(), jshn and the
  usock timeout calculations;
- use-after-free bugs in uloop (interval timers, signal watchers,
  process callbacks) and kvlist;
- input validation of udebug shared-memory and ring metadata;
- no more alloca() on an attacker-controlled length in json_script.

It also adds the ustream free guard API (ustream_free_guard_set() and
ustream_free_guard_check(), commit 17f527f "ustream: allow freeing the
stream from within notify callbacks"), which current ustream-ssl
requires, and installs a libubox.pc pkg-config file.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/libubox/libubox.hash | 2 +-
 package/libubox/libubox.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/libubox/libubox.hash b/package/libubox/libubox.hash
index 127abf432c..0d7c7dca50 100644
--- a/package/libubox/libubox.hash
+++ b/package/libubox/libubox.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  c4432d4f902bd0a2974d3fe76620bbb5e04b9d52e55701829aa12507651bc4d9  libubox-ecddb31dc34d89be5c9dc4595a4c58070eb090e4-git4.tar.gz
+sha256  d038b727941baf2e78f65c3169c24daf2ea82b066b2a995a2fef214f84f65b3b  libubox-859f7dc923ed3bc9c4f33f8acbd4487fcf1d0bf7-git4.tar.gz
diff --git a/package/libubox/libubox.mk b/package/libubox/libubox.mk
index 8710720287..c7860af06c 100644
--- a/package/libubox/libubox.mk
+++ b/package/libubox/libubox.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBUBOX_VERSION = ecddb31dc34d89be5c9dc4595a4c58070eb090e4
+LIBUBOX_VERSION = 859f7dc923ed3bc9c4f33f8acbd4487fcf1d0bf7
 LIBUBOX_SITE = https://git.openwrt.org/project/libubox.git
 LIBUBOX_SITE_METHOD = git
 LIBUBOX_LICENSE = ISC, BSD-3-Clause
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
