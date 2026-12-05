Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C19D606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 14:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Vh6FzGzr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 24B5F60660;
	Sat,  5 Dec 2026 14:03:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ec6_zswKUmTz; Sat,  5 Dec 2026 14:03:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4437160642
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796479416;
	b=VOS6I4Ug3FbKI4GCtnRFJpBwTqJmpndkl8DpnDsMT63WTtPUFh1DOeAkXCPNLX94bXlR
	 jET3KPE6KyjTmU2bnOrQJYqY893HAV1IbAO7AHKP9xWI3efEkiL2c4Sv6o3eFYIPGNHzl
	 pOHjxUVL/AoGftEVX6wr949xcPZFaFVqQuwgusply5qxs7FBC1sdUSWoQyvttdDBMDPIv
	 gFhqxYKN+UgreC0LqxuNM447Jp4LEqqfcLv2qu6dUxYQfxPMwA+F3Ynlvme0ZoNLc5Cse
	 hVfe01blk9ARIAZg/f0RyvXLUVHbour1X5QcMj4alkXTLz7jwml7wOCzik0AMBXghGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796479416;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=BOWxaq1NLOKn+znxiUFyBxiOt9ykuvO7lhRX0pcyRss=;
	b=PD6ZtCjw+Bw3/LVD3cxQNRS5St0oCcpJFkswBlD9s34oEYI/3IWQ2P/GLQVEaTBBeCnz
	 tR1hvwTYLRVyxQTPe1gQOf2Nrs4JOp8mrP0pUdEo5l/J3uXzu2gqIYzRBI98Nk+vuzRQL
	 z+OjHSTsZGG0so4EguDFRyH8SUQ3ZvLsgXgFge685SEm14If7tZAiE8tWIAUgSiWvozO0
	 aj8Gvbb2QFn6ri9Hbe2lqkcSSh1skHpvSR9FkpZU1zAvxnzLuRG0wwEF0ZOhtf7jEN+oR
	 dfNB1trG3mUm1cfo/oIcWNus6qA+iTDM3bkS9XLNv6/415T28ewOn1MFS+8aWvtwjQw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796479416;
	bh=BOWxaq1NLOKn+znxiUFyBxiOt9ykuvO7lhRX0pcyRss=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Vh6FzGzrvyePdGy0zzZ6EorbTIfDcQm9L+RGX6ZMYl7DvQ0kan04Pj9zikEUhgDt/
	 qibdkQ60pq5LKV6bxvkI/Uw5ONEE54fr8yoWVoQd34Z+umW79rNSnTLAC9xieDsOiL
	 xoXUm4BXem9Llj4RSebuwTyJX32v6lNuIGYcxWhLLdvRLrWxpmqEvR7PNMMx8zhVdo
	 qjYVouCPyeuN3n/ohYzPpCjzmH0nyzmkxGxv/ew0xKXw19qKv6rAp6YYCfkfv4QO1a
	 3R00khk7maKA5xK8rTMlyASgFB4aiMJRg3ckPTOQr+62erqk/oF8QpCCLVYkJYHMc8
	 KxxZgl0URMMrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4437160642;
	Sat,  5 Dec 2026 14:03:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7374C36A
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 71736400A8
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QBAG5b8iC-s7 for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 14:03:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 66B0E4006F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=209.85.218.49
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.218.49;
 helo=mail-ej1-f49.google.com; envelope-from=thomas.devoogdt@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=devoogdt.com
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com
 [209.85.218.49])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 66B0E4006F
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:31 +0000 (UTC)
Received: by mail-ej1-f49.google.com with SMTP id
 a640c23a62f3a-c5273da69b9so172625866b.0
 for <buildroot@buildroot.org>; Sat, 05 Dec 2026 06:03:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796479409; x=1797084209;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cJlhExE/AyfeMS48eqkOxeVBL9pAy/fvX9n4FoLgaIE=;
 b=2ueAQJ/J8/iV0+gKwzvRzlkxoQ2RJxe8OZCdvhEes571WzNodhYH5Z1EC9N0XgiyFB
 ofMUE2SJHrkCJ/6vVdNIeHWmi3DIdjkWUSNaQKC1Qr0o5UeYHmNkSmyvREeIoGBtyH8Y
 zp3/Q+nBwxr2/fZSHnPNWwk/AyNg1XtEZOZpQhfr4XAZK0xd7/f6ubTqb3oTPDgdd4WX
 2o77qtQRqunYGLt7FYsZa81jB0zvwweICaNpfd2JlnEA7ZZCxLZOqGf5Va8DSCTeinEe
 5r/Du3YYdxhs0indHYRMNKtYWskPQnIQtW7+4Jc53kdWVCoZ26tij/hmV1ZOU7YNhE/a
 Kw1w==
X-Gm-Message-State: AB4q+uHSbOCrAKyG1+0RzuHHwX2gaH1pKhytMYfArSIwK9MEjjE/QeV6
 FnVAsuJAjPnEyTwzONd8wAJsJ6uB3kOLk7BwyQ9RCS2UIi2+mNV5IzRFwy+I1AwOc6wz6g==
X-Gm-Gg: AZFdTZfHlHQV8HYBRa4dV21uEdfWmFSCCFNb1no2BK3zT2PZ3xZa1FlLaf4MO1LRVk+
 KPV7ryxLViUeSkI83fLKoybwBnJ1RaxEpUY4TVLh/JfclI8qm6FGdTV3KASXRXnJjGwMCFshdgN
 gQKNJKA64JGro3fuG8KuXW4+Fjm4PZYOwGtlYSVvrNU7j6S1hK52O4/zulbaB4NOzYEQDLGawjd
 JoYMOHABxkGI5lNzXZno/vwgZ0xANUsbLRGcTsDOdCMNKEqjyCtr2ZBu3uY0N0Q6PeRnMOx6y0A
 7vzP53HhuRs3vRggXSUX01/MAfEegNm5GQe1OdXM5B1UgdH8ug83N+Sjj2Wdqa/P7DGd43pBomv
 H0RGAZvDl2I1PRc6LgKkwIsCGWcjN620pq03tX/bXSI26JQCAMmkTfbyC5OH7XaSF3Y+YGLX4Y/
 N8NuUNeYknv1rIj+9xPQPwJxIGDjIQDxqD4WfX10snRVtvfKuGfgwcfaov/rLRQGKzYmmVCKRbx
 gaGBFtiZfftRVlU0WrX+RcC4O/tk/b+yVDKiqaopJaXpRUQDOuMhmx28sPFDB0XVOq4sawkbh3w
 3OMKDx8WHx10B0uEOoSzxbJUZidb/7+wwprCrLenXdVS8PMB449wNE71OJkSpmxGWYnVI0im2VJ
 sq6mY/F2UMJ2qDoxEsFfkNweFnG1vlsR/DV6Alk6yihbW8EeC4gOpDmk0s91gJ1y5ig==
X-Received: by 2002:a17:907:d30d:b0:c4d:2867:281c with SMTP id
 a640c23a62f3a-c5261a394cemr333425366b.1.1796479409083; 
 Sat, 05 Dec 2026 06:03:29 -0800 (PST)
Received: from KORLIN44614.barco.com
 ([2a02:a03f:eb5f:fa00:c0cb:2a56:d41a:ab8a])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0f6sm9246756f8f.31.2026.12.05.06.03.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 06:03:28 -0800 (PST)
From: Thomas Devoogdt <thomas@devoogdt.com>
To: buildroot@buildroot.org
Cc: aperez@igalia.com, fontaine.fabrice@gmail.com, gregd72002@gmail.com,
 joseph.kogut@gmail.com, ju.o@free.fr, judge.packham@gmail.com,
 thomas.petazzoni@bootlin.com, thomas@devoogdt.com
Date: Sat,  5 Dec 2026 15:03:07 +0100
Message-ID: <20261205140310.2400263-9-thomas@devoogdt.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205140310.2400263-1-thomas@devoogdt.com>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 09/11] package/wayland: bump to version 1.26.0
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Release:
https://gitlab.freedesktop.org/wayland/wayland/-/releases/1.26.0

Signed-off-by: Thomas Devoogdt <thomas@devoogdt.com>
---
v2: regenerated for 2027.02 release cycle.

 package/wayland/wayland.hash | 5 ++---
 package/wayland/wayland.mk   | 2 +-
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/package/wayland/wayland.hash b/package/wayland/wayland.hash
index 8da9dbe745f..98754b2db4d 100644
--- a/package/wayland/wayland.hash
+++ b/package/wayland/wayland.hash
@@ -1,6 +1,5 @@
-# From https://lore.freedesktop.org/wayland-devel/plU5smxin5VXbiedTGtL7CNHe0t2mHtgQlQ3-xwREmSSNYaClAcZpEBV8L7JvMT8JHwdD_a_uSFkDUaP45CAWyL545iZh5gInAdToX6hgt4=@emersion.fr/T/#u
-sha256  82892487a01ad67b334eca83b54317a7c86a03a89cfadacfef5211f11a5d0536  wayland-1.24.0.tar.xz
-sha512  60216602cffd1473ae15381f9e9a6f3829e742cac83843ca65360ba78bcff8d9442f15eb6a6d5d29c8f74dd920762ca1605f51658d22a1d3c18e338505b9f974  wayland-1.24.0.tar.xz
+# From https://gitlab.freedesktop.org/wayland/wayland/-/releases/1.26.0/downloads/wayland-1.26.0.tar.xz.sha256sum
+sha256  64176eaa46e4969903e286f8e5ef8331affc17fdf03ac9b58381d2b23162b7a3  wayland-1.26.0.tar.xz
 
 # Locally calculated
 sha256  6eefcb023622a463168a5c20add95fd24a38c7482622a9254a23b99b7c153061  COPYING
diff --git a/package/wayland/wayland.mk b/package/wayland/wayland.mk
index 6add648d5d0..632af9de942 100644
--- a/package/wayland/wayland.mk
+++ b/package/wayland/wayland.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-WAYLAND_VERSION = 1.24.0
+WAYLAND_VERSION = 1.26.0
 WAYLAND_SITE = https://gitlab.freedesktop.org/wayland/wayland/-/releases/$(WAYLAND_VERSION)/downloads
 WAYLAND_SOURCE = wayland-$(WAYLAND_VERSION).tar.xz
 WAYLAND_LICENSE = MIT
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
