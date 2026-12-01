Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98248606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 17:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=J7DkNIO7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLEhPEio
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7330A60A7F;
	Tue,  1 Dec 2026 17:34:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KY7r99zD3Bxh; Tue,  1 Dec 2026 17:34:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8188360A5B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796146467;
	b=l9eZfc/JFP+zR6uzWijkcS2hUiGrX4DRb8CpLuQa1QN2HgG/vKCluNyD+nkSdMSDD27O
	 9BQbG8eyDFOYwf+dDvdC7XBfO0xeK4FIhR4+xlj9akowm5Xm5RiEjg0Oku8T3mChjDFVe
	 GwQQv0/PYRDnVuyj6BbKZ4fLoI5ownTXLmvkJVk2thi1LNHyLOPFYqwAU99MUWh279NaW
	 bWb1xXoTUEjx0EKp/tqOZxmhgIDSRO48qCkt9JAQoKkb0dMXOuQJvaBWkYWp9IncinU2U
	 lNTXWt1gJtkpr7oN02QbAhMVmfjWCnF7Y+pY6obizuSNr/iC4Nk4cSLYqPymZ/y7oxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796146467;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=tiL4Oq68mECqrvdCn7/FcA2sJqQ9nkIzcEXMgAnODe0=;
	b=q2SD1wx0ZWeQg4EWrovGCz7DiQjhGfwoPYvVt3Z/GBbFjaWuM6NfuBUvbAbv/RC24CL6
	 rLW9Rt7JIrqYXRMCaHBe7pW62K4nb4pEC5yz4PmpEWyFnpPCPq5j4j++RbXcmiSj+8B3U
	 7QiUoTDXWbz+H/O1SsSgnwB2sl3XcOC/WXuQRO7zNjOIeiseNXpDOAVN52mSF0MsbGE0L
	 oGpe3Ft1ORSW39n6eAsQhexCqyJ1D/T+Ym+pubzk8hV2pDjfcaKqfkHRa/44AgvlQF3XC
	 SW+jEX/g1pTj9D0wG7e/jX4x0g353AcetDRjZIkyGesBJaIExqPFPa4Xh8pDjAQVZNQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796146467;
	bh=tiL4Oq68mECqrvdCn7/FcA2sJqQ9nkIzcEXMgAnODe0=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=J7DkNIO7tJ7AcY/K1XNMEZ56xWHTw/2XKC8RzrJFL8D8BL9sY7Txo5cYuqpaFC77O
	 e8bPFSKEQlPUnZe+zBWcKtXVg3NJ5egAN+F7N/gKRiit1Swafxe9CwpBq5T0tipML2
	 oKmCYCxTvQBXzFSIAbD2S69A9YB6mTTzTJ5naViw2+fiZJLGCgFKtxDcVAgydC4vLQ
	 U3mIkLLckIAnl/S6fXOzUPp0W4fhh7R1Ix8rkkc5thWvvLaHk9W1IFNR9z8z4H8/G5
	 668FcNF/AFoxDFLaISJujC3kXGwWieUJMJ5S+Z1bcezgcXfW0L4hg7UEr3wf7a3uHt
	 lFuXoKc3HSoVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8188360A5B;
	Tue,  1 Dec 2026 17:34:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id AEBD8529
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 17:34:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9567F4038B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 17:34:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GdJgYN6Lzxe5 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 17:34:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 47ADF40384
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=maxime.leroys@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=leroys.fr
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=gLEhPEio
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 47ADF40384
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 17:34:23 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so112867745e9.1
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 09:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796146462; x=1796751262; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=P+FzSm3nH5t8t4F0DbTEpdRA6EK/bL8Pja2z40KcFkE=;
 b=gLEhPEio3r4wOpQa++S2/uBwuXwngYU6T9GC5umii1H8Slj+xLNbuXQLndzxkxyTkW
 uPi6qZe5mkyECv+kkULgxX9gtvAGK3U4dLcqDgbMBUPQY+clvrw38N9UFI4t7T8WUW66
 CWW/zITMkJP/GHXCp6qiZHjqnDykvkKhuBNBaijMAnDGvGodjpRx5ssPGtoVBHU50+69
 QrsSgDqHoNLZjEfUxyI0Xdzs9wBjv4jp/dpb5VmdYJTF3RFmi6D5NK9SE+3/aL1coM5/
 9Iw405QV3zVsPNoHk1XbAlifgMwgLLcYez69MpE0CUSanubWe67E2PNeq9+oFvriiwJH
 WMWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796146462; x=1796751262;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=P+FzSm3nH5t8t4F0DbTEpdRA6EK/bL8Pja2z40KcFkE=;
 b=Ko5zOOafwVDJGRxBzToib4zN/gW1wdlXCZ28WOo5LV+ZbXQkgZb7OTxFeoqHxPG8ko
 5LaxZIlDMqDDEoF/b8qxMYt7rh+x/sOK9e1Ux9m5A+tFUfswWwqwp6G56mTKuvhquyeq
 AhDXXfsoM40baYO5InFqR2ABhnigFcBFXHKace8c9VaKKWTkh3fJbOiw5wP530ONS+pf
 qwy3YJTOaG1yIj3YhNurDW/rg3Q3Z4NR1hDNLBvd1Hdd9CLRQKfei8LJA7scBXFM77SD
 ozG1ANHhu4f7lUWPaTnG5JytQIZNbvdeDrEO+fUHsvejDpUhqDnhnd0uP+valIYfFw1q
 1ejw==
X-Gm-Message-State: APuU4Z8EeJBbXuXknaUBzehNdWPBEEGf26LpXbcgexWw8JnLkzYQzJwq
 nm7iDoN5q2bJEmmkj6knhVV6llzAZ5QKIm0i/+Xx92dAw+Y4PUa6wPtnQ8Vl5g==
X-Gm-Gg: AZFdTZc5T0DwRAPtOpB8M5rj2yi+769PJrqZGqgcj5/gYbc3pghB0sz0nnCdE8eBKF6
 tSLaUe4ZFMin5sX8AmY2kL9cAeCIdGu9nDKUJt5o7jvT/PH9W6G63SyChQZ24xB623DaYOKyz1D
 EzV/vJ55lbsL+YKvp21EKGmXia7I6J2TmHCbRFB1qaHeTfalI0lxRJQDCYKeiKcmFUdAWcYpOZg
 X/h1wsMBMegcsr8wsLUEZ+2ssJ9JNZnwP3PlBJEEJMcriPe3t8WlP6U3gJQw0vzYQ+zkLYXftZm
 LfALU0BPka1+iwOaMQKD8iAJH4KnP3OjyiZV31Lj9sbAor6/FZZt5yVX2VYzL2y6grqg8T6m4CB
 JxUlmxaHaWebxjUB5NLx4JRJxvQlEsTzOs8E0LjDp39vO6EWH2lYarmhZNlHJR2WjERUvQ/R8XH
 CoDwmI09oRDlb+Z3oUQK4/vfbpq51LyLEmAQ3c32DW/A4R7nZ1uhNb3UhBBJ9D0n80zgVCa8/FA
 U0NFp4z9+Gd9d1zdmunNZWs5M+xlXG94gMNpPn9Rw+nW1GXH59Kvj1cYn1gZXBMzVmqMQrW71iO
 Lxx4Z9cejiH/1DvWhMAk7kq6K8BoWPAS4egBRzoGYFQN/kSYysk8r9nZmgBL
X-Received: by 2002:a05:600c:4e87:b0:4a7:6bc7:f778 with SMTP id
 5b1f17b1804b1-4bb88938d38mr773887805e9.30.1796146461729; 
 Tue, 01 Dec 2026 09:34:21 -0800 (PST)
Received: from freepad.home ([2a01:e0a:1248:bd70:2b70:3754:2db9:d851])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ad6403fdbbsm60783488f8f.15.2026.12.01.09.34.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 09:34:21 -0800 (PST)
From: Maxime Leroy <maxime@leroys.fr>
To: buildroot@buildroot.org
Cc: Vadim Kochan <vadim4j@gmail.com>,
	Maxime Leroy <maxime@leroys.fr>
Date: Tue,  1 Dec 2026 18:34:18 +0100
Message-ID: <20261201173418.2861664-1-maxime@leroys.fr>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/frr: bump version to 10.7.1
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

For change log, see:
https://github.com/FRRouting/frr/releases/tag/frr-10.7.1

Signed-off-by: Maxime Leroy <maxime@leroys.fr>
---
Tested with test-pkg -a and BR2_PACKAGE_FRR=y:
https://gitlab.com/maxime-leroy/buildroot/-/pipelines/3138175918

25 of 27 toolchains build fine. bootlin-xtensa-uclibc and
bootlin-arcle-hs38-uclibc fail when extracting the xrefs
(_clippy.ELFAccessError), but they already failed the same way with
10.7.0:
https://gitlab.com/maxime-leroy/buildroot/-/pipelines/2699663139

 package/frr/frr.hash | 2 +-
 package/frr/frr.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/frr/frr.hash b/package/frr/frr.hash
index 151207d500..ae29bfbc9d 100644
--- a/package/frr/frr.hash
+++ b/package/frr/frr.hash
@@ -1,5 +1,5 @@
 # Locally calculated
-sha256  5c56b27756854b8d0a62b3e152d3f9ea08091851b2d686e140fdfb95cd88f612  frr-10.7.0.tar.gz
+sha256  6aaf9d89deb94eeda6acceaa6fe48d8cd365d0908231e58f628538ff49696fc4  frr-10.7.1.tar.gz
 sha256  7bf053957d6c38e39a06a112c60ff35b228d3bd03edbe8c9a03508b051128d16  COPYING
 sha256  f9e0c21faf738da586281c0beaad3cd56204c19085a10fe05e4d3d7f8b5863d2  doc/licenses/BSD-2-Clause
 sha256  aca297b8fd3a43e3bb200f1e2e043c0db6c897325f5ff7f23f7530302a6bf713  doc/licenses/BSD-3-Clause
diff --git a/package/frr/frr.mk b/package/frr/frr.mk
index 0d922195af..bd2f10b979 100644
--- a/package/frr/frr.mk
+++ b/package/frr/frr.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-FRR_VERSION = 10.7.0
+FRR_VERSION = 10.7.1
 FRR_SITE = $(call github,FRRouting,frr,frr-$(FRR_VERSION))
 FRR_LICENSE = GPL-2.0+
 FRR_LICENSE_FILES = \
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
