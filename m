Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80AC5606A32D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=i8QUy1sz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vNlByAek
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 50B1540DF8;
	Thu, 10 Dec 2026 22:39:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0IE2WjhtdjAg; Thu, 10 Dec 2026 22:39:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6818040DE1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942364;
	b=CXWdJm5s/HuNEdXOjPls+k6wAzrFTwyxd5OnvoXytntzFISMiMWs6KPAll0bEhLcOUCD
	 H1M4uBTVwPdfVCskhE8L3gHivjZEMUfChiPciIzTECr+FM5mI0+txI8/gQf73yhoGDsCW
	 AKJuzVnUGc2gW9Kz+DgUyEx+32Mt1mii88NJWPZwQdy1sbOei8jfgCLUlWZMy7hWGUst5
	 p1Lnf6j/Uw3/DT8Qr3hVYy63EbSA+bnQtuvalZ3MAPqRUKhK6aM3mWe2TwvK/RJAsW+jh
	 sgxrlnOK7YEc3oshnY1crTmHYDA9xdHGorT7UtumfEW4IwRsVG6hXWi53pzGlOjk2Lw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942364;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=U+OVK5ZsGU5Z50KMas5IupUdaV/cUpn6vV2fO7f1IwU=;
	b=LGM6QQJ68hY20YQz6AwGM5JWhIyNrFt73toiCm+eBPxhQsZVfVBjavpY8ang1oG1pkd6
	 gBM/4j4Y7CSmrKjhfgIfv7xe8q9Pw5qFaopQmrO9NAjC0kxVdHWqbFZ4FXdw3eFfwRD+7
	 /iNK98YN5Y2Dl0aReO7fPp8MD/NetRV5wuLGCgvLHLoyEp2GN7OBrZOiOF8mPab+MCJSl
	 sb+IqqcT6mAdV4pgTZvSuORWIk6nLsiiLH2n5vz7ay8+uy4GFWJqTnM7BxxtWM67JIkkd
	 UXihpi12jdqCcaCl6YkdNQVrlyulBGpBTUT2fPxl/vf82j9FcszWdu4oRZMDL9LdEcA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942364;
	bh=U+OVK5ZsGU5Z50KMas5IupUdaV/cUpn6vV2fO7f1IwU=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=i8QUy1szDvuboKNBqA3isEGW9x2/YSLTFL7Y01TIsJfyLyMJfhFoRjkHPLx+Nhxuk
	 ejFw8SuA1ykeZ+YwFyYqkwnhlgkrvb4ijMeYWNCqgPfHfw+FxYIChqMPrBBI2FzLDT
	 LG6u6FTKo9ZFzzPLtayIo6i9/H9oFIrFFnE1v83Y1xQ5Bht5jjXY9AHNUIcMcVjCVA
	 9eXNqm80ZbOmZO6CrmZj11fx7ltL5yYFJFxqDScyeR6gntp5wLRxF+81Puhw8R2og5
	 91SL+dbrt+4XeSVQRd6FH/+KJ55y1HWWpfd5s++DIKnhQDapQ3x+vo9PoujdCIuLo9
	 EqDdKpDjF/B6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6818040DE1;
	Thu, 10 Dec 2026 22:39:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 18436D3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F2F1E40664
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BE8gGNe4tzTs for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 067F440658
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32d; helo=mail-ot1-x32d.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=vNlByAek
Received: from mail-ot1-x32d.google.com (mail-ot1-x32d.google.com
 [IPv6:2607:f8b0:4864:20::32d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 067F440658
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:16 +0000 (UTC)
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-862aca1ed4dso151354a34.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942356; x=1797547156; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pALflnS+TcquyseYvgqJfl2AbIGJueDSAviCUn/gdCU=;
 b=vNlByAekWbWEMp/vr0o4ZD3pVZyLqMuxqS8lx/l3P/8cyaeQAT5HMRZ81y2AKC9J3A
 rPZGIrUUTWgfuy0eCHds++8C6oR2+O3Jokw2kRPSvjU+X3zFjM3xKEtAHjjh6jaydOhg
 YYgJwnvE21Lrxo8mOZjP5NIemVYT7faFtBogN3su73gqCtnzvfVNX0Opdlz96SFMUgnX
 Rac8wfZAUW/sPl/OKQjmI2iMhR6Mq5lnIlRetXxvcY1V63/a7CxIvpQOE2PhYhsxUfTV
 3ojseDKU7gaGZf1JkONCARlGeib0BVEYLPjnRmlaPbOrFMZ/mps2Pg7AQdCx73wu9qNS
 M7aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942356; x=1797547156;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pALflnS+TcquyseYvgqJfl2AbIGJueDSAviCUn/gdCU=;
 b=yCA3D0mnXAPmqhGYtPOr30Wdf/zIcXePQ243Rlo9eMkXqIcWHlFMwCl0tYj9Uo5pWI
 /7ciqtqM4d9m/iUm7FX5vYx/4IsAgrviGl153lImOWDq7LLe0crGwKIY2DLfS9YKiI2y
 qag85FaluFnZV3ozgALCDL5mIBl30/eDHb5fOtffFiHzQxYcGoqhawGmdfVG/UqH+uxg
 KZKw7+3PYKO53ubuo0v9vAjqg5pk7BErleyWEHsFVlXii9zZtGnMtLv9ATowJEd7F0Il
 XZpEniPIv3rqR1pcLYlBwzsGdrm6FP+Kirg9RgOw0FF9T0FY5JhyyqITncOgXymWyQGk
 TiTw==
X-Gm-Message-State: APuU4Z/RDudXWjuGsWMz9STAHuoHK7tGRxmW/MQiVdQgq0auAoRSnuK2
 p8s5045g0ZTvkGoC2OEr1cnxzvDAaT9cGTUANlUrcgt2SR3G/Imfed4o+XwsWX3b15c=
X-Gm-Gg: AZFdTZdsg86JEk+U13l7C4LeoTtBXYbJ8hmX1JARYXcXZQR6jSC7geqXssE9/F4Xuhf
 /Z2xIjphlX26H0aTvqUuJAZ1grGBPfZl97hqlc7+BZGSJkvd5tr8ibwVvADvwXtS2gA18gOBS5g
 pHGUhZzb2tnnJe0k2L/0v8exg1XfYUR2LDFKVM6HYc9XycxtWmBp5nN1OekoQU7KhdUZQmWhzBK
 Tcntc0ODa1PKTRWQNBV5BDUpnusVCeQarwtrz5XQ+a2NDRpYgLlwEELgFIbbONG6RxcdXm1x/2h
 zRI0btgGHODJjfWouisnBlgtfD3l74uQnB9jBZhrC01fWHMXdcwOAJar5CyPK+w9m+VQKW+uBqN
 dvUGjcM9auPH0iKzE9Bx25EpcNHiWyXuaOoo0jBY+IL3Mc3454GX1aY/huICkfnKYlDfZdDoyA/
 j+R4pxs4q4JXY9ocleUu5N3MZy1hgK/3IJ1gJpH3jAu1QxyvAoPwCBK/JHSGr/ZN2FMyQ5+8R39
 CG2nWG8iAY2Q433SvZEXZBqF7O7UXsBHEnWeVqOKCuQSp0jnKL8eL3SVUXN0o8nPSlJfGGnbA65
 DA2Lj9FsqxdH79Piu7/V1Z4Ryj4d2NCsOaFGfXU5hO9uAWZsQru8ZM2MaTHXQCkDFYH/gpzTb8a
 gLPq2ztmxC4Kl64+LPZm9hjA1zHR77weSKI7WBY2EddcHqwCajOhgJ/xOWtYTeZ+Ws1gqpaNT+N
 jFAezlnDK7iG2ZtlFYnWUIePV/toG+ILS078s7m9Qfy5tfM93hayM0bzSmbyfolwRCd5Iod2FJe
 AR4UVq3H3huBOe6zgncFSkh
X-Received: by 2002:a05:6830:680f:b0:861:5c3d:4a97 with SMTP id
 46e09a7af769-8645bfd9e18mr1218462a34.19.1796942355893; 
 Thu, 10 Dec 2026 14:39:15 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:37 -0700
Message-ID: <20261210223840.3536640-23-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-pydantic-settings: bump to
 version 2.16.4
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
 Manuel Diener <manuel.diener@oss.othermo.de>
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
 .../python-pydantic-settings/python-pydantic-settings.hash    | 4 ++--
 package/python-pydantic-settings/python-pydantic-settings.mk  | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-pydantic-settings/python-pydantic-settings.hash b/package/python-pydantic-settings/python-pydantic-settings.hash
index 0f871baeca..38430a149f 100644
--- a/package/python-pydantic-settings/python-pydantic-settings.hash
+++ b/package/python-pydantic-settings/python-pydantic-settings.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/pydantic-settings/json
-md5  5639dbb6273430e5751daaf95e7aa970  pydantic_settings-2.16.3.tar.gz
-sha256  10e36f616623ebb586c05ca3d3cd22927146869db413d4f14c20c514442a1337  pydantic_settings-2.16.3.tar.gz
+md5  592ea3b85bd77db9a7f91c8b0999e415  pydantic_settings-2.16.4.tar.gz
+sha256  673acf91cd87e608bdebb9fe45796ba643714357299f9484642d5601b145b508  pydantic_settings-2.16.4.tar.gz
 # Locally computed sha256 checksums
 sha256  eb355a753e020346d33d83bf9769135b89fc610568ac531a01c295bcee7fd998  LICENSE
diff --git a/package/python-pydantic-settings/python-pydantic-settings.mk b/package/python-pydantic-settings/python-pydantic-settings.mk
index 566356249b..161d1d3b69 100644
--- a/package/python-pydantic-settings/python-pydantic-settings.mk
+++ b/package/python-pydantic-settings/python-pydantic-settings.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_PYDANTIC_SETTINGS_VERSION = 2.16.3
+PYTHON_PYDANTIC_SETTINGS_VERSION = 2.16.4
 PYTHON_PYDANTIC_SETTINGS_SOURCE = pydantic_settings-$(PYTHON_PYDANTIC_SETTINGS_VERSION).tar.gz
-PYTHON_PYDANTIC_SETTINGS_SITE = https://files.pythonhosted.org/packages/59/28/227c843eedd29bd78e132e5aafa420d83154b10465c312f9c21ff2eaf77d
+PYTHON_PYDANTIC_SETTINGS_SITE = https://files.pythonhosted.org/packages/5b/4f/bc9ffaa137ad0f0b0391632531e089cb0a6cfc879d7ef3185cfc00af60ab
 PYTHON_PYDANTIC_SETTINGS_SETUP_TYPE = hatch
 PYTHON_PYDANTIC_SETTINGS_LICENSE = MIT
 PYTHON_PYDANTIC_SETTINGS_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
