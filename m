Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5DC7606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 09:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LVtSNc+/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=BPRICjym
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 76AF66066C;
	Sat,  5 Dec 2026 09:17:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id siPMeq9N43oG; Sat,  5 Dec 2026 09:17:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 848FA60661
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796462257;
	b=ELVOzwJhtIzpvrp1qMPNpMJfCwOiiXRYWE+2xhL8DP5R40MIqAwJGphs53pZe0zeoZeL
	 crtnmebeWlR5sS0CxXJ2OK5P2vYqO/zzpqDOFLLa043nFvZMSHjU4fD1CaN/PNHLW5vIq
	 vbWK9wXU81QytbIaEMApPNpvfxwptsR35HxrCk+/L8Wv1EqS72kyhpjQYKyM0KJTcCwPZ
	 hCvBUTHeOiqydnadcoEppn72mHyNRDTSkheggdYeJvXP1G9T7A89KiWKexOkspUqddeFO
	 m3riR/aDUGdJyVsiw9Mm5P9lng1dtDb7JIz2pzMtvsoBdwJPf6egBSCZR4i4OiFX05g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796462257;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=b4N/p3Jniml/FpoU4PYRmhDkFpCwrlFt3RhR0TxK29E=;
	b=b3KWo95F7l1ZWl2t+I3ijFK9c7SwDjSN+XwlwTaMPRnPYmhQbxEqa0vjHWj1Hr0anow/
	 D8OSLve6RDEFNkKlUdZBxC+m6ykz82PGrDAs4K2PZco6Dl883Ei338xHlgCXxsLbX78IH
	 Px7vp8od8tLNlJSh6tZe4LpZSt11e8gmpLDH5LbxPWuIU2A+TvZ0wgbh8f1OTSYvvLhuY
	 OKkom0jLKAhivNY1jEZTEKei0fgmGaIwAXN9nECei4Bl5DbRhiCiWSQ66kquDnapvVjk0
	 pwrI0g41l0YCvYmg/L1u/l2dBrUMd/+53EC13eOy986tsbTu8DlmWTphaoi1QcbSDQQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796462257;
	bh=b4N/p3Jniml/FpoU4PYRmhDkFpCwrlFt3RhR0TxK29E=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LVtSNc+/zygRK41USZJVWch8KoV/4tYRbmXwHXYf42Xpj0k7mhvV4x+7v+DFkgvtt
	 GrFrialniQex1C/cS8x/f4wqxCenVrBZXBYP0qUtFGIpDuXMUVqj7+FuDohWQ6A2lD
	 XAhKUwMwOFzCKKp2x9N3sy8fmnUzUu73ftJmhLwYalM0VAROtelzFJ8fAIvsAg72MN
	 Nyl3TDt8Lc8yUlQsTuyzpnSN3thELrHW6RMLvv9zzxFocBPqNyCBXsdK2gk++Lw8cP
	 jrd6bO9YSf1H6t4Qa6BTw/e8rNaTw00W2Q2Xx5jh9/WctoU5Tboqu7w3NkMflDkPM5
	 KoaCkePbOEfew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 848FA60661;
	Sat,  5 Dec 2026 09:17:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1357A158
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:17:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id ED5E240099
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:17:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iL1HtwTjyTYP for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 09:17:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5F80340098
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=BPRICjym
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5F80340098
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:17:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796462240;
 bh=zJF16bawXXSHx/8aoOh7JeVyw1o8BPuR+BGMdalf9aU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:From;
 b=BPRICjymhNwZg/G5+ICDLSK0PPPfOs2UbgeD0r+uCi+qRXu+lSgqv6743CSfPcLWc
 ZjfvX3ZNT+Gi6+lMYwD0q1ApuB8YIgoE50VdX+RHXl1aMWN+5Q2DECqXbYVVaZXtXl
 8gGyAzci8NeTCtfjK843o3kjCdtYXzNHcW8wsXv2Q5lYWYK2l2J8+XBCI4gKkSGzw/
 zUgpC8aKtb2FqcmMBxQSCQ0F4D5dy9m+klK8E0QG2EGATJvGpunJdWnmeqZmnil4dZ
 3XhLq1Oamvi9HcwZvos5arlMWNz9S7bai+l9uqNxXuxxI6oKC2c6IFgAi33EkTUwe/
 OQpCvGbB7dleA==
X-KAS-Sym: v3:f51bdf72230551df:g2jM7hdByDYPaNm3hOpFkHRCbLoLo98GvV31sHmfHG3iP
 nS3sP1MYwRHbXkNxk6RSHSYXIiVByttc/tAoJ9DjWmHamfGHBOdAesTTgnUrBo9XU36JQgaO5mM
 Xf1zy+gwaXpPpEe76nWv+1DQgK0OO1h1RNjiOSE7VbR3Bj5GIbk/fJk5kG59Ctt5A7gANTgXSlE
 ywCpCuAbjWF7/4P0MXMXNwOiwY+UvB6xQnW6UJk9q06x9W+agC8sljPkjYBVhzXTtnbzmSwfC8F
 SEnq5+yhNL2mDUP7lwKj9MlzzGtfRmxY5VMWZtXqefPHXjcovcb2mCPuHmbR8TmGoCz4wzxw==:
 5bxAGKrdWIqM90QrQz7wdVvWSErjemGXXH6Uj/OQDdouEFYxSPPVkkoTn7tMw12ct6yNDjxqIG1
 tAoc3HpPX7bRFsvablktI3DLGO61aT4/Vu6tT5NELsy3+x+FkifX3896pSY1dE0IM8zDHnahbsp
 n+60csB/p10Y/1KUYuYCExIOXC71rVeRSGrSf+jx4RPzUUgjDg7/FM5MLAmIG6WiqX5Xur1Fy5w
 kN8UngmHsDUy31S6gbCopu0JaKFKRGSbVSS0r/SNcloWKmyok1fehce2L+xlmrEHpcyZnijSNl3
 K8olUoD2L2rfVddCGY74FiHcb28USRrQLY9p3iSjIvriukwzqDOMX5v6DJ837/fjHrJeJDQHw6F
 0/x7OlOjKVzb29Es8C/U1Q1wGqlUCWD3mRGWtNkXRHSAzHsqM51gtpsyQsvTXSdKrg5UVr8w0dU
 7ZKK3XdNt7lBpIHu7wk+MeRZ4YI6nnbqfoxJy/44XymbgXcSloB9B2ArTH3noaPSxmWeuTlAPrN
 Oqo8WF54fJKv/1KgLj4dCYyLE2u7BFLVRBZvHM270eC24rL6TMOTQvMIPf1E0FKM4qaGT9iwRBv
 tWXZ0Hw1MkGDuAk0WdfbpklRFArPIhAA4Wbcr7IBhQ==
Received: from fli4l.lan.fli4l (p54a1b636.dip0.t-ipconnect.de [84.161.182.54])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id DDB9DA4C565D;
 Sat,  5 Dec 2026 10:17:19 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:57398)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xZltP-000000003yU-1LmJ;
 Sat, 05 Dec 2026 09:17:19 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>
Date: Sat,  5 Dec 2026 10:17:19 +0100
Message-ID: <20261205091719.26486-2-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205091719.26486-1-bernd@kuhls.net>
References: <20261205091719.26486-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 2/2] package/libopenh264: bump version to 2.7.0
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/cisco/openh264/releases/tag/v2.7.0

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/24ed4d2cc50cf6b43d8aa385142f5cdd267753f3

 package/libopenh264/libopenh264.hash | 2 +-
 package/libopenh264/libopenh264.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/libopenh264/libopenh264.hash b/package/libopenh264/libopenh264.hash
index af02a33746..5007a88e6e 100644
--- a/package/libopenh264/libopenh264.hash
+++ b/package/libopenh264/libopenh264.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  558544ad358283a7ab2930d69a9ceddf913f4a51ee9bf1bfb9e377322af81a69  libopenh264-2.6.0.tar.gz
+sha256  5178775c8b440073e70920e97d195efff721c0e56d0a78cc82c919e95d54924d  libopenh264-2.7.0.tar.gz
 sha256  dd5c1c9668512530fa5a96e4c29ac4033d70a7eeb0eed7a42fddb6dd794ebdbb  LICENSE
diff --git a/package/libopenh264/libopenh264.mk b/package/libopenh264/libopenh264.mk
index b3745669bb..5dc688d6af 100644
--- a/package/libopenh264/libopenh264.mk
+++ b/package/libopenh264/libopenh264.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBOPENH264_VERSION = 2.6.0
+LIBOPENH264_VERSION = 2.7.0
 LIBOPENH264_SITE = $(call github,cisco,openh264,v$(LIBOPENH264_VERSION))
 LIBOPENH264_LICENSE = BSD-2-Clause
 LIBOPENH264_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
