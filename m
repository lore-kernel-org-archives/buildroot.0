Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F595606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 08:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mAb4mKqV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=T3iP4E7r
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 832784068F;
	Tue, 22 Dec 2026 08:40:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QTgY2I8gvY2R; Tue, 22 Dec 2026 08:40:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 65E5B40680
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797928807;
	b=g+r3jRO/nODWhSnD1bbXK9jvINXrxPxo5a0RmnBtM31cymm56paJT9kq/c+wosfbWGp5
	 fIPK+Vxx5yfFuRXn26kH7S3E7UQDT4/BDLoBRDH8Crn5BYpAiIUuOBTXVvyLsrOiwm7yW
	 Gqo3j6X3jUtCaOmtLrmGo41+1F/uUxeP31n1y5bZRx0QBAamOAk0Gkgp1xgs+4MeyOK0i
	 8rDjH4Jco4FkwXifQs8r7ykmF146Gd5StZLNufsp9pX6sgO/Fvd0eJ65PO4yIVf46RABF
	 kdsef1wXa76370eCnBMdhuSgR5jVK60lGl7GuUzKyvuRTtsxwYJ6ZOSyOXYnU3F7vhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797928807;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=HgVUtl7/2UhCM2NAV2n9Jh19P64/07FuaG6qgdaqYUY=;
	b=kyMBheER9/ZrnK/NT7A4uV31Uko/FYpXBB+Ijazn0V7uF83dfWdo6Y5WzIvMIQDOgcT0
	 VK/bEzTukkrBn8ruYJ9hvT1xVhP8R0GkmF7bY5kAf86H3emVeJvWdv0CRafS0WawOacN1
	 c4iTzZodBpu9MXPRmr3mikwHmKlwNADrKHppx7PJB5/96JaYFNZKKBYKP9fAVOuvNj9Qr
	 phVbpepCB0ZipsbapyJGbRcY0IcqTUdCGT0uSfP72CNSZFuQigQotoLh9i1MtwWD/ku2E
	 3OcooF8ardsJ7UjnumNevWHki2ludM/3s1KXoXF0/83FYVlltYamnQe6G2i+a4L9jWw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797928807;
	bh=HgVUtl7/2UhCM2NAV2n9Jh19P64/07FuaG6qgdaqYUY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=mAb4mKqVfcYGiLxLWYzU0xADWvsGRQXhTrUiGAzb19pvmeOeyG51sCkUG+5XYmvh9
	 Ll2WrxqDSauFIWjXIDHpy2/9dL14jF2Dr2puv+SzDivZ54Daz6Kv9AKFC4i2NM1T7h
	 hgtKfbyzMdXO/SaXkle1NDoRa9/r87AnTA7IWjyey1lI6Nb+Q3kuIdaNrqgXLmreaF
	 drHN6Jncc1m8VlrryrT0VLzl1QzwH5u8RLl49NFeWwNHYg2lx3bFCE/i/YJf17QVHK
	 YRs+MSOwmO321trIh7sUwh5ou86sEFEfxB9aldOeW412OCYIkYpHMre94upROJQNHl
	 sFtHBvhK5tbTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 65E5B40680;
	Tue, 22 Dec 2026 08:40:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A79F1A6
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 27AAE60821
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id irshZ_8lgwvc for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 08:40:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 01AB360727
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=T3iP4E7r
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 01AB360727
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:03 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fvPfx6cgktleFfvPfxIbFl; Tue, 22 Dec 2026 09:40:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797928803; bh=9q0m8yqq5UWGqhGJypWO3cY1/2s+STr7pECZTnQy6Ww=;
 h=From:To:Subject:Date:MIME-Version;
 b=T3iP4E7rSQwEb1hpDd4UTIj9mlCUyAfp6N6CyKu+bNkUWgIwpLrpqTPrJcMZL8gud
 UfDz8tKiEBxLAIu4/cQcN1+SjHYFKm7hiOZCIkr9INgJ5aGq5sVnV9NC2hKBzQPWba
 g/gZiNJI+u4fHF6ehQGx3A2qqkhpSCO2mzznnBhhp5VqodCjCK8pwz2P4s25Ld5gYN
 PqynM5Y9XRG/2AxpOfkBuAwqqpMqwdIiR7b59zp96rMdsgrLCFv8fq4ko30sYsvicv
 Spubkqx837L5pa2R7WZQX2DjzYasfG8b6XJ1YzHo2vIxRrvl+Y98QiFktwpmp2cPKx
 VHPnFOgFyVT0w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 09:39:35 +0100
Message-ID: <20261222083950.198742-6-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOQti0nHc3Zp8YIELWnjAetAw3Bd70YLPSuz6nvVSsloNr9ZFiHRoHa5sUVM0x8oVqNiyv9DnUQdtiMgYoLJJCiljUdNaupouJIHrc+ei4QaJdkFj/kc
 KPoJAV6Cx5/7DjXlxNX4ajLZgjhRcHdpiTvSuUzqdYSNkIr7ankbVr50/jx7FqZ2s1dp5VuqBJHYIt+cCsEi16IM3QeD9UQbRDgwOgUnkQQLZU4fsRgRmbDt
 JVQR9dZeKnX5yjaHua+x8j29pM4sa6rdawwQJpZ8Xqkx4BbLAZ0ow9IXYeXfnadmWZ6VU/03Beliqfn1K5uD8w==
Subject: [Buildroot] [PATCH 06/16] package/python-async-timeout: fix build
 without host-python-wheel
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

async-timeout lists wheel in the build-system requirements of its
pyproject.toml, so the build fails when nothing else has installed
host-python-wheel beforehand:

  ERROR Unmet dependencies (checked against .../output/host/bin/python3):
          wheel
                  wanted: any
                  found: not installed

Add a patch, submitted upstream, that drops wheel from these
requirements, as setuptools >= 70.1 doesn't need it.

This issue has been present since commit 13b242fdaf77
("package/python-setuptools: remove obsolete wheel dependency"), as
host-python-wheel was pulled in by host-python-setuptools until then.
That commit is not part of any release yet.

Fixes:
https://autobuild.buildroot.org/results/1a74fedca4ae094d5afebe85cbc822073bb53707

Assisted-by: Claude Code
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...-pyproject.toml-do-not-require-wheel.patch | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 package/python-async-timeout/0001-pyproject.toml-do-not-require-wheel.patch

diff --git a/package/python-async-timeout/0001-pyproject.toml-do-not-require-wheel.patch b/package/python-async-timeout/0001-pyproject.toml-do-not-require-wheel.patch
new file mode 100644
index 0000000000..649652b7cf
--- /dev/null
+++ b/package/python-async-timeout/0001-pyproject.toml-do-not-require-wheel.patch
@@ -0,0 +1,39 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Mon, 21 Dec 2026 01:05:39 +0100
+Subject: [PATCH] pyproject.toml: do not require wheel
+
+setuptools >= 70.1 builds wheels without the wheel package, so listing
+wheel in the build-system requirements is not needed.
+
+With it, PEP 517 builds without build isolation, as done by
+distributions and embedded build systems like Buildroot, fail unless
+wheel happens to be installed:
+
+  ERROR Unmet dependencies (checked against .../host/bin/python3):
+          wheel
+                  wanted: any
+                  found: not installed
+
+Also raise the minimum setuptools version to 70.1 accordingly.
+
+Upstream: N/A, upstream repository is archived
+Assisted-by: Claude Code
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ pyproject.toml | 3 +--
+ 1 file changed, 1 insertion(+), 2 deletions(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index c3937a4..fa465b4 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,7 +1,6 @@
+ [build-system]
+ requires = [
+-    "setuptools>=45",
+-    "wheel",
++    "setuptools>=70.1",
+ ]
+ build-backend = "setuptools.build_meta"
+ 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
