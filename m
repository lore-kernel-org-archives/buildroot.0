Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67062606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 00:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cgK2lEHT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1TiMMSW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 30BB54067D;
	Fri, 25 Dec 2026 00:27:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6mEN-7k0Uy9d; Fri, 25 Dec 2026 00:27:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8C6B7406E1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798158461;
	b=RrZh81E5yB+xnPTzWKP0dI/H1mGocxv6Kdo8/F8qBuzD1c+/rxitSTyW5TxX8Yf4PayW
	 TxGRFIkuEgN5b8Mw/pNfFszGBHGOX3JRkrmhYN0VMhkLO2Mk3uagC6RTiKjXx7vLeEabE
	 1bk3J2Qr7wP4SLoWmPM9afsJH7idzQhgS2kAQtL0Dw9uJ9qa7wYDRJ8t1byspRHj0s1Hj
	 52kG94EpIvPu0ZqSySbuYKDwXPhm1R4XPEz2ReXUkxlIhgBuGLDDQO9NkFqubO0k05lu0
	 iVeWtjOxkVbbdhslO5tX1FpAPMtwkLbEv5YF5TL54m0Rph2ywr/NjPg374J2WQJbydw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798158461;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=1pL8IeP0puLRMKZpydqoWRcH+BlM29y6PZjO5X79J+M=;
	b=tPMaGaFvh9ZuurgfrdaAt2IivJzEMSzDEnm8cknOmQfcK4N0pHwzT34c0kAVhmNZFtrC
	 uPBrflt+Qsee9mj9mbGIy3j4CrfDLgSKeetL92W3SF3PYDBH4WQWhbZHNBNSsrxye6SUR
	 hgaKirDCvpQCv4AzNGD5xXktNvG7coold46paxNbSMXNTgaKTL547x7nG5tAu/xX6Xg9K
	 IYTlHXGdtqWGbmAZ4zegkiuTo9w4gZ55c/cu7lB7RrJqtUbr+/FlxmihWP9HyIrUVJ1et
	 CJ59rxuYx48HE5VFzVS3AsAC6Gjn9xSMeoBjqenRoW4E2+w2V2rKTesggYQOq7RAssQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798158461;
	bh=1pL8IeP0puLRMKZpydqoWRcH+BlM29y6PZjO5X79J+M=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=cgK2lEHTCGRjzQ5x26HLT/1z0uOEWavQse5LlvxB7+kSomd07FyrTJn2f//Ns+mUn
	 1O9a47bmH2CD2aZnBnncUWKRAbn+ny9Sqs7lTudibv7fGmO0hq3/eUG5+a3rLG3eQj
	 og061y2dOULjANDIuhnfmoN1pZLHuJa0TArDQemAePyVStSY/2y4CglvvIiQ6xMbFr
	 0cr7Wwh0k93GahuE9FU7nbBjPi1ZnsohZYaHJQPTAJxLCVksLh4OdiLACCvHuvsDwJ
	 F4JryBkZAxnNd8L1G35cf2nz4Oj+Iv5FVTjNhzR6mUo9svybJisjAdxxEdMt2XZz+J
	 aUyZgp8jMWuZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8C6B7406E1;
	Fri, 25 Dec 2026 00:27:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DBC78389
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 00:27:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C202F8084B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 00:27:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e6UBH_ndDcwF for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 00:27:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B237680880
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=i1TiMMSW
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B237680880
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 00:27:36 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b5e1so1994138f8f.2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798158454; x=1798763254; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=468bIdfZTtVUCPInACXP1rih1Zke/RtopcpH2knITsw=;
 b=i1TiMMSWneDyMxIF/w9XvuczEpRooezKlBSuZteLxdrturDIhOCce9lWg7HVh6s9hx
 4B9fyJqzcQOjGZrjMGdTZ9T4yx6yGPvjLGBE6KCeOtbsuPN9iqpu99uT4CmaMVO72oEF
 Y6GVkhGrfV2SVgUATKDMXwZK26mIPuMRXavM6DBPH20GgprQstSSUSFklAXhXCwP3/Nt
 O4LfuqHNRiTQtqRHyOm4XTLGHjIXXAxyRd110+iueR7omQi1Og5Op58gd/cYp/pJxVaU
 kxgby+TyQK3tFfGhg+NQTPJpm+ZvsgN1007pGJf8wmUCPtdYN1holD7OmzIiXhh6Uzh0
 WYQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798158454; x=1798763254;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=468bIdfZTtVUCPInACXP1rih1Zke/RtopcpH2knITsw=;
 b=podBYuKKX0/lHRx9UdKtTvq1Qhy59F8Pn8I0TWjTr8ZxjO3o4l2aDcNcqCUyIET9RC
 RX1cxRvCxwAmFE9WIh3Kn/hkv4b5VsR8zWGXOcUnSfO6CTlHM/DJ4vExU4QOP2NQ6juy
 EJmUzEueVW6zwUGGf26mB6NkvQ7K5to8ydl+tnD1ANq56gAyVoMPhy0dvBceWll6kebX
 JQF3ZmnkKWZJLeXMG3nQbYWEniSHc7WXKFzgCdlI/IPvaYsUsRF9oDHGbiJVad8N0kNX
 Aj2Rbo5VRXpklFr8+1UFDHDPWKtpzildSEAsL84SMLU4iESzNVzVLiFNR1giNccsmCP1
 lHaA==
X-Gm-Message-State: AB4q+uFB03NdKKxCVeGaTJPi3CLGWTfvDk9/7bER2FhRpqOWI//FTf2g
 /orkb7mukKUlEd6JGKocg2RbHukPE6Z8eZrENZlG5cBxKIGAp9ciVUw+1W/mpzhZXI8=
X-Gm-Gg: AZFdTZffvZY9HrZFWlA4RFjMtSN5AdlMZ5GqvDIaFj4D/TIp/mba6jtLtKJKCwsehzY
 hY22lb0Q3nUfGnyqXW9TsD1rzrWLiVxl+09rHohgc5pHT+lns+HJwuYtKBmskNR8Bbq1QDarLSB
 c4e3O1EnxID8VAiD4Q24Xb7pacGf8VNAxhCkOQkQaq8AJ7kI22HYQofBEAUw25TlAjvb0zFaqWn
 oLPSshia0XU+WYsGXkmSrq3QChbx6rDepea2eutj3y0aaIqqbOr+5S7xnP0nu8HMPkPf3mHYb/4
 /DCwuHF4kGC38aLrZ+64+gAzVd7GLPx6jvoHZCZX/jLQ743XDGLnjMLypJJoKMNTZqYLNuIA483
 lNmfGcNYNKxSOTWUw1D1Nj/bmpi0nd6MhQbX8aYDyCk6HShSaPWu+U6m71Ox7PnwuqBRO5d7UUj
 nWIcXlU9lF33da4ZFarFGijO8870T66uczwD2GH2664TqzNBKCglyDUJb4SiVwChiKPrglAHCQB
 ChBfadD+PGh09iW/YcNstwcor2AmWtsVCpBzKjJ47qGrq+vsqQTxkByUlU1Oi49ms4J+PAgjhlO
 lfYBTDtBQ3d0/Rpn3IBJaLYCcbsP/BfIh/5+IITTG+su0ZlKThHRIaAropt4TZT/j7K72CGYXX/
 XNg0RwvOaSHera2EMVeiM+1QwNEvGsZ9h5Ci2nXFRDSDA2umLLZAdcN6BZcAmY9H7k+++xXKb9X
 EtoDSi0CKVqexS7s5tWLyuMvsoGblqbRuZDeAJoWoYHivdK1YCyxjiXe0lAeRZuJtmdqP9lOvnd
 BU=
X-Received: by 2002:a05:6000:615:b0:4ef:920d:4d5b with SMTP id
 ffacd0b85a97d-4f0066a8a95mr17850154f8f.32.1798158454403; 
 Thu, 24 Dec 2026 16:27:34 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz.
 [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef133a58cesm40158823f8f.17.2026.12.24.16.27.34
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 24 Dec 2026 16:27:34 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: buildroot@buildroot.org
Cc: Chris Packham <judge.packham@gmail.com>
Date: Fri, 25 Dec 2026 01:27:33 +0100
Message-ID: <20261225002733.34914-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/syslog-ng: security bump to version
 4.13.1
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/syslog-ng/syslog-ng/blob/syslog-ng-4.13.1/NEWS.md

Version 4.13.0 fixes three security issues. Upstream requested CVE
numbers for them, but they are not assigned yet:

- GHSA-ch7v-cjmh-j4g2: received messages can use up all memory with
  new field names
- GHSA-v8gx-qpvj-wqr7: stack overflow with encoding() and a large
  log-msg-size()
- GHSA-gx8q-j4c3-prc2: the TLS host name check accepts a certificate
  name with an embedded NUL byte

Update the version in syslog-ng.conf as well.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Tested with utils/test-pkg on four toolchains, one of them also with
static libraries. The runtime test tests.package.test_syslog_ng passes
as well (on a 6.18 kernel).

CVE-2026-152878 is not fixed in 4.13.1. It does not affect Buildroot,
because it is in the s3() destination, which is written in Python, and
we build syslog-ng with --disable-python.

 package/syslog-ng/syslog-ng.conf | 2 +-
 package/syslog-ng/syslog-ng.hash | 4 ++--
 package/syslog-ng/syslog-ng.mk   | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/syslog-ng/syslog-ng.conf b/package/syslog-ng/syslog-ng.conf
index ae6f190c92..4dc4baffd4 100644
--- a/package/syslog-ng/syslog-ng.conf
+++ b/package/syslog-ng/syslog-ng.conf
@@ -1,4 +1,4 @@
-@version: 4.12
+@version: 4.13
 
 source s_sys {
 	file("/proc/kmsg" program_override("kernel"));
diff --git a/package/syslog-ng/syslog-ng.hash b/package/syslog-ng/syslog-ng.hash
index 95621bde26..9f4fdd7fe5 100644
--- a/package/syslog-ng/syslog-ng.hash
+++ b/package/syslog-ng/syslog-ng.hash
@@ -1,5 +1,5 @@
-# From https://github.com/syslog-ng/syslog-ng/releases/tag/syslog-ng-4.12.0
-sha256  03a03d19ac203dca53c7ec79a7005c8a850665a95ff4cd0f1e7bb4c497c64d46  syslog-ng-4.12.0.tar.gz
+# From https://github.com/syslog-ng/syslog-ng/releases/tag/syslog-ng-4.13.1
+sha256  aba5e2d59185974c6fcfa3ea0b9841d51e11d5ed5563809aa2049cb3993db13b  syslog-ng-4.13.1.tar.gz
 # Locally computed
 sha256  d7d51f8d0f6ee9757a371080e7f5fa19ac73afbef14db6e981705cf1ec813d6b  COPYING
 sha256  ce3324c9f22299cfc7c281e5a6ab40fbe9c2ea1a67cee87226cb8cd39db1e1d2  GPL.txt
diff --git a/package/syslog-ng/syslog-ng.mk b/package/syslog-ng/syslog-ng.mk
index 12c305b9cd..83f4566f77 100644
--- a/package/syslog-ng/syslog-ng.mk
+++ b/package/syslog-ng/syslog-ng.mk
@@ -6,7 +6,7 @@
 
 # When updating the version, please check at runtime if the version in
 # syslog-ng.conf header needs to be updated
-SYSLOG_NG_VERSION = 4.12.0
+SYSLOG_NG_VERSION = 4.13.1
 SYSLOG_NG_SITE = https://github.com/balabit/syslog-ng/releases/download/syslog-ng-$(SYSLOG_NG_VERSION)
 SYSLOG_NG_LICENSE = LGPL-2.1+ (syslog-ng core), GPL-2.0+ (modules)
 SYSLOG_NG_LICENSE_FILES = COPYING GPL.txt LGPL.txt
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
