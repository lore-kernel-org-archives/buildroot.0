Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C70606A31F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 18:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fCaeE78g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=Vtq2YfPu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0B4DF409F8;
	Sat,  5 Dec 2026 18:27:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B7Yogm4xCpUO; Sat,  5 Dec 2026 18:27:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1D6D1409D1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796495250;
	b=cc5inmLWsZAGvdrF2Rqw/SpPPnH25jWSZEkp1t6NINZZHySvksHp62TcyaZwYcElFlPH
	 VTyal/f0ZT0hMk13+QaLKnMVQ713N7+iAIcZuGJ0/6cf/Sm+9sPp3BV8Vnbpv/JCzm3e1
	 3s3JUoSlNlygVC0PERyO55MFoooL3a195VMyiceQ7sCZlJWYZkPLMAYnr3ZiBOTInoXDZ
	 DNesgb7dkkY9CLdEnIOd20QWiwAY8nUBo/g7tO6RcvngjbjDtSnTyrqLCeDJgr/DinwCW
	 xfXD1c9ZLr6D5gA5GWuB56zmhPMbdPp231uLrbkxg782T8BLwGksKz4knNoSB+oouWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796495250;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=5GhIyjKMgg7nno0VI9acuI0Ec3ga6KZuhVs4e/fqjNQ=;
	b=tEQc6tMOLvUyBcVaKcBxKT+aRzQ9PayogZXidA9pxOIfuyiGkL4A5Ox/dO85tfbfXvOl
	 +mtvowlMHQJZV2xi9vdSAVPJN1VQ+6WGKnkP4NQLubdeqVkKcHSB7cNhrRRFH5kzIYZnp
	 tPccXapbTFe+otr/sQMHdgX50+zzDxSyD/IrD7dBA7G8rhncTXNYDxjMT6rm9JOeJV7KU
	 TEtnTZhFl96O49GZmB9vhBFcdZL3fLBcVdBUrOog1J69pvR/Gcm6OPghFfGQqQpJzp+eE
	 H2dnlOPx6eWlnPBWfmegESI/D9M8lX8fQJPC7pmAJfdmDyT+s+SEmZHlN5Fxe0sl45g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796495250;
	bh=5GhIyjKMgg7nno0VI9acuI0Ec3ga6KZuhVs4e/fqjNQ=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fCaeE78gx2+5hRbbQ6Xb+kpt9ovbc7T4WIvSmj08MDZ+/YZXcfhzGAEK6zeeIKRD4
	 uNiOW1+ZQMqX/NOYnafosrHlQGmLFd9nr8PYAysMT0+qtZ9mPEbElxOxa9LIRalUiQ
	 Aw9DjF31EwitjHObzGjpsX5sSl+Ee/A+kVqFVY6ifjmb6HQVHSm9R+6eP45/0fKik4
	 JS4DESN4oEfYk3AraQ1Os9lTyrppxR8N6SsQZduVFmxpd0AYUv1Nknj2Al4buW9MWY
	 1y/N6qwSCEsjrgdZrIkxZSFlq2lLQuxwNzdLPttKL5I38kWXdz22JLY4dAbRHms3ep
	 f1ChMVqeFE4tA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1D6D1409D1;
	Sat,  5 Dec 2026 18:27:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 35AF62C7
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:27:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1B79C81E55
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:27:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UZP5XBDWMFGe for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 18:27:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 48C5C81E54
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=Vtq2YfPu
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 48C5C81E54
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:27:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796495217;
 bh=s5eot/N8qIA13ry8R++I4+My/S7C46LGKPg1gCnuxSA=;
 h=From:To:Subject:Date:In-Reply-To:From;
 b=Vtq2YfPuFEXYce32aZ4bjKWlZjL+ZX15gVYqt07tLQB8pxQak1uN4iOuHODWMM2XT
 1foZYeL2URrrp2Z+9GjVbxBEZOgeC9mvjk/++c1b2cySRWW5gZMcDsR2Sy2m1hhd6Q
 oXute0pzLDFi15igkasprzKrdS1tFHlAkzM11JFG2Cc/7VwcW9rhjA8dv493k7nZ+N
 EzTTU8IAN6HfWELjKi3huGOkZ2cQCNXjxi2Z2vkkC4b5WiP9RuO/Pge6FhLdR5qgN8
 2QKdX3nfMKwPVNkuHOkwtK2DAC/SxD0oEtB/orC92XCsX9/1iVl6DvDlOeaUzknzXh
 VAOit8XT0bRLg==
X-KAS-Sym: v3:f51bdf72230551df:gM0kw6hbiEaDxD+dVazrzDKulGbFXDox4xk0tQnwkaFEb
 cFVK3lDZIclZXF7VAXaA6DdVkATkjF3jI5ifUvN0MnCKwczKS2OxJJKSfnMDbsBt6Qy1U24oxaP
 Y0LT4OpMqFKdTFHXukh2drckH5tbA1H7HH53QArn+9LJwiIEYa0bSQGtpnVc71S6AMQI42D6XW3
 lvOte/G9LLQIFnYjykE8Xufgfii0qpy12Hc1BfdUvlGgKks4V63whiIITixYDSSXrKhGCtbvGwU
 gOkVL+InsDXAV8gxLLELDg2/qkxGzida51cRB9caNXNiDU/bYonm+AgADzUOSJVs4fel9Rrw==:
 QsZVGGHDVju8VQDRZyw7bpbkegN4kSDVj3ye8QBdT98tl+Q209tx32yrcu8t4SvWnSU8b3eULni
 sHbUDNXJ9MBKyF298OfBpGGjQS3zfeiXBkvwBE8/6NEo/S9R7TGDBvKqKQ8pckphWXEarvCTglt
 dlqTwgpf/n/3z2yKatgxN+5LgTXga1chmhDYXJ8H6r0QhSVzMFqluO9mKqzErMUJG59e2Xiwscd
 eS+b9x91KBiZP/uPIcmE5y/pC2X8xW9bdblxtJOPhbEhud6Xi3S/yONcBkMYW/JFlUdfJEYXESq
 8IjpqPjuIWbveADAuL3aTX/gIm3B3TE3R6q2tL314eLv5arf1T5zkUafblFBB8wxvN2pdKdQuZP
 2mwjl63U6axYhSYWmbq9Sq0+EF0jaAFYLmU+ZptVmi/mO1gzTzPXpW83gDQuQ6hzzAQb6Ou3kxJ
 p4PqJgHtxgCBRYa3i0VoimCFTFZwMx/xIQA2AxT48AqPUjAiMUmqxwUAlazQGtao9x1b/BgTSDx
 w7G9+XdLISc+0xrP+A/3/wAv6ttcILBWLMC1lW6B7B6jnZFZRIJWbVpcD7Ay3Mpxsekqr6unoVm
 FDwP
Received: from fli4l.lan.fli4l (p54a1b636.dip0.t-ipconnect.de [84.161.182.54])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 17D5BA4C5A35
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 19:26:57 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:45202)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xZuTI-000000002PG-1udY
 for buildroot@buildroot.org; Sat, 05 Dec 2026 18:26:56 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sat,  5 Dec 2026 19:26:56 +0100
Message-ID: <20261205182656.559500-3-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205182656.559500-1-bernd@kuhls.net>
References: <20261205182656.559500-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 3/3] package/xmrig: bump version to 6.27.0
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/xmrig/xmrig/blob/v6.27.0/CHANGELOG.md

Removed patch which is included in this release.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Series passed Gitlab pipelines:
https://gitlab.com/bkuhls/buildroot/-/commits/f2f71084ae1bd62ddba65fabcb0dd154ae02208f

 .../0001-Fix-build-with-OpenSSL-4.0.patch     | 36 -------------------
 package/xmrig/xmrig.hash                      |  2 +-
 package/xmrig/xmrig.mk                        |  2 +-
 3 files changed, 2 insertions(+), 38 deletions(-)
 delete mode 100644 package/xmrig/0001-Fix-build-with-OpenSSL-4.0.patch

diff --git a/package/xmrig/0001-Fix-build-with-OpenSSL-4.0.patch b/package/xmrig/0001-Fix-build-with-OpenSSL-4.0.patch
deleted file mode 100644
index f9b49a0070..0000000000
--- a/package/xmrig/0001-Fix-build-with-OpenSSL-4.0.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-From a768091a0001cf4e6fb24885daec68d8c48e1cde Mon Sep 17 00:00:00 2001
-From: Reuben Roessler <reuben.roessler@canonical.com>
-Date: Wed, 21 Oct 2026 21:33:52 +0200
-Subject: [PATCH] Fix build with OpenSSL 4.0
-
-Patch was suggested by Reuben Roessler:
-https://github.com/xmrig/xmrig/pull/3808#discussion_r3799768416
-
-Upstream: https://github.com/xmrig/xmrig/pull/3808
-
-Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
----
- src/base/net/tls/TlsGen.cpp | 4 +++-
- 1 file changed, 3 insertions(+), 1 deletion(-)
-
-diff --git a/src/base/net/tls/TlsGen.cpp b/src/base/net/tls/TlsGen.cpp
-index ad2e648b..a5306789 100644
---- a/src/base/net/tls/TlsGen.cpp
-+++ b/src/base/net/tls/TlsGen.cpp
-@@ -114,10 +114,12 @@ bool xmrig::TlsGen::generate_x509(const char *commonName)
-     X509_gmtime_adj(X509_get_notBefore(m_x509), 0);
-     X509_gmtime_adj(X509_get_notAfter(m_x509), 315360000L);
- 
--    auto name = X509_get_subject_name(m_x509);
-+    auto name = X509_NAME_new();
-     X509_NAME_add_entry_by_txt(name, "CN", MBSTRING_ASC, reinterpret_cast<const uint8_t *>(commonName), -1, -1, 0);
- 
-+    X509_set_subject_name(m_x509, name);
-     X509_set_issuer_name(m_x509, name);
-+    X509_NAME_free(name);
- 
-     return X509_sign(m_x509, m_pkey, EVP_sha256());
- }
--- 
-2.47.3
-
diff --git a/package/xmrig/xmrig.hash b/package/xmrig/xmrig.hash
index b06e5e7ba6..e214320e00 100644
--- a/package/xmrig/xmrig.hash
+++ b/package/xmrig/xmrig.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  5005144e78571f26586410c2b2ede2b0c72afe22f97f1708ea24cfb253c3939b  xmrig-6.26.0.tar.gz
+sha256  4cf0895edae1e32042c8c0103c4a9d1fa3b3a0bf8a81ce7733ad6539514b48f0  xmrig-6.27.0.tar.gz
 sha256  589ed823e9a84c56feb95ac58e7cf384626b9cbf4fda2a907bc36e103de1bad2  LICENSE
diff --git a/package/xmrig/xmrig.mk b/package/xmrig/xmrig.mk
index 7100143649..8e3b9ea72d 100644
--- a/package/xmrig/xmrig.mk
+++ b/package/xmrig/xmrig.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-XMRIG_VERSION = 6.26.0
+XMRIG_VERSION = 6.27.0
 XMRIG_SITE = $(call github,xmrig,xmrig,v$(XMRIG_VERSION))
 XMRIG_LICENSE = GPL-3.0+
 XMRIG_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
