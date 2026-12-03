Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F87606A322
	for <buildroot@archiver.kernel.org>; Thu,  3 Dec 2026 05:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HUpnG1bQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B2QlCjrd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6E28986990;
	Thu,  3 Dec 2026 05:16:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9_aJPY_2dGC7; Thu,  3 Dec 2026 05:16:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7D67586932
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796275016;
	b=OL7fUmH6ir5PAfax3aLy8wUzSydiCD8CiBv/xjpR6CHnK2ECDM/XK00ZfUMxxf6XJat2
	 HzUh72mJMClzzw5Lke/UXd6te66Gr/S5r7F7RimK/3XW4Np6la4F7PySe8dwo/1W94thu
	 rj+Doz9+epk8TIjAxVy/7upz62DtRdbC4wG5YksraPNwHzndKoH8Rv5uBfrpHoR65yvym
	 CzkM+TRWjC53TPz6oneJnZcDAgnscdRO2nypkRXCOm6IjggpQydV3ncC0+4O65PhTv6qC
	 YC0u8b0bhrYcMg+58jkYyRpxmQphI2nJ8VH898SHIJSpJHQOvQGk057MDt1DxhYbVIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796275016;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=R4IAKv6uEgRovr/77ybDUyxgFIJCjU+VCcsoJPJSY20=;
	b=td5di+XlIHibau4pCuNPj0ColAuczmJJBqCQ6ED4DkbDeXzfUWoCzYMrTTdChix1x5ga
	 2Betm07+7xozk0LOdOMOd6SU3Tfm8tSRk3Iv1fvatLOTP6+eHx2+XUcUcCaneTDE34gJa
	 R2KPTsmVYuXpsww5AldjUmf2ZrXqvZ43Ndzhim+DZP/G6s5rDN8bsjQV3ahs8Y7pZ5qNs
	 kxkjUfetEPOM7b3OjNiGvFfUZM/BDYsFdEWO7jJwry4rvNbIgbrUaZIKcLdqbu9LjEaY1
	 nI1TmFxYxJUB6CCHEVvu6H6KiwxiuFQRvYMA25DzNxfcurw8PVh92hr5ZX+njGq7OYA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796275016;
	bh=R4IAKv6uEgRovr/77ybDUyxgFIJCjU+VCcsoJPJSY20=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=HUpnG1bQoTDLFIVUUVXQNckxaCQrbW0Z21cJ9Kqk5QoTu7bCkl6vGmrURNQhQoLOX
	 LzytCD+zb+ZvcqaHrKIweSQgSQX9YYP9F2Gxk05gOO+S9unfC6tJBQEHJew3FFIPSu
	 HJAJ7jzYLlhvR3UDXo9CaiuSETpkYG0yKb3iC/qoiqdXoi8YPh+rlXf4djPD5ReLjO
	 3Nj1xS6AmaGB2qnukNc2ofpV4/ITS5gg53JDGgsJTLUhuIaI/4hguhVAzLPq/1wDYi
	 NGKyeTXjHOnz5O6sFstoSGm8mhPSWJsMxj2tyimdgikOVlQ0nGE/FkwSAaYTMfSssF
	 cck2TmdblxK9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7D67586932;
	Thu,  3 Dec 2026 05:16:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DE779109
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 05:16:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C4CF840A55
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 05:16:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DDXJE_w4YdLq for <buildroot@buildroot.org>;
 Thu,  3 Dec 2026 05:16:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D077A40A58
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::229"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::229; helo=mail-oi1-x229.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=B2QlCjrd
Received: from mail-oi1-x229.google.com (mail-oi1-x229.google.com
 [IPv6:2607:f8b0:4864:20::229])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D077A40A58
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 05:16:52 +0000 (UTC)
Received: by mail-oi1-x229.google.com with SMTP id
 5614622812f47-4f14642adb4so8434690b6e.1
 for <buildroot@buildroot.org>; Wed, 02 Dec 2026 21:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275011; x=1796879811; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UdCxFu8XLSm3XOi/JMo8CjNR6lKthlCOsVCBOGOgEy8=;
 b=B2QlCjrdSXrREpR7Ed44eRJa/qVVQeoeygGW0Z5y9L+bkYcW422MjWWMXZlQzroOke
 Cotmm+eGuYAx+pe4piYfbIq7yklgX0tipn1PjRirtudc/3oUw6LszVIhBObE+BuYcJli
 6+IVBV9PKppy3UQADWOjGlBZilbufl60AV4WuqP7m7XeYpax9csxzMuULCMfkue1Dgu0
 +JdmfQhflskfg5TjniBK0fWIsNo7IuieejyRzWK9lyqIRRboOYmDWKfMDCxQfVX9PKNf
 PEVNlRRgoggyl6ECnbAFmpj9WVLakCLyWV/IMrSqBVh5uUTb0r4tg/7UxlgWq4oaHLYR
 EPAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275011; x=1796879811;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UdCxFu8XLSm3XOi/JMo8CjNR6lKthlCOsVCBOGOgEy8=;
 b=0u40mtTCCXAOi6nYr7zkHvtc6cGig1Pg0NaCsVLwnlzlIE4RRBHODLnD8yHpiNaqcS
 7qkhp2f0Qf7B2NYSTtfHZ4d4keq4L5sEPmxBl/k1I4abAWaOMtkRnDt2BaXjFZAzdfM0
 5kn2jdReJ0HZz/7qAWp1wynim2lQc30m4XdBB9NFWE8Joyt4Tgj1Z52Yh00RnQOGidni
 TcO1hzWc+l3eEoa8brYvEVUsurLtg65dGxjy1LQMdikQBR9arwvl7g2+PU82H70Wko1g
 MzWWoVcjbNS0KS4RJd5Lcql16zt3Mp0d5s8NVWvPIFD69fFJrbzib6RZBb/PzSh8OWen
 +SYg==
X-Gm-Message-State: APuU4Z9ofbLSeAf7t+YvNxWUhJHkVBPoCQvR7bemj5FOhzlonn6AqqxE
 lDvFtxosN1Kwe6qF05NrDIi0vQTxgzETPV2jBHUCVXyEdiH9gbeiubXCpLgacmy4
X-Gm-Gg: AZFdTZdq5/wh830UeekHbNz88uifMFgUMcw08CIcEV7c6Dk4T8qcwrU1qkipkVXY3Yj
 7ghwfFgbXfu8tCnB0aiaM5Gusj3u7v14Qe8sJK7oGUmJ2CXt+XMzO6L4cxidm4HvFNxhvNV+nBX
 SVvsUvc7V+vk0Iy/aboPzcTYym6zz/D2SpyPr4kO4eH6ylDmK8dSwWcWs/bi20Sn0oFlmlOME7a
 ctKreiOmY6W7BvDDDW4FIWQGLZCNsWe5PCFflsdj95WtgZKfK6fJ/3UAyxDgw+HmjNZO29BXXP4
 m+paX2V3IAj/+BfIjRHSeiTDisZwHmaWer4PsMzcNyT5vu1FiIBmfbW+dUxzJXknCHwG4M1FzLd
 MKLFSsgpn8mpWZv3jJi1jgNv0774BSnQ5D3W4RgLRIJqPd7sitx5Ho5za056PjEBobdBFbvPLfc
 FIDAB+VCuwuiBi0F4pMF94NZLsZlLy41JK1NkD1Wmo6mbtYTJOYsuXnhkPbgjQs+95Mn64wA8Z0
 UnOhQF9fknoYBznVcmKzxc5pfnGJ4L75Fyt+/J7rizgygY9lDL4yqcRtLsLrumZqtTvTuncFe1A
 IeRW5uAJ4TqJDR9AXn3IWY+UIG6ZFLNUq3CzhaZuW/w1rmE7p0BYA0kq+mr+VY7c5ZksOLLzvc4
 FokqtDc48qUyY066lxlBTkZ/gJaF2d3BOxIG+AaOcbWe1ol6sonNgIGPI0fq+bdE821noN8GvZt
 s0RJmKIYTmgzIQySiuJmeagcuvLtDuzp5fUYy/V5dib8i/nCPDqRtvcCLCLxjo0SZnJNRpTAfMJ
 Oc=
X-Received: by 2002:a05:6808:c1d3:b0:572:f8ec:5334 with SMTP id
 5614622812f47-57a0bea7621mr40786168b6e.50.1796275011432; 
 Wed, 02 Dec 2026 21:16:51 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc60891cf6sm40278393fac.13.2026.12.02.21.16.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:16:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Wed,  2 Dec 2026 22:16:41 -0700
Message-ID: <20261203051641.2638676-2-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203051641.2638676-1-james.hilliard1@gmail.com>
References: <20261203051641.2638676-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 2/2] package/python-charset-normalizer: bump
 to version 3.5.3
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The relaxed setuptools upper bound now includes the version in
Buildroot, so the build dependency check no longer needs to be
disabled.

Disable PGO for the target build. The training step uses the host
Python to import the instrumented target extensions. When building for
x86_64 musl on an x86_64 glibc host, it imports the Python fallback
instead and aborts the build.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes v1 -> v2:
  - Split the unicodedata dependency fix into a separate patch.
  - Disable PGO for the target build (Marcus Hoffmann).
---
 .../python-charset-normalizer.hash                     |  4 ++--
 .../python-charset-normalizer.mk                       | 10 +++++-----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/package/python-charset-normalizer/python-charset-normalizer.hash b/package/python-charset-normalizer/python-charset-normalizer.hash
index 1257de8cfb..89c16b906c 100644
--- a/package/python-charset-normalizer/python-charset-normalizer.hash
+++ b/package/python-charset-normalizer/python-charset-normalizer.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/charset-normalizer/json
-md5  0fd59692f546c0f8318af1728a12627f  charset_normalizer-3.5.2.tar.gz
-sha256  39de2a259fc954455c57274dc94c79d5842774e1247a016aff30bc0efed0f4ef  charset_normalizer-3.5.2.tar.gz
+md5  26b8d1659b28517350f0ca692d5e32d2  charset_normalizer-3.5.3.tar.gz
+sha256  a250888753faa289e2997962fbb17c4960cbdb58575533ca6fceee68c224bdff  charset_normalizer-3.5.3.tar.gz
 # Locally computed sha256 checksums
 sha256  6d0d41bfe170ac6c7dc248c9a63e254d0fb45a60d50a8257d0af92c6e249b887  LICENSE
diff --git a/package/python-charset-normalizer/python-charset-normalizer.mk b/package/python-charset-normalizer/python-charset-normalizer.mk
index 630db33043..f7863d0cde 100644
--- a/package/python-charset-normalizer/python-charset-normalizer.mk
+++ b/package/python-charset-normalizer/python-charset-normalizer.mk
@@ -4,16 +4,16 @@
 #
 ################################################################################
 
-PYTHON_CHARSET_NORMALIZER_VERSION = 3.5.2
+PYTHON_CHARSET_NORMALIZER_VERSION = 3.5.3
 PYTHON_CHARSET_NORMALIZER_SOURCE = charset_normalizer-$(PYTHON_CHARSET_NORMALIZER_VERSION).tar.gz
-PYTHON_CHARSET_NORMALIZER_SITE = https://files.pythonhosted.org/packages/33/1c/f41d4e74c28ab327ff3acd36053f7ea506c55872d7a90b0fa71aa3ab0c89
+PYTHON_CHARSET_NORMALIZER_SITE = https://files.pythonhosted.org/packages/c2/c3/cae6d3bdefd96a941ffc247c714ac4babc488a69012e11c058f6c17c6c47
 PYTHON_CHARSET_NORMALIZER_SETUP_TYPE = setuptools
 PYTHON_CHARSET_NORMALIZER_LICENSE = MIT
 PYTHON_CHARSET_NORMALIZER_LICENSE_FILES = LICENSE
 PYTHON_CHARSET_NORMALIZER_DEPENDENCIES = host-python-cython
-PYTHON_CHARSET_NORMALIZER_ENV = CHARSET_NORMALIZER_USE_CYTHON=1
-# as of 3.5.2 pyproject.toml bans setuptools >=84.1
-PYTHON_CHARSET_NORMALIZER_BUILD_OPTS = --skip-dependency-check
+PYTHON_CHARSET_NORMALIZER_ENV = \
+	CHARSET_NORMALIZER_USE_CYTHON=1 \
+	CHARSET_NORMALIZER_USE_PGO=0
 
 $(eval $(python-package))
 $(eval $(host-python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
