Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE54A606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cwowazll;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+w4+mTk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AA32D81FE5;
	Thu, 10 Dec 2026 22:39:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GPzdozRJ9kdS; Thu, 10 Dec 2026 22:39:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AE62181FCE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942347;
	b=akaUDBDgzHgJNt8LRK6vX/0jZlS6XfP0+0+jM5jwNr8CLPJ1ReA9QWW+BjG/In/gOF0r
	 r/m+Bmugq0D23xFW0JpbMie88hpHi83WhDJQSXE9Q1axSqnDh8Sja9iObwjPmF1MhdiEQ
	 XUYdWEXj5e6YbB5fFrb9K9+8yLwNjqzRO3a9M5iUZaVdCUdF7L56/17U/lcwV+czmioHN
	 rO+RPwP/bFkr+OQgcPCRBwuEcBj/9Pz1Bfu6RO1ivZHOiNroGNRv8KNq2bLWwiMTOTMjE
	 CcUMfZjS4exJwjDCQqMNTCa9ETqMRPzoEVTvz4Otqn/YZ6mbXI4o4NanN4FNYgLkOsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942347;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=49WrtA4rNMBwBBxg/irupSUj5MDNuJp6+KogaYs8XtU=;
	b=F0LQ+UaTFMtk+AieZ5bVtrLfhsrMc3UYfShwAvAFj+G4TE3Hc5Oo1VmRqVxSYqEveGFo
	 vbFaCUwgck4UArzvbOzrEZBtqukM3qGFzNAgc91tqmAUN9vK8LLPrfIfUALDEHL6/spZL
	 VdanH1PwcxzRJvJ3ET3Z4vhoctPM7P0b2/3HlRpiVyatHoXggtCxTUrPbLKEW2TcRq47H
	 uQebcZeLUX+cv6qOkaREjC9O2y2ycTh+o3YdDVczMmHIpyrGlsvqjZ/pGT2B1UPG16gW4
	 LcMBIhI8ve4bA9NiU2K+1ImksqvOOJ1vXHNRUxhhmYhgx7EioOuLJhQUaq2IKlKsHRg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+w4+mTk;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942347;
	bh=49WrtA4rNMBwBBxg/irupSUj5MDNuJp6+KogaYs8XtU=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=cwowazll8L124fe/7W9RyN2M6MpTMkionmobS4Hu8vrI/vkiGhEAeHHSpPpvoLMTF
	 eosSzfhoC2UXmF7U26L/Qt9BgjPCCn8WS3x1e1iknrGadSJdk5G/YOiLkawCL4Q82d
	 CKWgC1gvMTYi2q0qNnw+snzAc97BjfwHEf3S+Ov/SwApxNO7a0Ssz5yCObQbzSa9rm
	 Fk02HfDmWfxZDRF1lOnbpRt5x211gxmobmRB2Ws7iexknK6ms4J18z5P9M//nD3cRD
	 S6tXrsbMlAsX0T29b9nnw2g0buOdncEX6w60HvYtNu53mTmtMzWI+aRhcrsOpx0nW0
	 +lDV3VWIBVpOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AE62181FCE;
	Thu, 10 Dec 2026 22:39:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1DB4A364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 02D9B81FDC
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wj8Bkb1X4_Bg for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0CE7A81FC6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::330; helo=mail-ot1-x330.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=f+w4+mTk
Received: from mail-ot1-x330.google.com (mail-ot1-x330.google.com
 [IPv6:2607:f8b0:4864:20::330])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0CE7A81FC6
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:01 +0000 (UTC)
Received: by mail-ot1-x330.google.com with SMTP id
 46e09a7af769-862b76e3c8cso218197a34.1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942341; x=1797547141; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HLzWjxQQwYr8Yuxg8ZpiOw3dct38MSnugWF0aIOSKZ4=;
 b=f+w4+mTk2rFfRXzNJPPE63q8UI81hPRn0bKQbbdyxuZ0/U7XYFB2yVY1Bj60b4T1zf
 y4wl+nmwQgw1mMA1cssDEZckH2fGx0PfJvw6Qv7czQLBTfK/68JWN/gM45WyW/aB83Uj
 7eunAfPJ+y2XOkAzcluBjfsq0rKutC8F2oGyTBA+p+BA7a2fODAYRNiGjumjb4Dx0y/2
 forr9CM6dlZd9cNwdHnSI/3i13JKNEHjQ9Gb8KHulT3BBYmkJZHcr7MfTguW/Fr/wRhU
 //r8rUoSq0nQ5lWs6hS01vM/h7Ln5cKzLK6nF4cvDg5kU2Xd6Y/GWf3TIIzOn3Qx/4pl
 iJJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942341; x=1797547141;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HLzWjxQQwYr8Yuxg8ZpiOw3dct38MSnugWF0aIOSKZ4=;
 b=0n6MziopCuqH3HkPNxjAGuyNtPUJffrWl/wdVpWT2DR8zuJpewJfKjvL7UF9CTsbCt
 Vx1PMa5BtoSbnrmUtPX7qMj+N2gabsCm97fdx5uu8RcyEnE03mkygfkgcXPvcYZRLiQZ
 M3LxJUhYOhQd5HdaiPHWpNi8MbKqop4qWGSZDSpRCV3p3UfPC+IFSUzJERmtZdprp1rW
 XEZjjKOD303NuBJfordbdo96moA+rgtbQjRGr00mMjwjeAaIHYjhrbQaknC8vXBNaD3b
 m6qqdzKwsjEjsVSsYriVVAwiH3KQL4Iu1VCxEp5MFHe5wFiulj3coPskKA5WtixqAZgT
 ePsg==
X-Gm-Message-State: APuU4Z+ndlrRaZUvBOBrCgJinxMmGJyDKRYEtN5SaPtlAJojIxpB46XW
 9IavcXo86uoHz6DMA9WLU3OQmA4JGhBgvBgmnMMR0mbPvFGPGerfl/KZ6oWfiSrU5Nc=
X-Gm-Gg: AZFdTZfRG2lzcLOqMv4/mAhLZdk0ycKMjSXcAzdjVtXHvUOCJfmBnRNMUMVgZresPNv
 vmGSgixs4bYY2T71ARlxZuT+I4svSOZSyJW9FlNnGxs4YSFAwTwRljS5AyT8qLfYj1SvT5rL7G+
 1cQc26gOl/Z/r+BPcMOCF+11p+1wqr2GQ0neG4vOPFa61c4CV9rprEwZPhc88DFL9NIpssgej1C
 k7l+aAvNYfV8Cypt1Mohb+cAZ3eCZbbMBodLWftXLACXm6CLu7f3RoAq8s1oWazbh4v9j6JVVtW
 Q0CKbyecbki4m4YZ00WyfuVjC02KhOGmh+6UjjE1o4dK8kbMW2pepRDn1Ywne8iw1EKLQjKQnjv
 ukTV7hl9wQXpfDiyHpxaj1YPbpHkYz/S4Jz+d99IG9oCqkBzNe9pPfa9PnyWA67QfjxUQW6Fl65
 p5rP9wiLJLGhnYNuk+zVHvugXRy/0fI2LVUbw+64E2pPTcx+JIY0cZLo2Y+ZHel1BPXgs5FWe5t
 LH0bBaPt1lEjarTguUa/YKjhG0W9PyHPgZJ6/WBTS2g1sGVWtcTvpqJcDF57KgP23SbbDKxaMlu
 CvRBYibvsHpT+9FkzJLl8ObEer74DsB4qg9YFEpuNxAU9QJOpmPBziBqztSMWSeen1rJUVap/RO
 lL/0gMEuWobKxc8lH9TGmucZor4IIFvhM331smZXe53t7k69+UnXdx5WIgYcDahnxFqwbdwea7R
 38ZeWZwH/mH94apOSXTaQoH+eKQdai3tts5DkDGNtZilNzeFWdLSNhSqW6eKbV/DLGboAKItR89
 TUx9zkEymvmIQvCctDD6ksc
X-Received: by 2002:a05:6830:3110:b0:861:57d7:d6a8 with SMTP id
 46e09a7af769-8645bfdbd37mr1168162a34.21.1796942340463; 
 Thu, 10 Dec 2026 14:39:00 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.38.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:27 -0700
Message-ID: <20261210223840.3536640-13-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-google-auth: bump to version
 2.63.5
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-google-auth/python-google-auth.hash | 4 ++--
 package/python-google-auth/python-google-auth.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-google-auth/python-google-auth.hash b/package/python-google-auth/python-google-auth.hash
index c67a26192b..840e67b8ec 100644
--- a/package/python-google-auth/python-google-auth.hash
+++ b/package/python-google-auth/python-google-auth.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/google-auth/json
-md5  54204276449cc19c66c02c6ccc1f9c87  google_auth-2.63.1.tar.gz
-sha256  f69f387dba9abe536fec87483a749485f2ef0c81bfa79f609d9873e57054a1a5  google_auth-2.63.1.tar.gz
+md5  f161b5ac2d6df96613dcd714be846891  google_auth-2.63.5.tar.gz
+sha256  bfe8f0e09f8e58e8e4c84cb05852a6ec7cfc41f843700b5ff79f3fd77e06914f  google_auth-2.63.5.tar.gz
 # Locally computed sha256 checksums
 sha256  c71d239df91726fc519c6eb72d318ec65820627232b2f796219e87dcf35d0ab4  LICENSE
diff --git a/package/python-google-auth/python-google-auth.mk b/package/python-google-auth/python-google-auth.mk
index 4a7aa7eb1c..fc87826161 100644
--- a/package/python-google-auth/python-google-auth.mk
+++ b/package/python-google-auth/python-google-auth.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_GOOGLE_AUTH_VERSION = 2.63.1
+PYTHON_GOOGLE_AUTH_VERSION = 2.63.5
 PYTHON_GOOGLE_AUTH_SOURCE = google_auth-$(PYTHON_GOOGLE_AUTH_VERSION).tar.gz
-PYTHON_GOOGLE_AUTH_SITE = https://files.pythonhosted.org/packages/35/0e/e8125c650f126f8703feabca892277f258af7c761fd93f7d51a404e56d75
+PYTHON_GOOGLE_AUTH_SITE = https://files.pythonhosted.org/packages/46/31/daba05bec1f2de2961d2e6d8450c403366f2db802c061e8bcff7abdf25a1
 PYTHON_GOOGLE_AUTH_SETUP_TYPE = setuptools
 PYTHON_GOOGLE_AUTH_LICENSE = Apache-2.0
 PYTHON_GOOGLE_AUTH_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
