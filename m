Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93CD8606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=G+tr+Ewx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oDIULDMI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6F9C040DBB;
	Thu, 10 Dec 2026 22:39:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vaXQUhDJveNf; Thu, 10 Dec 2026 22:39:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 82A8540DAC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942354;
	b=JpN1k6x9nGvDzVSgqWauTSJyjW4HRxkkI5PAVRSUtnTmmLLApsM4PTJ7rQV6Zbv3TZkB
	 1UaJ994pjIGtcnwDAgARYB2C+kFj4eo0KCAWS0nBcH8PzCjzEmwWwHfrNZigpSTDYB+ki
	 cMn5xu6htIfMXLAcRy73Sy6LRSpj5u2dCVuvvyVzVdOq5cL5w6bndlvqEOD7m4oC49ekk
	 g7f6Z7ZswAsLMc9KAzjla8hsVXBi7Es+JA0RJt/hZxRO4z4PdQMy7iBZFAlEMejyW1BRy
	 RoHUnTBIZa/uGB3+tmfgSJoPSuq88wNZXpUabGSv7ni6NG1W9SOBvMgipYveBtyiLzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942354;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=QJkXRqsPLX2EDOtwFgRC1wCzFjiHWqoQLr31NPG2DIA=;
	b=k6iFTCAyTy9FS4wiOmE6Lw2gw+A2UluurtjHYKhKxKD1ZkLHiDCuUkhI5OSw18sif1Dt
	 sb/9k/Ar8XkKMeTBW32yZESun7nbn/C/3sadOa3bCCvXleCVu9xPlIMNEA8Njk6be6a8q
	 K4isxlf6ahzxjmfk/wUeRVifJkXYBkuAjNUGjt7z2fW4YAlFeWhfGke+/V4OpeQHW40q1
	 BD0im9D6ePgrEjdfNSeUpmRhkOsRBvq7ti+PESLRkQ6p9KVHCOTesuZY43aCmADeGtDPl
	 krYB6k/pYvjeqi6CAjVGHVh/Db7qVMIT3YwnQ9vrdXh8eJM1+UjzKL/eZjjcUb0eMTg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942354;
	bh=QJkXRqsPLX2EDOtwFgRC1wCzFjiHWqoQLr31NPG2DIA=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=G+tr+EwxcrqkM5zvKLKG8xYQ3ACPUi/OlBBWMDrCjeoCXacsf06isio2kCe6vMnqb
	 nH1Cnqbkm9VBfQVJEv7G5+f5tmzRNa/AjlDTmnOfmI/ETtDXc6snmZnIIRbmPXFfCN
	 L6DusSe9VgYLWWtBgFkPwrTpOn+t79X3Tej6jFIlDe4gnpKHHtcDKnWw4at7FXQbZ7
	 B0cUQjZEIAkTMbzx2UXYuL1RiKFQ4sV5KC5XC8Rs+iQ6DuBQYc+UNO+V7e65UJxTj8
	 8yjL//KdnOHPJLK8BNQSqd42LkXW8ph8bEfzCWkDnM+/kEJjztlC4k52xtItDCapwn
	 MgQfA7+h8L+2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 82A8540DAC;
	Thu, 10 Dec 2026 22:39:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C2642D3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A857240664
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7CpaBHgawcNm for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BE9FB40149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::332; helo=mail-ot1-x332.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=oDIULDMI
Received: from mail-ot1-x332.google.com (mail-ot1-x332.google.com
 [IPv6:2607:f8b0:4864:20::332])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BE9FB40149
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:07 +0000 (UTC)
Received: by mail-ot1-x332.google.com with SMTP id
 46e09a7af769-847ac7ccd85so30300a34.3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942346; x=1797547146; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YeK85LLm2eadmj/52fzby1mkrDWK924yFtrXYVlc854=;
 b=oDIULDMI3+1ev3L5JgmrjW4oMP2J/z3aciDcPveWJ7JC0elyqoZdT4+Scb/sw2EalF
 6F0O4semzUNZHstlSIZ8Rnfinxne9lYJmVNi3UrkPQP+O4wJoK2+sa3uMGtMdPW7uWx0
 4GXWNH6Om3w4onGjYqxkb6Benla5mS4l72Hn+DWrNjIouC96Wm87+7NUteypBdgdEMwT
 fejbRXy89toaYmY9xIpkx4x/JtAhmQvoIHyPDeiwJiXLs8ETUXyJ6wMRBNn9RKGvbdoz
 khTM5CsmqnzN8xA3sr/0JcJ74ctt1BZu8r57x1LS9e2NYGBp0zxXk5GDlXyxHB+QeVDU
 gZ3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942346; x=1797547146;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YeK85LLm2eadmj/52fzby1mkrDWK924yFtrXYVlc854=;
 b=TzR4dWkz3bBtN1pfl6jm6Ch+ABxu2+whfbSrSAT8FgmQcQNtkNgas9yCttDRHyhTY0
 XrA2/q8XJ67busjwy/d4yd2653SxRZCMuTj+zXDSDiBjkaipn6AkLj/xfruvpGwMWajD
 5hBOnQvLMPZgnOOuW0sU8SSVRQXhhES16Ho/DQSmm7ulY/jpNl24nKxlg6UbJ84+tGXi
 hKPP/3UY2wsw5n6FGPIHvp625L9MV+nF4L8jggzVTlqMASrI9N8nQ5MNJDWX0aU9Q9mO
 jXUgnPVXq8Sc8VTrQkVtKv5GBguRSzGbcBEqW+E6JKaUjEx+POWdtD9DJH0IzPmcN/qB
 yWrQ==
X-Gm-Message-State: APuU4Z/LgiaC6QnVvK+Je3sQCxQ06EoylOSWHnCWCZkJVREOmMVJSucF
 ex/fInxLSMuDoGofxluaXtP7eF3QyW7DxEnj0cMeS/WuUgEmwimBQNb+x58zUSEwe58=
X-Gm-Gg: AZFdTZdcV3DO9URBHDTjvr0/yvIYkSiw64+X2NgVHt0GLSeZxHrPqkq1jFY2QEV4Y2t
 JWXd/JVE2CicTh1jGXrRVQsU+EE/v92djNldw75E4jnrq8JaUAUfr9h3IcN1m4pIG1ZWgdi8StZ
 qEBgyxYg1IeSx/Lgqc6FbME33lVIs5jPiooQJcBM+BUzPZYtjg6ZYDLIm/wdjhtcFiETXixbzTM
 ckeSKgvY2T/oDI3ge+1lloyHQ34wtPrqX9ttrfeLOqTtsF+ZRV7nPsHgVOQM1BoPAjRWrDf5Pbj
 PI8+H+CEuO5sqS1dUJvslppNunW3KJzDaSCgd091wiyY0Vve09uXWlIzd+gtNH8K271HUzuq36+
 iQlQkwvmrbeRv3IVV0zwlOsJejr1wo1UGzI6fwAZHfXsyRuSxsHpOQdVZ2w1jPv0sWtYYyGIeou
 DfzZNBPoOBVh5ZLEvp01X+ajDAh7V65jM1dI8oMo/3qe69kRg0zhorKZ51qHqW50Pcdi6ZTdTTD
 p7h8Xq02daqX5LSaewpl6Qbci6kDs1149W6lUfdOiUzFQm05xOhCCr5q1eKOSJUfpPzWn/V5g9i
 SykXMTNJhbXQ4FmTt25Cw9i1zo/4glHxzld3C3fkk9Y6SpWWjzBVXcLj7q8v4Do8Tcj8amvy6nA
 UXU5x8yjLdM5z1uqcerKg9tTlDH1WbhTauJ0jwh4DvfbQDX4pKZY8/qNoMqNGqOWth6JRGQ3ajT
 I8r4MhJkDxQ0dHICrOh7xkQ4j3eV42jIV3yEgdX9fxXoKYiWzcRgbXjqbyCZH8/m8GTLuRH5Xxf
 c51B78YSSmQWB9l7jTsoOme
X-Received: by 2002:a05:6830:34aa:b0:862:c685:84bf with SMTP id
 46e09a7af769-8645be00bffmr1235164a34.4.1796942346594; 
 Thu, 10 Dec 2026 14:39:06 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:31 -0700
Message-ID: <20261210223840.3536640-17-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-markdown2: bump to version 2.5.6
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
 package/python-markdown2/python-markdown2.hash | 4 ++--
 package/python-markdown2/python-markdown2.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-markdown2/python-markdown2.hash b/package/python-markdown2/python-markdown2.hash
index 76a77d97d0..1e028ef96e 100644
--- a/package/python-markdown2/python-markdown2.hash
+++ b/package/python-markdown2/python-markdown2.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/markdown2/json
-md5  81a628175ca4ec7ffb9428e0609d4fe3  markdown2-2.5.5.tar.gz
-sha256  001547e68f6e7fcf0f1cb83f7e82f48aa7d48b2c6a321f0cd20a853a8a2d1664  markdown2-2.5.5.tar.gz
+md5  8d02971d4482d72ce40fa0565f3cabed  markdown2-2.5.6.tar.gz
+sha256  44242359111d68fd6fc8bf9d04f4dc86f61937dcb70d248cd509228cb36e39bf  markdown2-2.5.6.tar.gz
 # Locally computed sha256 checksums
 sha256  f8c7c4d554409cf621b8d653dbfffb719745fd36f5c49b8305258649b403ef9c  LICENSE.txt
diff --git a/package/python-markdown2/python-markdown2.mk b/package/python-markdown2/python-markdown2.mk
index 1de824e57f..4183648c1f 100644
--- a/package/python-markdown2/python-markdown2.mk
+++ b/package/python-markdown2/python-markdown2.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_MARKDOWN2_VERSION = 2.5.5
+PYTHON_MARKDOWN2_VERSION = 2.5.6
 PYTHON_MARKDOWN2_SOURCE = markdown2-$(PYTHON_MARKDOWN2_VERSION).tar.gz
-PYTHON_MARKDOWN2_SITE = https://files.pythonhosted.org/packages/e4/ae/07d4a5fcaa5509221287d289323d75ac8eda5a5a4ac9de2accf7bbcc2b88
+PYTHON_MARKDOWN2_SITE = https://files.pythonhosted.org/packages/33/71/d9aa82acea3a2a36681aa1e0b5e50ffa66c2008465613c428a88d67b53d4
 PYTHON_MARKDOWN2_SETUP_TYPE = setuptools
 PYTHON_MARKDOWN2_LICENSE = MIT
 PYTHON_MARKDOWN2_LICENSE_FILES = LICENSE.txt
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
