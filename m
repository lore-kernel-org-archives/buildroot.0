Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1FDF606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 21:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CJ1I1oet;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXvZ2MK4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 97FDB606CF;
	Thu, 10 Dec 2026 21:31:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gQdp3gZRMBeb; Thu, 10 Dec 2026 21:31:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7DDBA60B4A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796938302;
	b=GTTHFDWoq2nLF0qK4y5r+Cz8g8rZRYySfAJBcDZfC/s71VTn8JCbsAjL1Tqrj4iIyGGU
	 kFgffdfzXRtxXYnChUOpUQzXPCLAaD7Ip6wVKKA9zjc545qWaPYmwjURMe7GjhnGNSLeI
	 dyTY6eadhduV5sDy1Sspa+BEgeFg2WqxeuHK68a2zrN7qFActxpIq9Q/XcpzaCIPE35d7
	 eL2PIHxGVEdVHx5AaFI6/xRCG5ZtGuAApN0FblLjpExSP9Ro0SwH172a4SkYh7oDgsLri
	 RJyKLTkWU5AUqa+RqIv27KjY7Y2abmoaat0Wjz6bBsUVjceBxEcOJV5F+Sj9DzfAEzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796938302;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=SyWhsZfP9SUX7AfPgA3xoE8rw5OZJ8pAYLFtXRjlpBI=;
	b=iDUtPl3z6fFJm0N7C+gWNDXEPR6+Upcz7tRxpnygGJ939KEdTPx4NlJuG7fHu+4HVOJp
	 RxD7Mb/vGnmbcWiv+Je5HZTy2K/lak2s7Ss1SthGvJGcA//wJiR0mVLrx5ozqXZQc6ioX
	 bMAPbdxxHp7oHgL3Xw8kZap7OyKlcy3tt3yNlaXwdNZxPzbBg2Ggdz7orjalNLdHSc+r2
	 /3VnjBg81DIf3hMcawEApJbBaLuT+pbzeHL5h9K4s3q/unQWjYS8j54Szy6+ggvNhMjPJ
	 zPUCvXFLHGy+1laxwVtT00xrOnnF49EF/AfIqUsAvlHRNON+xOjt0ih05n7NvLTZlxg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796938302;
	bh=SyWhsZfP9SUX7AfPgA3xoE8rw5OZJ8pAYLFtXRjlpBI=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=CJ1I1oetuUHDJMmDVi/uexnvCNrDj+AJ2qJiJBrfzmOECC0RZWuiUmLraWIaPyiNI
	 CjUWR2IJjTqpebUquhu8w8D1cWmb0M1sImrwFnI4PM4awFiXpE/uMzB6J6NTNPlz44
	 banbTBBKrWHkOVsf+2A9bcsSw0rUfdSF6IwSFItmV+ArdBoeEPokOo146p9HZLRAxB
	 km00AUaGJ9ZRMmHnryebJUe8ufTehVNI6nb2+ytp41OTMzded4+RBl5s7sjxGGsNWQ
	 PLcn14b5SBhi2lEH9tmDIFKsm2MDhqH9eVfHiCF8fHBBXHeonCn8P/2m+7NTAf4fjv
	 JCFaKjBg5JJXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7DDBA60B4A;
	Thu, 10 Dec 2026 21:31:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C7D17317
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:31:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C545081ECA
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:31:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O5jyVs7IS9vB for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 21:31:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B332881E9D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2f; helo=mail-oo1-xc2f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=DXvZ2MK4
Received: from mail-oo1-xc2f.google.com (mail-oo1-xc2f.google.com
 [IPv6:2607:f8b0:4864:20::c2f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B332881E9D
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:31:39 +0000 (UTC)
Received: by mail-oo1-xc2f.google.com with SMTP id
 006d021491bc7-71b30ed75a1so221415eaf.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 13:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796938298; x=1797543098; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=UgM90Qnw3JyOqzEnqs3PSkUeQsU5j6xrwtPisT1IOFA=;
 b=DXvZ2MK4ADbXazaDApWEkAoL5GCn+isf0l6hGNo7bZQJ1O8jpKkRWxAWMKuwhmLyY0
 4wHT7bGB/GZXaYhMIkx8gtZ0eUA7cvtib6RFGreiVJ7hu7gXyofRssj/ZptpMLDDR5HF
 Le6COJu/dYpJD69qJGkYr/BBUt2A36ziNqv5FQX0YKyLJueO/vq1klSk2mZW1l8Wpo/6
 1uqXd/ESF0+jpjLMUKP+JjairIXjDHgNfLJhJ2bV+8FlMN32bk98AeTYoGK10Ck/8b/H
 6lhWX8UgeNIaJIHLNC1lQkb5gVb12tg5jZoKIohbz37K/aKt+xtRvs4BIY4uycbZRynj
 1Kpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796938298; x=1797543098;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UgM90Qnw3JyOqzEnqs3PSkUeQsU5j6xrwtPisT1IOFA=;
 b=m1G9oLTtFBssPHdcHqxvGDIFt5zIRDVOdAHpN9ke0BirLoozIQivQwOzLppFcrXO0u
 UiS+deotfCO8/t3UnD+8oMGr4Buwh42k2aprIz2pV7qDFKNALYlsQuWkh8U7QovsldFV
 OH+Ya8p2I5tcumjxf0w3x/8NNDybaPJIOTnaZdQHqMG3M9lU++RGMmWJcD2DQ3V15cpX
 k59eHeuFRMwAOMYDV0eT1u05QhDTyhhyQtY3heOitFMmpIVmodTEpqmpfP3TBpeOS5hy
 bHtosK65dbTBE3IFBYatpdrSH4hmo+TtiE/i/fBRgnNDMH5HWPJ/v6duToMA0H0mhcEf
 58Lw==
X-Gm-Message-State: APuU4Z9JcOvszPZVV7dHtKFN1SRQd8vuZxga84kObFMhM8iKcS6NyODx
 I0m7Xpd4jqEPZ5/PR8jrOssTcNYY2WZ2Y8ZF+qQlCj4JngUJ8ehOVPeG+Un3isFhBV8=
X-Gm-Gg: AZFdTZdLZtDwMnC/gi1v/xI86ZngwL2PyjyxsfKUvny5EiF57M68NdeRfatB+yXOsUf
 Ee6y7DAjq8Zs0Bi4QJ4kVq8Z4FL3lrF2yaiRGfnjuWMJeSIVyP1aqSOpvfvL7VRP041f1Xwi4YD
 8Qibim6qGiitiKCCgG/1vXuPA/lIhBbdm9dKQzv8iKLW8QW2L9NqzGRWoLFBasVIq6lKow3BmDD
 MUNCOCzWEjYTOiUvGKy7cxSVjurwVGb14SwVrvKhUV5OgNQLyNMJD4Xh2iSvrfmhzaZEhFZuQK7
 /fKsgjB7rKItkdPZJ3JgJ86/zL2E1dR5dG0O0vvyiYUOjw5PB//FufgVU3wwtHmbl55ytxHkwOW
 u9qN0dAJVZ+ntEgEpO1+TDZ114dKpdo+A/pOU/Itpqzdso5PwKvJ6dL3oNkLmtIeWl8lmBrwGmS
 bocqM25bgVew9hSg/8A+t7XDOTcffL5WQkAB5ALnDUOp58UTW5sRv1h+6/8tJ2Ok3NyDk11bPYg
 NFtLSUmz/qIsSv9T3fFw4uENGSAc2cvAN4soHgVwFUwyCxN3Lrv1F9o+HAGmPqqwLehgn9HeK/z
 pjvr2PUxINn279qSkpnXFCJliyDzqdTg9LcK2U8/cfBUmVl6ZTXYvM+C2ioqrBlxLJRHI5NPED8
 zPCJd+OaBEHAUpyJob3AogxbsdG7zVpuzL5PyhrmpyFOUfFeJogBKBPHyxfOXKYyC1Kbdq1WPkh
 4YVRLMH71FanceqXxnEXY4lgCEvKm0hb5p6YLiB/DuV8+i/LwOKtloLEzh7R5OxBF17rvSSiFgs
 mjnbMT5SoaCfw1oZ4eQvKmQ
X-Received: by 2002:a05:6820:618:b0:6f7:e193:831b with SMTP id
 006d021491bc7-71c4cf220bcmr294368eaf.39.1796938298432; 
 Thu, 10 Dec 2026 13:31:38 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c4d578daasm143496eaf.3.2026.12.10.13.31.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 13:31:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 14:31:35 -0700
Message-ID: <20261210213137.2781882-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-orjson: remove package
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
 Graeme Smecher <gsmecher@threespeedlogic.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

orjson 3.13.0 is affected by vulnerabilities that can allow code
execution when serializing untrusted data or alter the result of
parsing untrusted JSON [1]. There is no fixed upstream release.

No in-tree package depends on python-orjson. Remove it and add a
legacy option to notify users who need to migrate away from it.

[1] https://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Config.in.legacy                         |  8 ++++++++
 DEVELOPERS                               |  3 ---
 package/Config.in                        |  1 -
 package/python-orjson/Config.in          | 11 -----------
 package/python-orjson/python-orjson.hash |  6 ------
 package/python-orjson/python-orjson.mk   | 15 ---------------
 6 files changed, 8 insertions(+), 36 deletions(-)
 delete mode 100644 package/python-orjson/Config.in
 delete mode 100644 package/python-orjson/python-orjson.hash
 delete mode 100644 package/python-orjson/python-orjson.mk

diff --git a/Config.in.legacy b/Config.in.legacy
index 195c26ecc3..bfe046568e 100644
--- a/Config.in.legacy
+++ b/Config.in.legacy
@@ -146,6 +146,14 @@ endif
 
 comment "Legacy options removed in 2027.02"
 
+config BR2_PACKAGE_PYTHON_ORJSON
+	bool "python-orjson has been removed"
+	select BR2_LEGACY
+	help
+	  python-orjson was removed due to unpatched critical security
+	  vulnerabilities. Migrate applications that use orjson to
+	  another JSON library.
+
 config BR2_KERNEL_HEADERS_5_15
 	bool "kernel headers version 5.15.x are no longer supported"
 	select BR2_LEGACY
diff --git a/DEVELOPERS b/DEVELOPERS
index 569d5e475b..858ddbc24c 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1395,9 +1395,6 @@ F:	support/testing/tests/package/test_swupdate.py
 F:	support/testing/tests/package/test_swupdate/
 F:	toolchain/
 
-N:	Graeme Smecher <gsmecher@threespeedlogic.com>
-F:	package/python-orjson/
-
 N:	Gregory Dymarek <gregd72002@gmail.com>
 F:	package/ding-libs/
 F:	package/gengetopt/
diff --git a/package/Config.in b/package/Config.in
index ba36f00707..536bf98ce7 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -1285,7 +1285,6 @@ menu "External python modules"
 	source "package/python-oauthlib/Config.in"
 	source "package/python-opcua-asyncio/Config.in"
 	source "package/python-opentelemetry-api/Config.in"
-	source "package/python-orjson/Config.in"
 	source "package/python-outcome/Config.in"
 	source "package/python-packaging/Config.in"
 	source "package/python-paho-mqtt/Config.in"
diff --git a/package/python-orjson/Config.in b/package/python-orjson/Config.in
deleted file mode 100644
index 258024032d..0000000000
--- a/package/python-orjson/Config.in
+++ /dev/null
@@ -1,11 +0,0 @@
-config BR2_PACKAGE_PYTHON_ORJSON
-	bool "python-orjson"
-	depends on BR2_PACKAGE_HOST_RUSTC_TARGET_ARCH_SUPPORTS
-	help
-	  orjson is a fast, correct JSON library for Python. It
-	  benchmarks as the fastest Python library for JSON and is more
-	  correct than the standard json library or other third-party
-	  libraries. It serializes dataclass, datetime, numpy, and UUID
-	  instances natively.
-
-	  https://github.com/ijl/orjson
diff --git a/package/python-orjson/python-orjson.hash b/package/python-orjson/python-orjson.hash
deleted file mode 100644
index d80a64aaf1..0000000000
--- a/package/python-orjson/python-orjson.hash
+++ /dev/null
@@ -1,6 +0,0 @@
-# Locally calculated after vendoring
-sha256  c8c68b942934f263e2b2d47ede16c775062797f9a7106b939eb6ba0eb0af0429  python-orjson-3.13.0-cargo6.tar.gz
-# Locally computed sha256 checksums
-sha256  a60eea817514531668d7e00765731449fe14d059d3249e0bc93b36de45f759f2  LICENSE-APACHE
-sha256  23f18e03dc49df91622fe2a76176497404e46ced8a715d9d2b67a7446571cca3  LICENSE-MIT
-sha256  66a3107d5ad6a058aab753eaac2047ccb2ed0e39465dd0fe5844da3e300d5172  LICENSE-MPL-2.0
diff --git a/package/python-orjson/python-orjson.mk b/package/python-orjson/python-orjson.mk
deleted file mode 100644
index a96afe8741..0000000000
--- a/package/python-orjson/python-orjson.mk
+++ /dev/null
@@ -1,15 +0,0 @@
-################################################################################
-#
-# python-orjson
-#
-################################################################################
-
-PYTHON_ORJSON_VERSION = 3.13.0
-PYTHON_ORJSON_SOURCE_PYPI = orjson-$(PYTHON_ORJSON_VERSION).tar.gz
-PYTHON_ORJSON_SITE_PYPI = https://files.pythonhosted.org/packages/f2/72/380b97dc45bd162d23afe5194721ef678d9eac7cfaa549fe2873f7f0a518
-PYTHON_ORJSON_SITE = $(PYTHON_ORJSON_SITE_PYPI)/$(PYTHON_ORJSON_SOURCE_PYPI)?buildroot-path=filename
-PYTHON_ORJSON_SETUP_TYPE = maturin
-PYTHON_ORJSON_LICENSE = Apache-2.0 or MIT, MPL-2.0
-PYTHON_ORJSON_LICENSE_FILES = LICENSE-APACHE LICENSE-MIT LICENSE-MPL-2.0
-
-$(eval $(python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
