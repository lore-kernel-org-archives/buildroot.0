Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB4D5606A33A
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 20:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lbG8z+qn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWPLokAb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B3DC240CDB;
	Wed, 16 Dec 2026 20:12:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w5EgdBgRraPU; Wed, 16 Dec 2026 20:12:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8708940CE4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797451954;
	b=qowN0ECnBd2wCosSCK5dcC0e2BK9Iyc4RZJJh+33cgwfOBsxi7ezkHmqPTenm13ZjBqT
	 EGsLvjZTTC6X9BXcwNX//KjkDiy3cw+ddM3EYjO5DkJ31RKsCVI60p8RkDUmgGx77X7hI
	 4WIhI9jdOH2BJr1ShLwIS5ej7kU5c36uOwcbuVcD6qUuWOn8xVQ/aEjRg+f9aU9yd4clM
	 evoXe9HtinMUswY8H7cg12Z1ZcORM4Yf4H1pR5uHqLOT9wUnt10nlEk9T/ZxbP1jFahB9
	 69OcPOovHoJbK0jmQHCoT8MxDLGFv27hNmCJ7fd+hSymldq1EckTbX2mSEBZt0cdI7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797451954;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=zbxanHBS/pV47glI50QqLxbxcb+22ct3EvhtyfaFvHI=;
	b=H1tBMAw6xNMBbZ++wLBOyr7eaCoxsueXMEEO3aX2/DHvwwde3eA4yhHOIbOvYr+lxj1s
	 MrEZ6VY74oGAxoWzrzerfcS7SENw4Z/ds9DqWHqoOKbFgi3tVRnlKvxef1JmzrRv6OypX
	 V14aqsG0jXBzfjPA8KsOus9Qo0nEyUF+jhpS+3z53lDq+ueFNQfY1TIzgQuqAwuqr3h5a
	 vtvyY+oqXLBGwoxA8KSAHCop7kjwAWp/LMU0Xcpt0kk6YcfDmoXYNuMt69KF3xPlRfmNb
	 pGh1q47EONak/K54+mp2o9jGbbAFpAwpt7BbXBQzP+mdK2fW5wvjs4UhucNeHE+hdyA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797451954;
	bh=zbxanHBS/pV47glI50QqLxbxcb+22ct3EvhtyfaFvHI=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=lbG8z+qnpmYqo2g76CkCxA471lGS6M7KJEoAp03PrqOa4oM2okLIoG7UDQIUerOgf
	 j1z4r3p46GRI0Z3pG6DQomHU5AwcBKcc5Dp5mGdX+6Tw5CY5Xlm6bH5sg16RUwRcHt
	 muVg/E3nOKhfBe72i/AvcBP9G3eH5CYdzpfC7Er/1cbjNzVb58Pfd7mXwQpoXUUkZc
	 tfbyTplPSwC+GZ8SVZlxp6LZD2fnNWM5dyMu/sevZPs4Y6ncTNR1JRzV1sQWaO2X5C
	 k2NBhlS6lq42WuwK+/rl86viH4XcsHWHQjxPWv2gnaFg4h/xvPY/KCpk6B92Y43VkO
	 eh7AX6yeMvzew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8708940CE4;
	Wed, 16 Dec 2026 20:12:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 78E65111
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 20:12:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5E35C80F3E
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 20:12:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o1th1OnM0yqB for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 20:12:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4B31480E71
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c34; helo=mail-oo1-xc34.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=NWPLokAb
Received: from mail-oo1-xc34.google.com (mail-oo1-xc34.google.com
 [IPv6:2607:f8b0:4864:20::c34])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4B31480E71
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 20:12:28 +0000 (UTC)
Received: by mail-oo1-xc34.google.com with SMTP id
 006d021491bc7-721201be263so17929eaf.3
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 12:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797451948; x=1798056748; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uyeE5rnDtg3XHwSyKCeJXOazWaNFaOFcAErlF3+SBP4=;
 b=NWPLokAbnGCA68sqEB6IwGy+Az/6EtNInbc9AD1JKoBW2AxkkWprr0A38Aw774MJsx
 QoaRuf13wAsh9YstJJwN2avmhp+2d2XxEbACFdFikAymLtbHekyCpmOq1ah+PHOAYUw3
 BkYzRIDWBL2fyFgYtVwmfLZBgmQ/VsweY9qiUm4OHuw/RmBOn2521uQ+U9mj8WAW3C+p
 i9ZQQgfDmf+b99C3N3gB0o9Zho4MjgZJmggXqwpqK9EZrG/enLwPXG85E3SzZE1l5ykT
 HLptYC/A8jcKzSiKdhhq4HrVB0pureqiy/JyTeWD/bboeF53bmUqnKb0nKWJ3iKk0Cpe
 jGyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797451948; x=1798056748;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uyeE5rnDtg3XHwSyKCeJXOazWaNFaOFcAErlF3+SBP4=;
 b=GXyFD8x32XXJOTz0k1KVVJ3wG16RkaU+hXBbUr1Tb85i7PZYIz38vQICQsD6ZmFx2S
 DAkAVUTayioQMAEP7hoSE/WOlqbYqCbV7nEG6RXBV1XWerIGIUM1vcMu8XCrfZjcyeD7
 rDhe8xhSGMP+MkQPeLnVvcWp7bH6Jn181EAN5ZCPAiaW98KUEx1kgcF+RrhO+nnSmmr6
 6pTnITwH9oGKvlDskxQQ6NJ6JdTHLFQjr30qCenMknyDH0zDBUoqAqqGoaM4CIJ1DcaO
 uVRr3JMTSH2wyF3birEr3g+rBsjrPgYnPAFvWssLOmoVY4tVc0VnxIQbV36l8AgztuwC
 h9Sw==
X-Gm-Message-State: AB4q+uHZH2OwN1iTFK5Fj5lwAIhTewvXwXh63Y+2yT80FzN1jEBwCo1B
 l4MoHmFMfaE8+ZooK1ObPVdsOlR9qV6TMjwHW70fYeOjtY0Q51XAkFCh+NwFcibSv2Y=
X-Gm-Gg: AZFdTZcZ0mkiNgCLY/oJDyBGP5Vp0NYFjrx54PiHA0Hj6S4ngLoe5WY1Xh4HzgLFJtc
 z1P3lccSsQ9YEKjmBX8rdFTUma/kNUuX04UyOpquMOdfvqxgjSOGa99mUL8vDuHxGWwpLzA48QS
 U6voZ4+SrqmaDMdfCQ/mecHOyPNWeiuvkbXGVprxCmAwSRTiAV/d+Btni9qNDyeLtAPvw0DyNJ9
 iyxnfnoJ1bOmRUzgC09OtWyPEtajNFySlPp9M3ufpk8SJK2RztnwPvmaeMED2GofxAsNl1kqJgh
 FkhpnW9W1mft62exPCf5EQgGGwJx8ZJ1NuMsbLq5PBENoM9cBLk00B1aks3jkUoiMsP4odL+aCV
 ZjJ368EpLr53jc9c7iIUx6eda+hilolRtozq2Hx7paE5PkRqLgwKqlCZ+Bj6AT6l0YmEx3317xd
 KVBt8tiDa5kRE/N8v73EWFkXOkoh1uRFIVI6eGrf/GQqqHdoy5ZoVtEuggrP3etdF0th46cNh8+
 yHM3TkuC3QMARSQonclk+8oerp0yYxxJ2i5WM9uzCR2iL+EPqP9VDcAGTrXUD9x5bGknxvqou8a
 IlKo72iPfSRX8bXzSH3BKcUk/7UUf4YFkZKl61DEzrmRKka00zfmUFcZa9fX/aSdycJ7thb3v5t
 Oqgi9+QU+zfYSAQfncQlhT6OwZhyJvbRhy9MWjopkMHsnzN9mSUFuBz1gPgn1W8sCr7pPb+2viS
 yPhw8+NfdP1F3tjo/Q2uGX0kGcdS9JDhh7Lle9oZ8cbUELO0z883dx3zM58xype0oCVhkq2ePWw
 FymQWU1x5og7LhlD0+SA1wWBQ==
X-Received: by 2002:a05:6820:c09b:20b0:724:59ff:1d51 with SMTP id
 006d021491bc7-72459ff5531mr543895eaf.57.1797451947960; 
 Wed, 16 Dec 2026 12:12:27 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa146602sm6066100eaf.1.2026.12.16.12.12.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:12:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Wed, 16 Dec 2026 13:11:24 -0700
Message-ID: <20261216201125.2896368-3-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216201125.2896368-1-james.hilliard1@gmail.com>
References: <20261216201125.2896368-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 3/4] package/python-mcp: new package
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

Add the official Model Context Protocol SDK for Python clients and
servers. Select python-cryptography for the crypto extra required
by the SDK through PyJWT.

The wheel installs the mcp command, so include the CLI dependencies
Typer and python-dotenv.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/Config.in                  |  1 +
 package/python-mcp/Config.in       | 24 ++++++++++++++++++++++++
 package/python-mcp/python-mcp.hash |  5 +++++
 package/python-mcp/python-mcp.mk   | 15 +++++++++++++++
 4 files changed, 45 insertions(+)
 create mode 100644 package/python-mcp/Config.in
 create mode 100644 package/python-mcp/python-mcp.hash
 create mode 100644 package/python-mcp/python-mcp.mk

diff --git a/package/Config.in b/package/Config.in
index 45d50122aa..143b0f318f 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -1250,6 +1250,7 @@ menu "External python modules"
 	source "package/python-matplotlib/Config.in"
 	source "package/python-matplotlib-inline/Config.in"
 	source "package/python-mbstrdecoder/Config.in"
+	source "package/python-mcp/Config.in"
 	source "package/python-mcp-types/Config.in"
 	source "package/python-mdit-py-plugins/Config.in"
 	source "package/python-mdurl/Config.in"
diff --git a/package/python-mcp/Config.in b/package/python-mcp/Config.in
new file mode 100644
index 0000000000..41578e7337
--- /dev/null
+++ b/package/python-mcp/Config.in
@@ -0,0 +1,24 @@
+config BR2_PACKAGE_PYTHON_MCP
+	bool "python-mcp"
+	depends on BR2_PACKAGE_HOST_RUSTC_TARGET_ARCH_SUPPORTS # python-cryptography, python-jsonschema, python-pydantic
+	select BR2_PACKAGE_PYTHON_ANYIO # runtime
+	select BR2_PACKAGE_PYTHON_CRYPTOGRAPHY # runtime
+	select BR2_PACKAGE_PYTHON_DOTENV # runtime
+	select BR2_PACKAGE_PYTHON_HTTPX2 # runtime
+	select BR2_PACKAGE_PYTHON_JSONSCHEMA # runtime
+	select BR2_PACKAGE_PYTHON_MCP_TYPES # runtime
+	select BR2_PACKAGE_PYTHON_MULTIPART # runtime
+	select BR2_PACKAGE_PYTHON_OPENTELEMETRY_API # runtime
+	select BR2_PACKAGE_PYTHON_PYDANTIC # runtime
+	select BR2_PACKAGE_PYTHON_PYJWT # runtime
+	select BR2_PACKAGE_PYTHON_SSE_STARLETTE # runtime
+	select BR2_PACKAGE_PYTHON_STARLETTE # runtime
+	select BR2_PACKAGE_PYTHON_TYPER # runtime
+	select BR2_PACKAGE_PYTHON_TYPING_EXTENSIONS # runtime
+	select BR2_PACKAGE_PYTHON_TYPING_INSPECTION # runtime
+	select BR2_PACKAGE_PYTHON_UVICORN # runtime
+	help
+	  The official Python SDK and command-line tool for Model
+	  Context Protocol (MCP) clients and servers.
+
+	  https://github.com/modelcontextprotocol/python-sdk
diff --git a/package/python-mcp/python-mcp.hash b/package/python-mcp/python-mcp.hash
new file mode 100644
index 0000000000..83d8f03f2a
--- /dev/null
+++ b/package/python-mcp/python-mcp.hash
@@ -0,0 +1,5 @@
+# md5, sha256 from https://pypi.org/pypi/mcp/json
+md5  aa30d59f171a66c4b1251f8390021eb3  mcp-2.3.0.tar.gz
+sha256  8b147a50441cf059dc88c684e0aeed3687f0aa0f39c6cde7b90330effd2b34d8  mcp-2.3.0.tar.gz
+# Locally computed sha256 checksums
+sha256  5e13dbbc1d120fc2a03cecde7c91424ae2d7de11b63d58ded2f4431e261ee50d  LICENSE
diff --git a/package/python-mcp/python-mcp.mk b/package/python-mcp/python-mcp.mk
new file mode 100644
index 0000000000..6aaf36f25c
--- /dev/null
+++ b/package/python-mcp/python-mcp.mk
@@ -0,0 +1,15 @@
+################################################################################
+#
+# python-mcp
+#
+################################################################################
+
+PYTHON_MCP_VERSION = 2.3.0
+PYTHON_MCP_SOURCE = mcp-$(PYTHON_MCP_VERSION).tar.gz
+PYTHON_MCP_SITE = https://files.pythonhosted.org/packages/9d/8d/e0d339616f4810e9051d4aba6887afab289ab1f81875fe908b606cdfd0e3
+PYTHON_MCP_SETUP_TYPE = hatch
+PYTHON_MCP_LICENSE = MIT
+PYTHON_MCP_LICENSE_FILES = LICENSE
+PYTHON_MCP_DEPENDENCIES = host-python-uv-dynamic-versioning
+
+$(eval $(python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
