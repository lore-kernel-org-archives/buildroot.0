Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3230606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PmDVBSB9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyOH533L
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A3A598105B;
	Tue,  1 Dec 2026 02:02:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N9-z4syQYL13; Tue,  1 Dec 2026 02:02:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CD19D80FBA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090537;
	b=hHViZdZ6ESk124nXHBKhjLsrAx894h33cmnfMZuegTaTaTnpjKyw1+cQQl8Aej2FxMqe
	 3iGreK0Qb0r0LDfjQRE3kIRzhgi3KqhEilriUOKz3qtiAZaVXAr94pBcrmcB7+HO9xhFx
	 jjKjR++zWL1QWJxoobG5Ka8be6bBR/8VPTNny7pzx1EWkcUkiYJEh0rQkABYTNWw1ICye
	 s5MulzmINp8ajfuAzYXMy72mGa1n9J76hHIZE95bEbQhpzrs8W4OEjL0Ypy01VYc05+xq
	 xyUBBd9rFBi3xDvGTxrX8jN+cn5vvSkt1IZNPxoYvnG9RfiCnbpA1IXjqMu7Klm48ZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090537;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=4T0umEoO5w7K4GRrQhYD/jyIV7hH7v7LbRmpaNCq2/M=;
	b=C9/omTEIpwrBb+lHpRSZJmr/ZbZnkFVR+OwIVKPy+vlVeQhLR6SgfbvkVaBIas3gXqV4
	 7etZD9dB8JXMfWAJXvnxXELxhvJIlydNA5M40315pfUyzYWUYAiNErTHPHd8fFSeo3810
	 tpfDoFWzbRKPKj2h0jM9lUHsgT3sxFatrktpo7+00txhssl0CxjTmAOrZCc8S01kqYwv+
	 2uqI6oA+YU1OgYAFxEh1HPyWsmPbjIG00c72twTaIriRkd+yuMzJZ5ZiYom8xSKog4Kc3
	 0p/fW5SGue4f8mpPUlMfWviBnge5kg6z+QczFx3VXbsOaAcNSZ4fan2HGbClW3uWo3Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090537;
	bh=4T0umEoO5w7K4GRrQhYD/jyIV7hH7v7LbRmpaNCq2/M=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=PmDVBSB98pLpcsJaIciDF7nqUcuG4E0AEE2BTgg46VAzk4KsDEX9noF4MTTXTnhPN
	 EOO8hvABm/rHbyy4YktxXb97pjXOealFIkMcnH214s2QL/2cpLxnBTlX/KZM82HRul
	 GE/gK4XpWk8HoqUNZoi17wP7PSvBML9Zf9CHiYwK4jlJqfLyivHqh9QgzLBJVz34dH
	 nnRN4R7ldlkjOFY6em3RDWWUDhXNFKKHJBcrD+P9dU6bxcunXqztnin3cuMGBw5u6C
	 tYMB5MYymtI/MFqxEzIBkQxkFZ2yqkN9p7phUcnshgiJVbLiAweRkFipI2abFVLSxu
	 BNlKoKgv8H0AA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CD19D80FBA;
	Tue,  1 Dec 2026 02:02:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E69ED325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CC14640122
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jMxbICH67g1t for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DD1FB40079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2e; helo=mail-oo1-xc2e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=WyOH533L
Received: from mail-oo1-xc2e.google.com (mail-oo1-xc2e.google.com
 [IPv6:2607:f8b0:4864:20::c2e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DD1FB40079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:10 +0000 (UTC)
Received: by mail-oo1-xc2e.google.com with SMTP id
 006d021491bc7-71b45386310so5403411eaf.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090529; x=1796695329; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tkAE+8TS9NGMrMDpuL1v3P/ciwGJRZZcYS/W4M/70/c=;
 b=WyOH533L2FiyxLN4MrVCCEaoYUECEu68MnDvjd3lj/QolxTrEwH74/HzL/AMrssEyg
 JaJxWjMTP9aMb35ZQe1qkH6MrZ0wAMWbwBjpV5uzZ7hagtWxnqqz18VC8KfZFhyVS0tt
 HdnVb3CQYtTs9k1nJu7P31SAZNtaLaQmIiFxzw/XxfQ2myf7/C3G3NemY56ExDxbmtmD
 cCnmVzFVggfWZ7D1ljIyfNIV0/lLUeP++yjppi002EyBPtzfViAQOi4iseoAD/aKafYR
 tKK0hZQd1I+6FeyMMKUhdPcmyi4sQuzs6ZvTi5A08FFH/NAeuTI5k0AW51o+dBnjZFfu
 nBuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090529; x=1796695329;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tkAE+8TS9NGMrMDpuL1v3P/ciwGJRZZcYS/W4M/70/c=;
 b=DQMqxCI8NCjMMmAZnk7Y03w5fhmdCx1WZ/Lqzs23+Uxe1mbJYocBrXAEZDb3WcarDe
 SrNW9GfOs3aivwZ4sUyyisl4CH1vcONQIS5z7HD0avUL0H11ouW+CMAhtc+8eY1O1HmE
 xcZoEYE9Ps4k+gJgqSKM6MrHI5Q8y7xo4tD/uaPkEluVBQSUAgD3fyzZnYtB3LNNslHI
 WFgnLNrrFSqjRmXut8QGer5lKAuuU9jMXQEYbElX29Uz3zfZLw0MzuCug855FJY9VdlV
 oYtYY+f0ZidW8hn5R4vJCAEKEk1AMx0OMnJ8nyNv2UBoEXsHTo4BMLYLJUaVJCUQHTQd
 UIiw==
X-Gm-Message-State: APuU4Z/NbJ2lvYrHBhvH8fwaBNyoKcXmot2HJmiXI1fGn1DRQ9lnvDuO
 QF+4GRu4UA0QfiZOFViyCP2mVYLAajjRqhBBhAoYNe6lt+XTXRH2W52LASe0F4JtF3M=
X-Gm-Gg: AZFdTZdUY/jERQnvjIGWOYC/wD/DmtORgHEf8OmUIHpc7kdQiPfVy5ZkauYGXwHMS2W
 rPtKvrZnYqaxS8A1+GiHA8w4hw6tQj95ljEtDGG/iO0n7wmw1X4DgO32g75NvKKjxXOFkeesi/8
 NGU1HxHN3BIgvMxwc3saLGsOCQG2F/1fbg+NvWtLOhxVi6zOB6NB8liHp110uGFZj81MXQwPYXt
 hMY062+/5svkBYQt8qiugi7Q4khys8hs/Nw2qrJageOROAyNItqUlJVZCKa2V7RVTZnqIZfEW8Y
 RbuhbwsC30bQUdprYTRN7z4cNX6WnD41l3iJ+RRWeXJIApElkc4jkiii1HvfaHqXzxk7r2+Xyjl
 eLoMbMW5q3EDpPiSoIpWklz5ym8NBIkaWiDmPLda6dTsklN0EKQSz/mOLdL5MXPA8hCUngzR8hY
 qkYEfSYbgaXvOgGcrNzD5TdLRxhP142NrIhysho2GFbp4VaBsXlpW3x7ouh8pzWTgXyNwtpYlhb
 fcnIeV799xT2LrcPOL/aBZpirDi+wd+Q3e+trKgec8u7BMrjGW6gXxeX4R07rCN0cdsFIXWP8lC
 1z6A6FROek8kpN4KXhWMlDvPt/NbKB4x00Ll+77iHyBcI1tIVYrMnhtrcGMNA5Q4D/fMGJQ0H5G
 yHEicUeP/iCqVDzB2bQwIGKBmVHDgvOlqGrtRZGvztf0KJ0yZCVBlgl9Q/ZbfjJUDr76ehmJW9D
 Zrbiwi6vvYgY6HBarBd+4mvymn7VsTyxCfeoeBXaX/3qJrI6r9qP7fjkeXPbApTr2lYOElZgRPb
 E99
X-Received: by 2002:a05:6809:18:10b0:57a:5851:f586 with SMTP id
 5614622812f47-57a5851f5b7mr22202876b6e.49.1796090529244; 
 Mon, 30 Nov 2026 18:02:09 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:57 -0700
Message-ID: <20261201020116.1873731-32-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-multipart: bump to version 0.0.34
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
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-multipart/python-multipart.hash | 4 ++--
 package/python-multipart/python-multipart.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-multipart/python-multipart.hash b/package/python-multipart/python-multipart.hash
index e3f0b30957..f4647319b9 100644
--- a/package/python-multipart/python-multipart.hash
+++ b/package/python-multipart/python-multipart.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/python_multipart/json
-md5  c0154f3239d972a7c6a0db9d89593f0c  python_multipart-0.0.33.tar.gz
-sha256  b8112424a6abd162ec08d390565dd113ad699f2fe6fef3c987b8bbcbfe9e390d  python_multipart-0.0.33.tar.gz
+md5  963ca89b1cbe155469fa6fa93f9b951b  python_multipart-0.0.34.tar.gz
+sha256  b998ae90ca6e1e363261ce2e0e230281b8af53867b757970abd69ee9edcd843a  python_multipart-0.0.34.tar.gz
 # Locally computed sha256 checksums
 sha256  cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30  LICENSE.txt
diff --git a/package/python-multipart/python-multipart.mk b/package/python-multipart/python-multipart.mk
index d944bf767d..008ce803b8 100644
--- a/package/python-multipart/python-multipart.mk
+++ b/package/python-multipart/python-multipart.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_MULTIPART_VERSION = 0.0.33
+PYTHON_MULTIPART_VERSION = 0.0.34
 PYTHON_MULTIPART_SOURCE = python_multipart-$(PYTHON_MULTIPART_VERSION).tar.gz
-PYTHON_MULTIPART_SITE = https://files.pythonhosted.org/packages/9f/b7/15b905f6142a9a8a68f66900788da1a32e4d4254452783b37ad1eccb0506
+PYTHON_MULTIPART_SITE = https://files.pythonhosted.org/packages/7e/c0/c753d487a83d873f6946cee6cbc26cea3fe59a476ad0de99a14938a2fbd8
 PYTHON_MULTIPART_SETUP_TYPE = hatch
 PYTHON_MULTIPART_LICENSE = Apache-2.0
 PYTHON_MULTIPART_LICENSE_FILES = LICENSE.txt
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
