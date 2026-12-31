Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22971606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 13:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=p6hCYCxd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F208D6064C;
	Thu, 31 Dec 2026 13:49:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NIWN_WPXF0Fm; Thu, 31 Dec 2026 13:49:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 13A4260661
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798724949;
	b=FG0risT9eLWXLYd5hYWQDy+g+ciU9T/Rlc7WYQH8n/rWlEf0P9rEkBsxpLfh46da/24L
	 a76Ams+QHXQWWC0AddLJ8IKEISoIY2IXTSYG9UzvYzspL3iv6GoD6MuS/ViaceoGRboE4
	 KEr4QGrPFMZ635AWcuYiLId0lENYCja/xHw7wubYGDXrvPNcpr0gCL8+zdssyZ1C+sC4C
	 Cy3vW6oK6b1uV9VNJrCHnd8o5saHHFZTiPU1K3t53MnSROKPGbr4g+RHn4z+atJGo6dcF
	 ehNZURI87IHs2Gg+g+FjCFHT2BLine/2EW/04Dr8AlzofNRYVxjJr1ciryWv6dSvRhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798724949;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=RW2bOaSCnDbB4S7zJibFWrDrKavUlyxbX1wmP+oKjyA=;
	b=pLHzx/qUFDC7Wkpz0RGHm603+2BWh44pUu31AKTjUy12QgNHcsJVnlPxN0MbsNf+fTwn
	 Fdrk1t8pdza8XgB8Cxa7iOrxPYtHq6h1P/PICSNcBmzEwKk2SbVeMmJbJf3yX513KhHxC
	 ICwNr/Zdjefj6XYxk7LAn8zH43VrR2gqBU374GYXNmt9rZmYSNvnD2Q5829XnOPcrXT2M
	 9ejnTUKNwuw4xECglLJtakgIZvNydrExxl+YlGjywAvO+zOLBEyvbIWaQzJkCh85lV9M+
	 DEUKq8x9LlL9zkVVcfqdwFqpCh8V0ocebnjy8jyyRcr8EKKw/goh7rRAVDifAx1xCeQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798724949;
	bh=RW2bOaSCnDbB4S7zJibFWrDrKavUlyxbX1wmP+oKjyA=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=p6hCYCxd96WCQwJV7KJzjf9gTE7zjFBk/TQ5CaiFuUBNtz6FKxGaJ3YKkHmi/1NQW
	 MGaQaus6kWlzSUnnGU+xSCAL8zjVRCoaS4Cvlbo0H8ui0UyfltRrV//WuqT3mO/pxf
	 NCagSXAD0rvF0vhFTvi7fCwZDq41rYRf2g2Gagr2zgbqpdcpsjMcJicXHudTNkWqoj
	 tzkI7YRLEGiPQoIhzCcLdU40kcmWYtPtFrXOsR0N6JNcAEmZuA3c/V7UVYm1jhJW9j
	 gDZspOeaespuqwDPWQkoSRZD0J3nXXROa5GSdUpq6OFjbBP+UIeh4lgNxd5BDL4+bW
	 tx45QAZAkp6XQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 13A4260661;
	Thu, 31 Dec 2026 13:49:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E0DD23C4
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:49:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D27184018B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:49:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bQPvz6dZu-AM for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 13:49:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A6D5A400C7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A6D5A400C7
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:49:06 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 41527C653EF;
 Thu, 31 Dec 2026 13:49:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0B39C60343;
 Thu, 31 Dec 2026 13:49:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4C25C11550051; Thu, 31 Dec 2026 14:49:02 +0100 (CET)
To: buildroot@buildroot.org
Date: Thu, 31 Dec 2026 14:49:00 +0100
Message-ID: <20261231134901.247217-1-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] package/python-automat: fix build without
 host-python-wheel
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

python-automat lists wheel in the build requirements of its
pyproject.toml, so the build fails when host-python-wheel is not
installed:

  ERROR Unmet dependencies (checked against .../host/bin/python3):
          wheel>=0.29.0
                  wanted: >=0.29.0
                  found: not installed

It worked until commit 13b242fdaf77 ("package/python-setuptools: remove
obsolete wheel dependency"), because host-python-setuptools installed
host-python-wheel.

setuptools does not need wheel since version 70.1. So add a patch that
drops it from the requirements, like for the other packages.

Fixes: https://autobuild.buildroot.org/results/ed7b6163d5de1e98919cd3ca71ac9f0f4ed6264d/
Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 ...op-wheel-from-the-build-requirements.patch | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 package/python-automat/0001-pyproject.toml-drop-wheel-from-the-build-requirements.patch

diff --git a/package/python-automat/0001-pyproject.toml-drop-wheel-from-the-build-requirements.patch b/package/python-automat/0001-pyproject.toml-drop-wheel-from-the-build-requirements.patch
new file mode 100644
index 0000000000..497aac4158
--- /dev/null
+++ b/package/python-automat/0001-pyproject.toml-drop-wheel-from-the-build-requirements.patch
@@ -0,0 +1,37 @@
+From 0ed76e5081833c5e9181573ed97cd51c0e466160 Mon Sep 17 00:00:00 2001
+From: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+Date: Thu, 31 Dec 2026 13:40:00 +0100
+Subject: [PATCH] pyproject.toml: drop wheel from the build requirements
+
+setuptools has been able to build wheels without the separate wheel
+package since version 70.1, and older versions request wheel themselves
+via get_requires_for_build_wheel(). Listing it only adds a build
+dependency, which breaks builds without build isolation in environments
+that do not provide it, such as Buildroot:
+
+  ERROR Unmet dependencies (checked against .../host/bin/python3):
+          wheel>=0.29.0
+                  wanted: >=0.29.0
+                  found: not installed
+
+Upstream: https://github.com/glyph/automat/pull/189
+Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+---
+ pyproject.toml | 1 -
+ 1 file changed, 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 90a03ff..c90e1c9 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,7 +1,6 @@
+ [build-system]
+ requires = [
+   "setuptools >= 35.0.2",
+-  "wheel >= 0.29.0",
+   "setuptools-scm",
+   "hatch-vcs",
+ ]
+-- 
+2.98.0
+
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
