Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5536F606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 08:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CXCdhTD0;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=TOAVbzpH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9B2D680DC2;
	Tue, 22 Dec 2026 08:53:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FqcrEB62qA_h; Tue, 22 Dec 2026 08:53:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 81C6F80D85
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797929597;
	b=dFDKN1BEXJDAB10MoVaKlMfT4y4LN5nbRllzvdlGuJ6LASRTE3clz2cgwqd1fVgDsqRW
	 ZQAeCm2fcFvp0H4x1p2MqlQjLM6VDW4cE66OCA88eLgenLDI4sJGFpONItCCVGr4ScsiV
	 0pSI16X2gVtzr8HPtpDzhv2LjfZZMURQ5PAebu/GfNGj9fJkjJuqDH+3HppabF1CUoH1I
	 p31XGNn7SMmpMKy/Cwkhbu2M+F+wIzqkgFJPBz7NGakqTIGXw44Ykc/hVWdkQvwrx/vTQ
	 rDP8N9i6DNVexkqFbLUYR0PB5Nk3U9/PJoNZ0UNxTHpPjLqfSAvIPrZ9JguXZz6gJog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797929597;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=I+4XkT7N0s4lC3+rca2SazMNsyfVq5vqBsn75sAY7b0=;
	b=dnAP/HtwrJcKyXrjFVhXyTehUdKXCvWKJGy0/a2pwNEPsrtUhVFS1Q6xnnCEer9NZPi6
	 SwRXFmAEIKceIeQg4uJhb4boKVl7taUma72t3129l/J42SgfQ/D7nuQFPx2eeKyeWnEqG
	 a56eFRQV1gA+6NnqJoOjRkpKN9ZserhRRZ55JKSukfZ3yYtO6FGmZG3L6FxwCsMGau7D0
	 I3k7yVADpVquUHIK+uTq/mUt3Ek9JZJGZluLyBaaiw63+Vcakh/6xTwmtD05YGvNL2GI3
	 0tso8Zf36ePVF0vK2jrw2YNEiiOhE0A/IVVJNxhCrM8LrIVPnXfAQw53iBJDAZwMGfw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797929597;
	bh=I+4XkT7N0s4lC3+rca2SazMNsyfVq5vqBsn75sAY7b0=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=CXCdhTD0PSsiUfS6pfzRqkWmFbCm34gg9sc4HW5IVatpkSCvY4+ObOiwx4TqKZKqM
	 aLV9G2zANMiOvURm5LCu2eR3qdNXPB/yYLtNDtdf7b7i8tl1ntG8MZxUBKCr5FvyuV
	 iUApVelPV1eXKqw5aqJBdtNiGTXWcQKF9+HnP5lr7pjldfhPuC/BhD5nW/2f2lxmfg
	 MwZZkuVlN47Nv+T8kc8fQ1sxiKHij9+4cB/ALDHVwwlNt5/SmNWP0lodbJd2LVUhd1
	 cmleAyGULG11S7fBjM5NiQY9/MmYWi03QVrZOL6ZyV9ATA0bVi3ZWwznvRdXaTpK9P
	 XpbcqaHG5NZnQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 81C6F80D85;
	Tue, 22 Dec 2026 08:53:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 38449105
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:53:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1E8396080F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:53:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uZv9B5GqOnTy for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 08:53:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 22F64607C5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=TOAVbzpH
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 22F64607C5
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:53:12 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fvcMx6m6jtleFfvcNxIhs4; Tue, 22 Dec 2026 09:53:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797929591; bh=o3UHkC31JoH3lN9ROgh84PO8zGEOPu9mkqrfYAgC+VQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=TOAVbzpH9IFG9rZWuvVb3sfES/efI/UO94B/0QZCawMoWlZZ9Ory9gbhYvKdFGZiQ
 K0hBPt/biKcZ7MsdqLxcvAJXg97PxcdRBJs6yz+YbHcofR0JABCVqb5cU1/kiPfAUM
 Kqzu3F9sTHPwFgeOuTU8OIoU35KGuWcUk4CSRDDfqywHfEY65my/NgwD9d1Ge/SVGN
 4CMcJPU3O7/cuyX9w9pg504DdENuKq2Cy1rZwclp7M6xdo7Wn6fhG90ORtH3Ixpmqy
 k6Ek1Z2YMDpT4iQjnZcFmRGATB/VQ2yDuLcGGA3WkxNCf+v5LCYmJk0NBvWbXfKPgi
 czmMlw6PH1L+A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 09:53:10 +0100
Message-ID: <20261222085310.215703-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDRnV4c3DO71asekMkO8Xx98Iu3Oz5IRiJlchW1znGh/O2wj5p/UK3V7Ar24ngxISkM95EWEodmx6ZuR3i/BX/fXU464a9Uu3jzQ79VX5foENQTKILLK
 SlLSmvof8yBV/jXKpXbDKJOs+VyJhNySfklQSYGsGkQB/pbPAo70J4HoVy6vtBwPvsjmQRpTQ8FI5jBu6Q1NLQqiYoi7CRrtfNVNf8FxTGNLtrm/AWn2u5lN
 7KTvulT6R/ERRLf06m+Bubb1/+32evA6CPZ2DFIBSN9zphOM4u0vKEsPwCVbcCqT06uWpSf36GisB0HUt20L1farQIjSNiWq6NabOrBYUoo=
Subject: [Buildroot] [PATCH] package/python-avro: fix build without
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
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Titouan Christophe <titouan.christophe@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

avro lists wheel in the build-system requirements of its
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
https://autobuild.buildroot.org/results/81ddc01402edb6b986f4ce038a4aaec9be86b0b6

Assisted-by: Claude Code
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...-pyproject.toml-do-not-require-wheel.patch | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 package/python-avro/0001-pyproject.toml-do-not-require-wheel.patch

diff --git a/package/python-avro/0001-pyproject.toml-do-not-require-wheel.patch b/package/python-avro/0001-pyproject.toml-do-not-require-wheel.patch
new file mode 100644
index 0000000000..67b5b9ce80
--- /dev/null
+++ b/package/python-avro/0001-pyproject.toml-do-not-require-wheel.patch
@@ -0,0 +1,37 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Tue, 22 Dec 2026 09:52:24 +0100
+Subject: [PATCH] MINOR: [python] Do not require wheel to build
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
+Upstream: https://github.com/apache/avro/pull/4151
+Assisted-by: Claude Code
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 5f67c54..5711a93 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -43,7 +43,7 @@ Repository = "https://github.com/apache/avro.git"
+ Issues = "https://github.com/apache/avro/issues"
+ 
+ [build-system]
+-requires = ["setuptools>=78.1.0", "wheel"]
++requires = ["setuptools>=78.1.0"]
+ build-backend = "setuptools.build_meta"
+ 
+ [project.scripts]
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
