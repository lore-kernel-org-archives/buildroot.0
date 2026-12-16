Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898E9606A693
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 20:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HQh9yi7W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k2Tg3W1Y
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5DE7C60603;
	Wed, 16 Dec 2026 20:12:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pBRxbKgOfoqz; Wed, 16 Dec 2026 20:12:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3C85160B22
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797451953;
	b=E106LNPC5XRaEHiigzo/Bt+3GVGYLfNxFXUTBSQ153R521M2x+UMzfCISQKusOs9JdW/
	 1MUTZDg7nE/nSFndpizooy/P37ORyFEFIxj72D+T5/jxoEgBi84s/FtpYsCxr0oTyBgeu
	 zqXOl1NuBjKTlUOr32q6xcB47hxU95VGEGU3bpboF/VsI0Bp4KkJ+SiWrOspV/fZ65MnD
	 dCe0SAEhZ93SHClaY90vZzvaXO7zDi2b+APN5oovpXOVp9MseyrxNlaRw7D6EgY8URc+V
	 g2NMQmzmKI5wvggqdArStm/tRPXzCG0hfLrt7DSZHokdwpjN2/4/Nm6GUFP8jcf8/ng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797451953;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=6RxMeXaMwSPpk0JD0S1583gliOCJzx+6kRNnRZ38a7s=;
	b=jZID/KoV5a9nJ+KQlEb5sBVT+uQk13TugkPK1fnszwBnX+UlIYbt+yedPuWu5lAqX3FW
	 b6EyNfV5UTpzysmkgkUQtXmMx1TgchMpaDwSItlDJyz5owHg66WUtmB9Mzg5G3Tr47yOS
	 s7sERdNsXGhM0+10SPHiwpjhlL0Q6JDTcPccOWuOxPaV0QmR2YM0PiBEth4v9Ip0CIQst
	 7IYl/Y5xTH/sy8TLZ4FMtLvPYBGFe5WGUD92ENWyhVjW5BKk/nYA9+CT/Ui8m6EOiLRJs
	 kfZpD6VMHJ8oMFOd2KFBF71G6OPycCmyMB93+sXLomhWQjuyYMYElpGvRFj3EtggUEA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797451953;
	bh=6RxMeXaMwSPpk0JD0S1583gliOCJzx+6kRNnRZ38a7s=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=HQh9yi7WR+u5Kv46D/gsmlAyiyMimph1QjKi/5yGGtLBRk7q+k9cIt9ufiY/9zFbN
	 4GGBjIjSg57JANkcHZhna7taqO4PI4BG5Jieqn8txYZaD3JNF+eq4hOK9QcfFCaZZo
	 P1C+jIagqtq6MRuqQ4Uru1ffcKBMknEARucds5hYqjpZxvPb22u24y4anRnumc9Q7a
	 P2a3tC4WrjrZyFMFuwfPM8BToP9LFDGQQchxoUos5A+Ra3B93o3dRglOKZGl2jp1hZ
	 Vd+nYhTwBMzVxVZqu40nYG53MvOr4hi4CCmip1dEZhcRlZy62gFcwwl2Q+tou+hVhz
	 IpmPRfBTQcqvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3C85160B22;
	Wed, 16 Dec 2026 20:12:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 21079762
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 20:12:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 130A940CE6
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 20:12:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NjLc0cnh4P9o for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 20:12:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D8A7740CDB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2c; helo=mail-oo1-xc2c.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=k2Tg3W1Y
Received: from mail-oo1-xc2c.google.com (mail-oo1-xc2c.google.com
 [IPv6:2607:f8b0:4864:20::c2c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D8A7740CDB
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 20:12:28 +0000 (UTC)
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-71e0105c82aso34986eaf.0
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 12:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797451947; x=1798056747; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Yu7EUq093kl7n3wHtTPiFY75RbczRZW5NAyQ0dgDXlY=;
 b=k2Tg3W1YF35+Owg5R8/AMGSTbo2pJlnJ8EgJcUOtQrq/nuIHy8QYU0N+XqbPJe9JZU
 rPI4LZcbTpNR6Vzxqq7LTN6uuaJscBwMX8M8vAPVIP3hMcD1lY6EYUc18v1xfBHr84tm
 5+DYCRXLRi4g+IBR/Vx0PZqpoOLvmDEWCCHNP5WDkMgl6oTTec8Sa64RofTuSpo1LTCO
 9JfLIxrasGdMZnT9jQmMjwpd6ygCsZ0DofzLRSqVuEUhfN76vSgctzKA+SY2J32RILo0
 95NUWNhldyCfbpIQNakvFJ+DbVGU6MPIjNppAR/PGETGPh5q/f6kB9iJ8ZtB0Qkwxren
 U7TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797451947; x=1798056747;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Yu7EUq093kl7n3wHtTPiFY75RbczRZW5NAyQ0dgDXlY=;
 b=vqARikyo9r9GAuVYUx083nwe6pKx4+a5ZLIZpDJ98OFnmhr/SYjxQCYkHFBbrKlLQq
 AJTuURhvRg4oSouOizbtHkWPO7at34oit/awBQ2ymw7UocMzbeVoEOzUFjU5fs73hLWS
 CnxV1g6P4TJnhQ7d0eJPgula4M1LloQGaaOfVsTrZaFTS2Hsw1AtB883Ch/1c4mnMMj9
 CzVSHQEKLITTvly2MzPGeL5Vcc4O/104YAEMViXwSYt4EYlM+DuELmPo2MwEmZcbZJ/B
 BUWPqDIqOAgwBAFze+F1uzmJy0MeOtc8yQC73unD/WJE8Pu9j3ZqexhFPMWnPqFLI8eV
 hUEA==
X-Gm-Message-State: AB4q+uHKf9HVpXqVGLwVzKYf3CnvdCSdIhKae+7XAbOqx6bonT8dwrOF
 r5ee3CkVOvmCDaW3pPNGNX4sySknE4SvkEWkdsSj8+K8BxjJsC97OyU2qzcjwT7W2YY=
X-Gm-Gg: AZFdTZfpFttL6cjfHthW/q0evcjJWg/oD8TekmkmJ0mI/npf0CsXtE3fUjD8hwSbmrW
 i/sxyx4x3jwfNPiVLGmfsn0rsBgP+/DkINu7CFu/5r8SgwKBJgxMGdWo8/RSjEkHSLiMjGUiH1n
 L+OrMNzMkLGcSBAz2kQHPktDSBY1ShsKGFGw5dZUDi0FDDRIhWnGqeSTfLC3oXbLfpijae5nHJS
 q1u4KPLZaOUEx/Sg7/Q7spgW4X6CfYfrJrL75fuF5B+5LB0jFZwOW6MMN+WWCrE7XOI4rp/878A
 lqrrx/ID3j1vKfYvqqt/DhksCTVlEMTI3ATbmt6WBrgphkbTXGLn5BUdoQetho1yCliFyt0K1Ai
 fccUci5dqL8nJjKsoadv2xZ/hj04YDGSm+ou4GpbWQdIT5glm42DTTjabLYUl5Nzq4yzfq8xbif
 /PSddAv27FhTrlUdZ6OWso7s620JnaE6JSvo72oP1dMPbsmDNtb41OSoFa9X7dcJ+NRtYZo13rv
 S2Ie5s51uVQ7N+ozfB5TaFLROerRk/hftbYvmDXVFtGJCSyqFSYbQTus+jYfzh2hlRjZNs8Sfgg
 SexfYqh/SpzLaIDUEaP2GfbMj4vP0AeosUkvxPA9guj7j1XK4rN6qN0scrsyx5rfwsr7nkDT5Se
 EbQx87NA3p3iLwrz61XJc+i4gkHr0asWt4POa2ubSwG+I58oNbFgjB3SqibMpMfFuI/WyOopMZy
 baO2mVtzlUhpvVyRGX1AISqJSQV1BEhH/QqMs+vRCrRJEOMWnMY6BiGT6MMoBZtwhayYzyeZBFh
 do0d0uljJKFsHNCSLDLlVRfNw==
X-Received: by 2002:a4a:dd89:0:b0:71a:fdba:b61 with SMTP id
 006d021491bc7-71ff0dcf159mr2402132eaf.23.1797451947352; 
 Wed, 16 Dec 2026 12:12:27 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa146602sm6066100eaf.1.2026.12.16.12.12.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:12:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Wed, 16 Dec 2026 13:11:23 -0700
Message-ID: <20261216201125.2896368-2-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216201125.2896368-1-james.hilliard1@gmail.com>
References: <20261216201125.2896368-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/4] package/python-sse-starlette: new package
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MCP Python SDK uses sse-starlette to stream Server-Sent Events
over HTTP.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/Config.in                                  |  1 +
 package/python-sse-starlette/Config.in             |  8 ++++++++
 .../python-sse-starlette/python-sse-starlette.hash |  5 +++++
 .../python-sse-starlette/python-sse-starlette.mk   | 14 ++++++++++++++
 4 files changed, 28 insertions(+)
 create mode 100644 package/python-sse-starlette/Config.in
 create mode 100644 package/python-sse-starlette/python-sse-starlette.hash
 create mode 100644 package/python-sse-starlette/python-sse-starlette.mk

diff --git a/package/Config.in b/package/Config.in
index 2d4c60e6e0..45d50122aa 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -1466,6 +1466,7 @@ menu "External python modules"
 	source "package/python-sqlalchemy/Config.in"
 	source "package/python-sqliteschema/Config.in"
 	source "package/python-sqlparse/Config.in"
+	source "package/python-sse-starlette/Config.in"
 	source "package/python-stack-data/Config.in"
 	source "package/python-starlette/Config.in"
 	source "package/python-sympy/Config.in"
diff --git a/package/python-sse-starlette/Config.in b/package/python-sse-starlette/Config.in
new file mode 100644
index 0000000000..473d422c9e
--- /dev/null
+++ b/package/python-sse-starlette/Config.in
@@ -0,0 +1,8 @@
+config BR2_PACKAGE_PYTHON_SSE_STARLETTE
+	bool "python-sse-starlette"
+	select BR2_PACKAGE_PYTHON_ANYIO # runtime
+	select BR2_PACKAGE_PYTHON_STARLETTE # runtime
+	help
+	  Server-Sent Events (SSE) support for Starlette.
+
+	  https://github.com/sysid/sse-starlette
diff --git a/package/python-sse-starlette/python-sse-starlette.hash b/package/python-sse-starlette/python-sse-starlette.hash
new file mode 100644
index 0000000000..f747a2a63e
--- /dev/null
+++ b/package/python-sse-starlette/python-sse-starlette.hash
@@ -0,0 +1,5 @@
+# md5, sha256 from https://pypi.org/pypi/sse-starlette/json
+md5  5cd49239ea7c5334cd77ede39084d97b  sse_starlette-4.0.1.tar.gz
+sha256  9c17694696fc98f91a5bf2b358c9e2d6c9269e44ad452f4f8feb5c124dcc9e38  sse_starlette-4.0.1.tar.gz
+# Locally computed sha256 checksums
+sha256  80af6bfccbebd2c14d4aab96695cab9950e177190cc80f5ef819e99996883e8e  LICENSE
diff --git a/package/python-sse-starlette/python-sse-starlette.mk b/package/python-sse-starlette/python-sse-starlette.mk
new file mode 100644
index 0000000000..f5308bad25
--- /dev/null
+++ b/package/python-sse-starlette/python-sse-starlette.mk
@@ -0,0 +1,14 @@
+################################################################################
+#
+# python-sse-starlette
+#
+################################################################################
+
+PYTHON_SSE_STARLETTE_VERSION = 4.0.1
+PYTHON_SSE_STARLETTE_SOURCE = sse_starlette-$(PYTHON_SSE_STARLETTE_VERSION).tar.gz
+PYTHON_SSE_STARLETTE_SITE = https://files.pythonhosted.org/packages/e5/74/65d52700401033bd2a0f230f92d909c66e08057a8adbe910acf5ad77bce0
+PYTHON_SSE_STARLETTE_SETUP_TYPE = setuptools
+PYTHON_SSE_STARLETTE_LICENSE = BSD-3-Clause
+PYTHON_SSE_STARLETTE_LICENSE_FILES = LICENSE
+
+$(eval $(python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
