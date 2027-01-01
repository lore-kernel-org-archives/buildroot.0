Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1885606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ErPCvB6K;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OcfO1G5S
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C4C71408A2;
	Fri,  1 Jan 2027 18:06:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gq8M6etIIjIB; Fri,  1 Jan 2027 18:06:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A51A840782
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798826777;
	b=J5IFCsF6hVTiho2n7fkDhQjHWODxy7Rct2L4JSeWISYe6RWJ5w76qxZRT0kRlwnmvt07
	 0Nnh7TMbbAJakzv3JbtXfWBSlMkzbZdufH8FLHDS1sSTMT1EKogo++yh0kus41bEm6MZL
	 aVGleBjd0SzrWBSc4SF42KREP9qB1rC4ksTvEJ/NiXnBf9It6kgGD35sfrXphsEbgc4Fr
	 cO5whOsdQL69Z6bc94jxf5l7FLhREnWJZokvTlVJAnh9379UkiyTQqWAWgW3ObIg0nAH9
	 FWBSsuScAvtfgYLzxZin1jz4El7vMZJYVC8NmgjnYpFWNwVBdn2cISDxu//cEW4qHsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798826777;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=5srrrwyhCVPStSKnDSeIEFVajgJrlCH+PO+7pKB3X4U=;
	b=PNcMGUUvtUSD7uNvC4nMIfPZgZbQJ2ZiiQspowxfYVdMHh2TX6Pc8XetYg43hH5lauyF
	 +NGoU5mg7sIy8O+rvIO6bSDBzx20WxuRZfljMQ8oQ175prScUMi8UVC2X9etW3gYgNLSM
	 E3fCbqE/3pKVM5BhwY0GFU/6Vb7vGFk4amtdka+pFkkkkJhcV/r2EZ3U6IF61ZWVOXgue
	 BpRZPv5XV9WGhu7Ehu66RLKWUqxWLQGpDz6F1sPNFzewEm+tiiPkk1IQr4yRFnQGHjYjK
	 +lTLKlG33BAgNRMHtRE9afCUC2+aV3UTNngrMKmalBvedDR0GQcz/7G4HP3VUE+9RYg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798826777;
	bh=5srrrwyhCVPStSKnDSeIEFVajgJrlCH+PO+7pKB3X4U=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=ErPCvB6Khe6S4nIr1oVM9ZjNOMNFWwtAE5f2Y00LZzAlrNBUHprhfgMUWzeA0zEGN
	 rfIQq8Nq1Pjn0AgmX0mKOajBKKW3Q1ib/hvzsfRs4QgtwL9s2WCGlrbM/w9Huf+7mu
	 bheI1EuDorG9Yn+wMeZFtHzUrD1XPbhV6a4GfKlhB8ccLPDedZj7nq9OVTgEg5v/s8
	 oz5MlRTuqkeJiPqI0U7q8odbeAmmasjLkmtfEB1etOVD/Axi5nvHloYIkN7MuBzXo6
	 D0NMNKy/Pmv+j0r7dM5UFmCPIxK79V5L6sLXOye3y2+Sir4oA/8ZFy2AmagLq1LY7/
	 nDT3w1ErJIPSA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A51A840782;
	Fri,  1 Jan 2027 18:06:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0A493106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DEAF4402CD
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8Xcd2-vg12yo for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:06:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org BB2FC40076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=OcfO1G5S
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BB2FC40076
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:09 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bf4602d727so16127665e9.0
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 10:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798826768; x=1799431568; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2/vEbu0JW4ApUlULD+OaRtZKpLvYWDthOSkP4cYBaRI=;
 b=OcfO1G5SKcsEy1yP5THKHjzsexWv/FfYzF1WgMMoRmQrvF7AXb3+WnvQuyNXMtfdX7
 sUqwd7mWTPd3NxFwgoV/pKTM142qWFKq7gnpKF8gRa+qWRyExV917t6mXh4BuRRjNDai
 dtm/SsipzrHkqnoKP1okmFpb6qTXd/BpUKjSzBVaMGoSSxlzgLibHLXiZoYUPaJLPs8N
 wb/iG8Vc1M/FbNt4QqAFqWue3TrKIs066Ui3yJxoHmWcxgvJqiGgi/d1yCJDKgDSBRFh
 tRuvh4ovIK3zfcK84zjA2EaF8ESNiIxOcm0fvNiD6Xlfg376VOMWyixNnD23dydjrEbd
 s8rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798826768; x=1799431568;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2/vEbu0JW4ApUlULD+OaRtZKpLvYWDthOSkP4cYBaRI=;
 b=2gAeIRfz/lGorU/aev6evFcs2yxJfAhWSjO/Bd1utOIdeZrNDpYcEI+vacsN4giqYB
 NRMPSoGv6KXLwm4rJW7YwNjVQLPGN7SkB3Fdlo1yLTTbQfSNjQNn7QbON1gfJqPk5q1W
 LDJwR+08OWftlXRtpEExhIg3eLR4+oCJ8jP/26RAfr9KZENOMUfjjw20e8E4ki4DhMw4
 L+NvOGTgbuBpo8xsdot667qQ0Rwx07c9CkbsNVikCD7N0zASr9dNggbfyyo4bIBFlDLL
 WB/dOlrfpw919RGV1RwyBkO5QnQVP8d0xuqAXkiiQc7ZLmIEqc0qZ8P/7uFezoAYNcNs
 zogw==
X-Gm-Message-State: AB4q+uEwez3Q/TsXGfqyQ5s6eyEp6T1AH9L5nB4Y2IpTm8pSolqyLRFE
 n7XDP3/aci1RaZcIXQaS7vioUHd+r8x0H82p6M6YUG76NBZQrOfaLZ2WpkUn5A==
X-Gm-Gg: AZFdTZeMs1H03+ekLaM9TSiZhwu07Ej9RS95/lVTdZgouKLHd1kg7wHhdwfvdhOsx+s
 r0lEs1FauUwy4uCp6T8dDidtZRE2UJqoSIFrLx746x57F81S2TvZDAK4iJ4eeUR4LV8X7XEihgd
 MhV13MlZeVIOIm1o23OyKVLpOqKl2IGyD8R9DVbZbA7RaktKYbrSnDiDeb0AmyLxEt9tASeKuY5
 t5VFaZM8liHHMxhFSKawdju3zBTTKOedwmCHOn1ax5ZVGJvrmgOr0qtYXXh7HFMAUnwZn4PNuvt
 65J/60zaw/Dkw2TmtVlfPY8NKPfgGWEoSy5oeWad3niVFq+PtDUwy2gHey5GXxT2tpA31FO5EmX
 u7iEov1XzNt9lNL83EuhpiOmmH/aXxVIFV945Vut1XftHTVlpqMaPR67ZngQ/KTNg0UnyNYgMhd
 SOLdAsMdtyU+tBMZ7cCeFtGF0JDpnkGTMzZVlixDmCMVxLuPv7n26Ab74xbBYYkrYYUT5LARj/Z
 YmsMmU012+EvZy11+qwMdPNtvgaCLOe8lO4f7KFpT1gAmXLIdBx1Mk5ydJR3FxcuvBFBS6E4/vE
 BjPaRGFsVMS2dqvC8qu6sn6TpEXcCfGaA1Sc/s9j3Yl2O6TfuqE8dKGEpWojeNjkAOq5xauU
X-Received: by 2002:a05:600c:1d01:b0:4bd:8156:d080 with SMTP id
 5b1f17b1804b1-4bdcf8ba139mr530624865e9.7.1798826767905; 
 Fri, 01 Jan 2027 10:06:07 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f227c175f1sm815962f8f.7.2027.01.01.10.06.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 10:06:07 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 19:05:57 +0100
Message-ID: <20270101180604.3981957-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101180604.3981957-1-angelo.compagnucci@gmail.com>
References: <20270101180604.3981957-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/8] package/python-ombott: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Vincent Cruz <mooz@blockos.org>, James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ombott (One More BOTTle) is a fast and simple web framework,
derived from Bottle.

py4web, added later in this series, uses it as its web framework.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Depends on:
  - package/python-rocket3: new package, only for the context of
    DEVELOPERS
    https://patchwork.buildroot.org/project/buildroot/patch/20270101175848.3860286-2-angelo.compagnucci@gmail.com/

 DEVELOPERS                               |  1 +
 package/Config.in                        |  1 +
 package/python-ombott/Config.in          |  8 ++++++++
 package/python-ombott/python-ombott.hash |  5 +++++
 package/python-ombott/python-ombott.mk   | 14 ++++++++++++++
 5 files changed, 29 insertions(+)
 create mode 100644 package/python-ombott/Config.in
 create mode 100644 package/python-ombott/python-ombott.hash
 create mode 100644 package/python-ombott/python-ombott.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index a4485a01bf..8ceeec2423 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -260,6 +260,7 @@ F:	package/pdfio/
 F:	package/python-can/
 F:	package/python-matplotlib/
 F:	package/python-minimalmodbus/
+F:	package/python-ombott/
 F:	package/python-pillow/
 F:	package/python-pydal/
 F:	package/python-rocket3/
diff --git a/package/Config.in b/package/Config.in
index 77f4a189af..f8515146e4 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -1284,6 +1284,7 @@ menu "External python modules"
 	source "package/python-networkx/Config.in"
 	source "package/python-numpy/Config.in"
 	source "package/python-oauthlib/Config.in"
+	source "package/python-ombott/Config.in"
 	source "package/python-opcua-asyncio/Config.in"
 	source "package/python-opentelemetry-api/Config.in"
 	source "package/python-orjson/Config.in"
diff --git a/package/python-ombott/Config.in b/package/python-ombott/Config.in
new file mode 100644
index 0000000000..18f0921da4
--- /dev/null
+++ b/package/python-ombott/Config.in
@@ -0,0 +1,8 @@
+config BR2_PACKAGE_PYTHON_OMBOTT
+	bool "python-ombott"
+	select BR2_PACKAGE_PYTHON3_UNICODEDATA # runtime
+	help
+	  Ombott (One More BOTTle) is a fast and simple web framework,
+	  derived from Bottle. py4web uses it.
+
+	  https://github.com/valq7711/ombott
diff --git a/package/python-ombott/python-ombott.hash b/package/python-ombott/python-ombott.hash
new file mode 100644
index 0000000000..a85a7c20d4
--- /dev/null
+++ b/package/python-ombott/python-ombott.hash
@@ -0,0 +1,5 @@
+# md5, sha256 from https://pypi.org/pypi/ombott/json
+md5  74e29adaecedd4391484db65893d638e  ombott-2.5.tar.gz
+sha256  bcd15a36455c79f160b956a4a6eb150f84dfa569bc5254adc07e873f45f7e28a  ombott-2.5.tar.gz
+# Locally computed sha256 checksums
+sha256  d02f26a94d5fc2642ca4120f29c4fbcfff25b69e65466387ed764d2b4510dd2a  LICENSE
diff --git a/package/python-ombott/python-ombott.mk b/package/python-ombott/python-ombott.mk
new file mode 100644
index 0000000000..73049b18e6
--- /dev/null
+++ b/package/python-ombott/python-ombott.mk
@@ -0,0 +1,14 @@
+################################################################################
+#
+# python-ombott
+#
+################################################################################
+
+PYTHON_OMBOTT_VERSION = 2.5
+PYTHON_OMBOTT_SOURCE = ombott-$(PYTHON_OMBOTT_VERSION).tar.gz
+PYTHON_OMBOTT_SITE = https://files.pythonhosted.org/packages/19/ea/920919575485c14c85a73c129cc388a76e87e19bfb83f4c0eabc31fd2e38
+PYTHON_OMBOTT_SETUP_TYPE = setuptools
+PYTHON_OMBOTT_LICENSE = MIT
+PYTHON_OMBOTT_LICENSE_FILES = LICENSE
+
+$(eval $(python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
