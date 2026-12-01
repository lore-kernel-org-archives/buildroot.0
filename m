Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111FC606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=glbTlXu8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esZnchph
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DD2A860822;
	Tue,  1 Dec 2026 02:01:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4oJlNC28NhVZ; Tue,  1 Dec 2026 02:01:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7FF7560831
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090492;
	b=eMekSOqXzNSOH7UnlEJVYnQdxEKLXfZRO6LgDqNZdTXjRNXSj9QOCgBboU4ivlIUJOsk
	 k1+KWtMAD0vyVgkEp46lDxSb6eGeiPJel1cVaS4sTB1ew9Vve8J0+2+Z6Pu/rHVFpuraf
	 nYkdcVxgwab3x3xt8XLhvD0YOLbE3ItmcV2lRLprJHV4RtcsXHBkgJ+UgsHMiyw/tXvY6
	 7ZLSnglTSYyRRXVmRCie4oDd2mkjn8G9xEoLU3G0yShAIvkIrHtZLTeJWAW3TazBnEusI
	 kWcNZ+4nRQSeWleSQlz4oqItDZ5DkOIxDB2pey4Iz3vUOjP00HB6D3bXq+xXtQeNHQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090492;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=o4mTDly8TimYQK9jmXjs//L1/wyhkUOij2oouSJH0mo=;
	b=Dcf2rPgcHbi0jzQLNtor9CacjHRFg6rpKRBB1n6lBm3CRf2NIWchpN8SzfO6DfG9f0Ed
	 KAaB+dAbhC6siQdZkKZD4Ib8DjFg6Kl/xmrO0s3lZCW9HoxjEwJbSLaknqFsNB92XqFg7
	 2chg0SkBKPmgxLPRBK2/gMLH+vEpl/vjla3Uho8Bmnj0y5ll4YmXgJ3bVyhv1PFYe1Krf
	 lHoeGkWyxHdkDrUQjB6QgZRZAKoKCgltLp83uPBdwdiac21E7/ddhj6LAWazcgyYu0QfQ
	 MZWGe34UGgSSJvR4RHvpLOHS4Hf+T/TSJHAtsqog/+NZ0AmJDW31JdvGV7clT1H0DoA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090492;
	bh=o4mTDly8TimYQK9jmXjs//L1/wyhkUOij2oouSJH0mo=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=glbTlXu8l8O0xz+cbKbueEcGqOMU9p03D3DC7qngkPLYGWAGzvcKqcF1WB356O/FC
	 jb4PchORyoENJ9fo8pPThaOI2HbIELaIn+BbWasFAw5nCnDM+mWRWrHGqd8vpJ6/CE
	 y+BAwVSFS6wWb0LY+2gBxc9zlVVu0ZZoSJaJkntceXDc9GtpU4J72q36NzN6auqHb+
	 RtNoRPo6wD6SrPsJzfG4mpL5es1Mw8sCXUnNXIwhT2C+iX5EbAvqJm+Btdb6NVu6wW
	 paxTfygiQpBqpAcy2/lX8k0i0CZASHGKUXgv7DhQn+BPv9vs/luCr6hnZduKjHjKi7
	 XeCSxtc9tw02g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7FF7560831;
	Tue,  1 Dec 2026 02:01:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DFDC6325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C64D040757
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7doaN0Hr_VyM for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DC9644074F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::35; helo=mail-oa1-x35.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=esZnchph
Received: from mail-oa1-x35.google.com (mail-oa1-x35.google.com
 [IPv6:2001:4860:4864:20::35])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DC9644074F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:28 +0000 (UTC)
Received: by mail-oa1-x35.google.com with SMTP id
 586e51a60fabf-4adae3eb4d3so4307756fac.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090487; x=1796695287; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=OT9oq6POphDjM1J05TGs+IaxyBxbWexVn3soDKMjgpQ=;
 b=esZnchph7zkAhj5n9OLfdkP+qHrshtor8LS/pXy4kS3iBhmpLnmBRO69OgZLN9VpDM
 nCVQKpcKAoEdEvI8rruEh0bg48Um7KE8v03DdG+JTUwYC2LCeb8jDCidnPpnV+Ar+a9A
 DbqlMA9/cN5Ua8aY6wpCoOXupRALHTNhZukl+hwF8VHV+aVWziI0UEb4oCU98re9PVkm
 IJYQynSAKrs6KtpEWMq6Tf/sJrtHJQZ6ydL1XPOg0zwl7xlEgeVajffdAn0qlab8zA7k
 YJurU8xjyavgbry+QrzxiDfEj8/M6YX4+UFztbRh2OV9gLOqYA1Cq0Y3z1TlJDJuY4Yp
 fgZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090487; x=1796695287;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OT9oq6POphDjM1J05TGs+IaxyBxbWexVn3soDKMjgpQ=;
 b=XD1gDU9PcgE8FD66uTK/8q9LJ47udaz5r01Cn1/9VsuoUs9WzUqOB4Hj4xmAhszxcr
 DiRtkUuUOv5JDZI8Xg/bC3ZxWbGs6RLRt0mCRt4nUj2sHYzRxUDXw6w4NuGzcrTNIgPN
 POfF1Vw221DUZ5FxIi3sVnHOM9Yst9ByQg+e13xjfh/Noa5lhEgdtk0OKpwf9OIY6im0
 UViAL5VyuQvrkGEckPoxGMJ6F8bIqH7lIqphhuWfNToefkYo8t6vlJ/gxGwOXj/fi2X6
 H3X2I1xdVvYqDilEE1EtLh/Kp/2X3zuXvXuNetemXjkamXYTWeJyuridVjwbK7EpVyIg
 We/w==
X-Gm-Message-State: APuU4Z9+FJ+s3IctdxVmLfEu6Esp1sG6V6nBsi9mht3wQ65nMrrjFXOj
 viVBy6P1jO77mjfUar3cRbKwnUbPNoY29PyqCiOAAjFiTDcQkhC0O4+ZTHMlT0Ng
X-Gm-Gg: AZFdTZe4I9dg9jfsa/M5goicy7TjJLAkBet5PsVjA9pdNBP85F8dH8Q/mIao2ntfFte
 FHpo9A4nNsbPCdV8TVVArjjAUa+svq0zlfzfN8a45RXTbkFuU1vkxnIAjyAoTjrzVyTXkg1WbXR
 pMtQYql2924L8yeNOgUK5DZgf2V54YHr6rFGe4fQ6MXUwV7FoHPjuUayRbDXKNd+yRvBjY0sTq7
 O01VJVX1luoguDMTwuoo3JZJR1t+WHPNDgLR2hEidjd3H7HW15+fRyzTljMOO/+S4/noYySeYhv
 NH4Gj4ocKW3KBmnSrODoTC1gwfesBk1uNyCyoSPzl36W/5uHnKjhEMtTCxAvk/dq+RKY0OIhe+1
 nVscsvcPpFUzfAD/VSb0KIOAw5GdY82LTR8U4cpAHd65hMa2SNEL30hDQ9NGp0vUj9g23V19PuG
 GhhPM6CRYv3LaR66xk2WhLG49JjkyR1Mh1pQ+tPf5w1TMIiOd0DUOxxMXYchTTCM20BFxBSiNAP
 nFd5Ozw03R98cvgB0vbNNy2n6UjgZwM2NlEQOXdKrW+esyr/AgnB7q47RPFX0VeSDBniZ+fUyUd
 I66m0Gs9ceiV7FuOaefrjGcLlVQ2P9yhIug1yO38BE/Rg/cCaef1UQH2ClxlMVhHExyU9AEqB4+
 AJv7rcTbn20UQdvgT3h22fHRoozbR9sa0RpkzQdk4wTRjZ4TBhpAFZy9t6lpUpZrp5shDEgaj2S
 FQDxs4J9rf1SYr/+OtiDUwn4W8us4Mkm6WKr7D53iRxGgZkCzrHHYOyLSeq+TSIvOUScbKwGZ0w
 2uP
X-Received: by 2002:a05:6870:30c:b0:494:a340:b2b5 with SMTP id
 586e51a60fabf-4bc81aa2231mr36521623fac.15.1796090487514; 
 Mon, 30 Nov 2026 18:01:27 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:32 -0700
Message-ID: <20261201020116.1873731-7-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-babel: bump to version 2.19.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Lionel Flandrin <lionel@svkt.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Switch to the hatch backend. The hatchling 1.27 pin is for upstream's
Python 3.9 support; use Buildroot's hatchling for both variants.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-babel/python-babel.hash | 4 ++--
 package/python-babel/python-babel.mk   | 9 ++++++---
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/package/python-babel/python-babel.hash b/package/python-babel/python-babel.hash
index 154c6ce306..76db00da95 100644
--- a/package/python-babel/python-babel.hash
+++ b/package/python-babel/python-babel.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/babel/json
-md5  b5ea9705c2ad6f8c630e4a66d3dd2cfa  babel-2.18.0.tar.gz
-sha256  b80b99a14bd085fcacfa15c9165f651fbb3406e66cc603abf11c5750937c992d  babel-2.18.0.tar.gz
+md5  6b3da273754d62b85affbf8496c0c7a2  babel-2.19.0.tar.gz
+sha256  fddd2cbbbac7c299af3c2880be23609c331bd94f0912baca6cb0abfe054dfc27  babel-2.19.0.tar.gz
 # Locally computed sha256 checksums
 sha256  86bad5758c7859ba06251f8f12eee885eca31369923dfb2b87a7c13c3634d870  LICENSE
diff --git a/package/python-babel/python-babel.mk b/package/python-babel/python-babel.mk
index 659db0fd83..e5b823858b 100644
--- a/package/python-babel/python-babel.mk
+++ b/package/python-babel/python-babel.mk
@@ -4,12 +4,15 @@
 #
 ################################################################################
 
-PYTHON_BABEL_VERSION = 2.18.0
+PYTHON_BABEL_VERSION = 2.19.0
 PYTHON_BABEL_SOURCE = babel-$(PYTHON_BABEL_VERSION).tar.gz
-PYTHON_BABEL_SITE = https://files.pythonhosted.org/packages/7d/b2/51899539b6ceeeb420d40ed3cd4b7a40519404f9baf3d4ac99dc413a834b
-PYTHON_BABEL_SETUP_TYPE = setuptools
+PYTHON_BABEL_SITE = https://files.pythonhosted.org/packages/32/44/744169ce3677a541439bc9506ef08bd85674e9d6e3895ebe5a87ff65fb7a
+PYTHON_BABEL_SETUP_TYPE = hatch
 PYTHON_BABEL_LICENSE = BSD-3-Clause
 PYTHON_BABEL_LICENSE_FILES = LICENSE
+# Upstream pins hatchling 1.27 for Python 3.9 compatibility.
+PYTHON_BABEL_BUILD_OPTS = --skip-dependency-check
+HOST_PYTHON_BABEL_BUILD_OPTS = --skip-dependency-check
 
 # purge locale data (if enabled), keep special en_US_POSIX data which
 # is used by default by the python-babel code
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
