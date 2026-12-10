Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4342A606A325
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AUzT4+OX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndaoEETc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 211E982038;
	Thu, 10 Dec 2026 22:39:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vDhbL4-r1dem; Thu, 10 Dec 2026 22:39:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ECA3182031
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942391;
	b=HfhTmyn87wVxynzl5jTrP9yCziOqSbCgUru5mLgRb/P9fwcRwHcD0jlk7Ox80kRrimMq
	 +MFF3SUmJrMHzEkmmT+oRGNdxyXtdK9RX91qVeEOO3rX1C+qNm3NZ1EpnNwAhptpoNIOg
	 owX8Y/Q4j8oPW5bFC6t5jf0lJrelDwBwu/D2nfr1HhNr2lO3HhpY6hmjsDmgP/ahTIi4V
	 Vv9uzQlWBQrUvfCpq0AgJ5Do89Db+zDIxe+/H+qUBwZRFbfPVlVDs1RBY6QRd5hYRgfg+
	 c19/sRoABAW3YRVYaZND4N1qpCLrIq5NUajVSTU5N9BpllpgHdjsaaB+YSxOjHaOdWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942391;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=M9A4uv4EBRNUDZ2Exr6RQL9sFoD5LFjEubnRdE/Cb5g=;
	b=pazfrT3k5qsui4c1ot3euzNckLv8WklEWQDvpupmXfWdZFGT8s0aMrITVcx7PNZu+nLX
	 kXhb2m8b3Z+egv6hxrj3lKGcFh86FxVYepJmK88A6Z2uev1WoF55rgGKpSsK82dW4Iwzx
	 ne1MKpisJRKsEN43aXcUnFIj+QPXE2FSUvtSPprbvIGT/VMGGRItHGJCjAbFGWP/78PoI
	 ervHZEBvezs+OP7bgw+YFqDxps4m0wIw/I/MKTNi0Ug55v6Txmu44JbviNnYKKkinauPb
	 aje5b1l610u1geaKooHkkoZhucCMZbjIs528GrpCx6pvlDzfbiswCBUHkYp6cYumsGA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942391;
	bh=M9A4uv4EBRNUDZ2Exr6RQL9sFoD5LFjEubnRdE/Cb5g=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=AUzT4+OXLH3e3RGxHahl2i9+VWJJwTOJyim4E+WXstDLSMgnnrYVlDedxBYMHyA+O
	 FgINZBRVs0QBz2qq+KTDXx1ZBShfrYoeBDmm8U2X8ixDIqT9RWSebrxFp73B2bdaXI
	 sHVIKwf9xsXOQCW+HDPdmAqzy4A1M6s+IhovuMsOqrCIBmA6Qw2Tn4UZfzKLay8O4G
	 GG1I+xCO5aO/LnsNT5bt6ZTcRDhUTzRy2O6U1VypMNezM2NmTtJp1JUjK3EN6xUb59
	 CRS4wLWeSJ20aazHb9t7Al0GIXBChp2Y7QcFEtG3txSVVTuKfZPLtE7bkOQ57IpzZu
	 I+iHClEEGxFhQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ECA3182031;
	Thu, 10 Dec 2026 22:39:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id AD71AD3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7D99040662
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rnzQ_6B_pebc for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A10FE40658
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32f; helo=mail-ot1-x32f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ndaoEETc
Received: from mail-ot1-x32f.google.com (mail-ot1-x32f.google.com
 [IPv6:2607:f8b0:4864:20::32f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A10FE40658
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:40 +0000 (UTC)
Received: by mail-ot1-x32f.google.com with SMTP id
 46e09a7af769-862b3a39d0dso215124a34.3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942379; x=1797547179; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=QrEpU5wo3Mbfi9vp6u2vtqiIIk+T6BBGpW5ywniLmjQ=;
 b=ndaoEETcoMoQCtvxcxfcUTnRFK2bUrelcvJxurN8IomH1iUqoNY4X/xi8enClzF+2s
 717ILgDQibo+PDXE2I5wwCLJsvO9HEGhDZz3gf5EPkiUh1RlDZxwSARpEjpLvQ7d+E3e
 96oIQKSAcbuZS1XKZiQRVt4SL+Q90cMkqiax7wI+uum7rB/3RpmMsL+8iNtuXTh6fUeT
 IaDvabNbEnUmRhPs2Aek/Eh1A4t1AFRpWREowIHP/dSc81pV55TRTKGaaono0WEB+Vjm
 6KSJCpjuKTQ0o+kYN/tSYUlR2sHKvCX7L6F0BnNzWSndB/FfspfzBBhgGTUKc4WNfZkg
 eGmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942379; x=1797547179;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QrEpU5wo3Mbfi9vp6u2vtqiIIk+T6BBGpW5ywniLmjQ=;
 b=BGEbiAjiRtQFvmmKuaqwSYzEyCLQby4R8QxAWvMraK7lgABf8SWSrbpAH6/k4ZjAaD
 0WGL7Io/mS2ANPehtik8VokBqKY/qFpl040+FYiL/BvB4YERBg/Vek18UDxLI9vrVg/u
 Hdq7Df7kGAvChIhB2rdAjcd/ZWFs5MShnZT47YrwLLNkrLUU6aYz7TDY6xTB7cO9Fsq9
 CgXMf31+FSf1g3pZMwjv0U4BgzTqnPz0vnMDLK6ZCRbBouW7cZ0QrnNHJ0pUADbWcPRO
 rV6DXL+o/TIlvqPK4ErJdQFg/1pJrhzNKpGYfVsPNnKVyXuhKPvpSKlWO9IcLQBQ+9a0
 qEXQ==
X-Gm-Message-State: APuU4Z9Em6Leuhze1jrmrtMyJEr2rrIzqLuLjLgbDyyZzbmLgAWqBVlO
 VJni+4URyRCMZeE41O+hgNg0WLk8B0XIleZDgNwqTDwN4uAhuPyNY2cs0bDxdi8iPkw=
X-Gm-Gg: AZFdTZeg+xThSIk/St19MpEuBFOHZhhoMRpyuw6pJJiHNPP0YyVNn3fwgpkTEcYoxf6
 +0dm0GuF/hkeyAkOfb5ePFAqv8ViWW7OgKtxaDyNp9k9W0YWIasIsCVTctAU5mtqxmL3Ssu0FFF
 BMjpGqW1Nk8W5uFr5iQoQf6ZW7Rb8c608oldVIWwTH+9omGs/b8sl3eW6T3ppEM+dV3ygW96Bvp
 SmuxxwKSF8MeNbBGHmIeWBtW7j/TlqPZ+CPkyU22eNir8jrOO5cWshHog2GeSxKVDjeaPGbb8yj
 a3oNg62BRmkfPnt8uYm4BoIyAt1Ntlv6fr+hxPvNQr4EkIagcf0+ndu9DnpXz63eHWBxA/fP8vY
 1f9hX4QbqbrjxnztKq3zg36ThqiaGrX+b8GqomPv+kVtjvU1eRBMmYjKeRm1fLz2nFacX9T9RiV
 7ScGT1aHc9lERx5plLfX8wnG6cRFiqIx4iH2aLGSb0ZMUQ5AGNZAZsJWnEM0tM/+ScucAyDdQtJ
 FDSOtzKJo7bavPY+DE33Pg8e76nN6QtlqeSeeah7GLDjd7m81qOWCkEC+e55LE1pbHS/tVN+Zbs
 rYPH1blZc/A2b17bdWkUflsMJz2VvUBCdVuS9MeDJkEWU9zxJBwIvgTQI5QHzuOGZ6c83gElSMF
 E4Dj+qbKgImx7aEpYeUgV4zkaZtCLXWMLRF5bCxB4/hg1/eLFGckXgpX0I1gcbZ4dKNt8sphxhj
 qHo9jOHrkNds8bOxAXDS33fnKYY0ULcPLABoJ7hwoTUBSxVMjJUudSFCt0+jxzBpH3yfmLray4R
 0/zGzHZegtN1IQOUdFnAWyG
X-Received: by 2002:a05:6830:448f:b0:862:ef64:cbe with SMTP id
 46e09a7af769-8645bfaac53mr1092044a34.31.1796942379463; 
 Thu, 10 Dec 2026 14:39:39 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:52 -0700
Message-ID: <20261210223840.3536640-38-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-typeguard: bump to version 4.7.0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-typeguard/python-typeguard.hash | 4 ++--
 package/python-typeguard/python-typeguard.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-typeguard/python-typeguard.hash b/package/python-typeguard/python-typeguard.hash
index c917a46fd2..ea157a0644 100644
--- a/package/python-typeguard/python-typeguard.hash
+++ b/package/python-typeguard/python-typeguard.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/typeguard/json
-md5  59602429b406fa68f4827dfbfbdc0036  typeguard-4.6.1.tar.gz
-sha256  d94fd3552c5feb6bada6e8bb1167d9916c08d7442141aeb041b847ba9bd1afb1  typeguard-4.6.1.tar.gz
+md5  2ccf0572767356d64bbced2dc6caa453  typeguard-4.7.0.tar.gz
+sha256  060e0465dd9e0429301f5f9fa6b39d53de271e9415de85461037b4631a7e6f2c  typeguard-4.7.0.tar.gz
 # Locally computed sha256 checksums
 sha256  6163f7987dfb38d6bc320ce2b70b2f02b862bc41126516d552ef1cd43247e758  LICENSE
diff --git a/package/python-typeguard/python-typeguard.mk b/package/python-typeguard/python-typeguard.mk
index 05a2d51506..0e44a7a407 100644
--- a/package/python-typeguard/python-typeguard.mk
+++ b/package/python-typeguard/python-typeguard.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_TYPEGUARD_VERSION = 4.6.1
+PYTHON_TYPEGUARD_VERSION = 4.7.0
 PYTHON_TYPEGUARD_SOURCE = typeguard-$(PYTHON_TYPEGUARD_VERSION).tar.gz
-PYTHON_TYPEGUARD_SITE = https://files.pythonhosted.org/packages/67/2e/ff27b371f3262048aa7b2a391f655a333e75a7774a920d5fc9e257a47991
+PYTHON_TYPEGUARD_SITE = https://files.pythonhosted.org/packages/ae/ca/e9b1db4efec88d2d1ee8f0f6ba6319cec0ae1194762b6909c9cd7abcfafa
 PYTHON_TYPEGUARD_SETUP_TYPE = setuptools
 PYTHON_TYPEGUARD_LICENSE = MIT
 PYTHON_TYPEGUARD_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
