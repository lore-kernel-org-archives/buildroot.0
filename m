Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 165CF606A69D
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 20:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GEW57Zy8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JiMCB5kQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D223181ED4;
	Wed, 16 Dec 2026 20:12:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oCDNyTxu797e; Wed, 16 Dec 2026 20:12:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CFF5880F3E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797451950;
	b=GzVa+PNIWgksTUtZ7r0+prwG/mtZRo2OHykgrHcwji73x7UKLjnFyA5FgbFXGsbeOZJW
	 3OAGjlPdWaL9d16GXaylVIhGRxMWWPXQfrUom4PmhnmW58H+ngkrJa18Gr3GJn3/D8jiA
	 F24gimk7DvHrLfrFQ0aqrOgqflXtM/6C8J+cpmoqaTAcEyZQ8xbZax1Fp4N9GY/GVldwG
	 8/w6j+fLh8DwuJ6RfM7u0JK+AyfpZGXFw7eAltxtjFFbnFy6MU2y4ZQ6XwYgOFi6ZTUaI
	 1tnJAogYI9I8dQdKu3YoWssf6NLvEDojQD8sS3cjAky4JBSiN6SRZYbI/likio8niWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797451950;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=lFJEjrdr6FyolXJlssotlLJGaTmwnhYeN4RLw7I/0uE=;
	b=lbXSiqXvofVDK1NnH6D/LhEKObG/fDlwcM1s12ZXSNS0/Rko1zeAwo4UkjidDi5QV7Dw
	 33oJAK8Vt9wt+Cb849P7u+Csn1bPc92GOF4fAQIgexHAOwagXJQX5v0Qr8izNNQdyziQU
	 wU5d/gXAq3BEtpOKXICxvVcbQEOz+dGWVHgGhLOlf9aJYHpBMUnh5tTWXzOpi1alqmtjz
	 Ja4CVIDd9/6pb0oAdVgo/L1QPGCTkUNbuYFeSjk96YISfM297DkvZfsnnUsGIVdEQEWnr
	 ADxl/s/+hu73ilQ2qpy6wUsxmQnyI9CLXhp35rDlv47qjmdCQN1bosw9ipIViTUn/+w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797451950;
	bh=lFJEjrdr6FyolXJlssotlLJGaTmwnhYeN4RLw7I/0uE=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=GEW57Zy82HOVP0AvnA6mPXcZC90d1kM3rqDOqMdGcjy1gjb/+a6xJyUEGaR0EfqHn
	 Jh7SlVGlPcCTVnJ30v3323GeC4ECl5/238JSXHPivpUms9MLgk+dp1XwejUiXJDb7W
	 B18vb6+wn+5O127YBp36gLdmh3nww36JIm410R0UAbAjyBhXo8i12Y3d+63+iRKoGl
	 2I2eW5SvT9+xsRlIS+3dykj4qOM1g3qtdV4j6Sl1ZSG1XTd9Rv55+BHFKMWJkxyCd4
	 7VsHpajDaHJygHP6vT7D47ddX2xR9N8sf9yAiW2QlkGJsVDvuRG4+9H3BJBDPMEQnA
	 s06lJTs4NjY7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CFF5880F3E;
	Wed, 16 Dec 2026 20:12:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 32DCD111
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 20:12:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 243CB401C7
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 20:12:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tW5Vk1tIiy7D for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 20:12:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2060F400D7
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::230"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::230; helo=mail-oi1-x230.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=JiMCB5kQ
Received: from mail-oi1-x230.google.com (mail-oi1-x230.google.com
 [IPv6:2607:f8b0:4864:20::230])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2060F400D7
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 20:12:27 +0000 (UTC)
Received: by mail-oi1-x230.google.com with SMTP id
 5614622812f47-57f86354295so1688b6e.3
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 12:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797451947; x=1798056747; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JYqX86aj3E8AyhEftNrfsDjrsG6NIN5m5BVUjS6OgKE=;
 b=JiMCB5kQtkUnY6ZgGJ/P3IUzO5L4lnyyVxHfNUMma1TpV/P36FmoizVmfB9xfOzer2
 Pvk5ASp9v8JRbLX+9bO67qi72OoQwi5nk0P2F0geZErXWQfQ1qGvp1CHuyN0Bd5C/9Xq
 oFxds4J/HuGOg4IF1J9cm86NFc+T7G2k3hHuVEjMq+Wxr8a7FPncMPGZEDx37eL8geHv
 oelrTxK8zW4ni5L/0aqppcou5VpKR/6GLiJZRCXzKc9e4btDptfcVjQEXJGt/CfXo2IX
 9FteYSV9NSnyFb1q33TSLbA+JzWAr5TBVJQDN3aM3DeHBBlO5vgbX7ttI8l+DnnRNgBW
 TntA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797451947; x=1798056747;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JYqX86aj3E8AyhEftNrfsDjrsG6NIN5m5BVUjS6OgKE=;
 b=rfUAy2Z38oJYDH9vXfNsoOWXj0aUXpOBRoPeLtkttoMT1RKk9w2ME8oax54TMriwmt
 6pFq6Eb79aqOOWzaWE/VO+v5yel04BAoa6WsYP2Ebos+F+CoYenFvaLUyPiAnk8qcX+s
 FqYSMpvVvBnR0sg0ULd9F40GRmUo3gm8GzAig8uDYLniu9BgZkyoArBOnfcVnGx3lCL3
 LpncYl++QoZAh7EdEiTr2Vi+mF5POTigCv4Z0P8telWQl5LFl2mgsENToKyOz3Z1aXhr
 9h70xwr9wOtbZWbb/FgVfBEUimvsqaDHs2eYeohL9NaSXCSrEXlsUsVZHwKS1O7Mwjm7
 mMLA==
X-Gm-Message-State: AB4q+uEInn2tamDoG45NJBtpjiadWntW5/Ad7BjD35lGHoZ5d1iDBx+/
 fhqbRgKa3QyIR4eSmLLl7y+EeD8ar3cm08NdwzCDGzlfjCCaDULDpnrMI4onOZqSTlM=
X-Gm-Gg: AZFdTZck/nr6/W8X5V0JjIlctEYm0EHcrIpnAyYVb2rNntJ9vRWHMuIGSsk+ntsTghN
 3Tbz5p0oLKMn3G+wpD/jjsnJ2YUuSBZPkaaJOiWy8EsH4x4iB8oOtRbAGFy0w/sYFN0gm66KcnC
 SaMJJtjT9UlFgOW/MCkHFClttsb2sdIZB8/6D0dIyJ+8UnTM9w2stOhtnC08+uOCIxHPH42pjtR
 m9MWXd9CiGWElgS7PjP7n8qlA7uewwG4EaCzgsryXQomJrRYors3uUThExDrs5SdqJVimde7gCA
 7o1/d7tIt6FYO74wH1oZ9//0H4tTmNaKGW8PdV9o+ytpFhU2XncIi25QCq9u8DCTYs8F3cB5FMO
 0OFt0bIbf85drjbZhYkbuS/pi66loq/144jRV3H0o7oacuEHrXCWydP0exiMO1wMgWHZNaF54h+
 ubsSe4Rnzi95Myu4KZTnccoASTnCi0bPKdo8DBHfNWcRljDFg56PtY5LCEzBNsPFvC92q8+DRl6
 d/XeW1HcC6/wgmoMPBQeI5jolDOYesdkjOfkI9IhTQvmJaSR9MGjeGFtMcmjSFaKzg/Gkmfdndn
 zJ2592RWYCHxI5ndrWh8b7Z2982YO2xjk8EPLnwNbWuDicC0iGS/Afj+UjXWd5UYioKcOHOASVL
 L/6vADNFFvF5LtOfkbJIiJrK3yZj68nX9zMnMVk1Vp7lBU3/6KTgtEA8AXL7JLEWeFiMovJyIhX
 LfRHoYOlUFFKleUglDLvUbseebGtHTBYwOqFKjP7OBBVVv3d17GML45QdZi7W+UzaR30UfCGyPL
 MbBZAzG0iJroN8iWvbN1k6pA1GMKP6oSnh8y4uxvgKPjvo=
X-Received: by 2002:a05:6820:200b:b0:71a:f86d:a44a with SMTP id
 006d021491bc7-71f6d56b358mr2880684eaf.82.1797451946780; 
 Wed, 16 Dec 2026 12:12:26 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa146602sm6066100eaf.1.2026.12.16.12.12.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:12:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Wed, 16 Dec 2026 13:11:22 -0700
Message-ID: <20261216201125.2896368-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/4] package/python-mcp-types: new package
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
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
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

The MCP Python SDK uses these Pydantic models to represent Model
Context Protocol messages.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/Config.in                              |  1 +
 package/python-mcp-types/Config.in             |  9 +++++++++
 package/python-mcp-types/python-mcp-types.hash |  5 +++++
 package/python-mcp-types/python-mcp-types.mk   | 16 ++++++++++++++++
 4 files changed, 31 insertions(+)
 create mode 100644 package/python-mcp-types/Config.in
 create mode 100644 package/python-mcp-types/python-mcp-types.hash
 create mode 100644 package/python-mcp-types/python-mcp-types.mk

diff --git a/package/Config.in b/package/Config.in
index 2b3afb2d8f..2d4c60e6e0 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -1250,6 +1250,7 @@ menu "External python modules"
 	source "package/python-matplotlib/Config.in"
 	source "package/python-matplotlib-inline/Config.in"
 	source "package/python-mbstrdecoder/Config.in"
+	source "package/python-mcp-types/Config.in"
 	source "package/python-mdit-py-plugins/Config.in"
 	source "package/python-mdurl/Config.in"
 	source "package/python-memory-profiler/Config.in"
diff --git a/package/python-mcp-types/Config.in b/package/python-mcp-types/Config.in
new file mode 100644
index 0000000000..b3dca68630
--- /dev/null
+++ b/package/python-mcp-types/Config.in
@@ -0,0 +1,9 @@
+config BR2_PACKAGE_PYTHON_MCP_TYPES
+	bool "python-mcp-types"
+	depends on BR2_PACKAGE_HOST_RUSTC_TARGET_ARCH_SUPPORTS # python-pydantic -> python-pydantic-core
+	select BR2_PACKAGE_PYTHON_PYDANTIC # runtime
+	select BR2_PACKAGE_PYTHON_TYPING_EXTENSIONS # runtime
+	help
+	  Python types for Model Context Protocol (MCP) messages.
+
+	  https://github.com/modelcontextprotocol/python-sdk
diff --git a/package/python-mcp-types/python-mcp-types.hash b/package/python-mcp-types/python-mcp-types.hash
new file mode 100644
index 0000000000..da67e8194b
--- /dev/null
+++ b/package/python-mcp-types/python-mcp-types.hash
@@ -0,0 +1,5 @@
+# md5, sha256 from https://pypi.org/pypi/mcp-types/json
+md5  bf671fb6af055b00c97f57d59bac1e7e  mcp_types-2.3.0.tar.gz
+sha256  d1e46549edb35ee19a94940fcee6d1addd7e589ab7ea92dda83f5d84781fc362  mcp_types-2.3.0.tar.gz
+# Locally computed sha256 checksums
+sha256  5e13dbbc1d120fc2a03cecde7c91424ae2d7de11b63d58ded2f4431e261ee50d  LICENSE
diff --git a/package/python-mcp-types/python-mcp-types.mk b/package/python-mcp-types/python-mcp-types.mk
new file mode 100644
index 0000000000..86dbcd22e9
--- /dev/null
+++ b/package/python-mcp-types/python-mcp-types.mk
@@ -0,0 +1,16 @@
+################################################################################
+#
+# python-mcp-types
+#
+################################################################################
+
+# python-mcp requires the exact same version of python-mcp-types.
+PYTHON_MCP_TYPES_VERSION = 2.3.0
+PYTHON_MCP_TYPES_SOURCE = mcp_types-$(PYTHON_MCP_TYPES_VERSION).tar.gz
+PYTHON_MCP_TYPES_SITE = https://files.pythonhosted.org/packages/9e/2d/7c251e34207f6c51000312fc8839111ac45cfe02023f90b44e7f1051dd8e
+PYTHON_MCP_TYPES_SETUP_TYPE = hatch
+PYTHON_MCP_TYPES_LICENSE = MIT
+PYTHON_MCP_TYPES_LICENSE_FILES = LICENSE
+PYTHON_MCP_TYPES_DEPENDENCIES = host-python-uv-dynamic-versioning
+
+$(eval $(python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
