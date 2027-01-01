Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C18606A684
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ha8i3NHx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pvr9rc8F
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 394E780C6E;
	Fri,  1 Jan 2027 18:06:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BvFVkACmp04W; Fri,  1 Jan 2027 18:06:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3B31980BEC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798826787;
	b=A0MiKO/V590P/PCMIv7cvZCMM6XaRAMfjddH1TlnpSryRpDOAdqbaargNv7t8I2MdxMO
	 +QzxkZnp5Xga7IcOzYopvqpvfNNf3VpHBMacn+xO6oopDaC7xLw5VtPlkZj7w7Yk7eocj
	 2AMVlkGY2huUIL461H2Gi6QEEFG03AP4WkmkpXFrTSd+BuBT5qvkfpljHcNc5ryn+5zWa
	 cSoOsb2X0w3SFlzSVcL8YJT7e3PT0D8CNwuZNfea5awfPQoNCggSeUQg2cNJ8oPQ+PN48
	 PN34NZ2+FSLLl3D+zTp6oaBiMn+GFHYgTbQPIXDbWVZwP+40tdf/O0ULPuuqITm6kGA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798826787;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=L4BQXkOq33b094wiriPafpQtdreSWEdQOBW7uFVw7f0=;
	b=h7Ile/XKO1m9dDu1y00ip53kf5FDbHKE5qfufzXrTOjCHC+UY0CqvxfKM674Irs8u0na
	 YIj6q0yD1Plj09Yxtc46ZfBOQIOUQLypzgI1SZf43iFvsoEutGLwCex5NhsPd3mhTzgXz
	 9DrW9w2bJg7ZDJ9FfSkYItSfW6Qm16ao9kv6RxmLjbZjOHY0bpdlBaJ++Dnh7yURUgYuj
	 dlxd1V7q7CXax0+Y3sKnk0WYrfwRIl4Y52jRKmmlXnKS6zWoNT4B73LaC4z1Nd6ctV9IA
	 InVQ71j6K68oCXqk+c0tKJbAPo7jpN5UAdMyw4NsOrxPba1Yk7UzODAy73i7x/vfwpg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798826787;
	bh=L4BQXkOq33b094wiriPafpQtdreSWEdQOBW7uFVw7f0=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=Ha8i3NHxBBfTg5UkjU94FJXdXOQhMfjnnsMRks8OVv1N8ZkSZsA5ba3c1cnXxU3jc
	 87L2xFqrqm9lEw5PaV8h//9doLa0zFQ93M+VJlAvbILMaEO05c+AiAr7h/Nq16dJOL
	 HBC8T5TA/pw7N2GpHActCR5LBM4kKIw81XuKNeNaJIaikUtCHsu3gq9uTUHJOhpMp7
	 O6tEaHS438K9XRrgKjjc0iQQnFQOqsLyYmFORYoR2lcmGmkIVMPEeuBiuUFUwRhUIg
	 p5XgxRcb5uitFclgXHXUn+qPp1vfpH5zV29dBzVKIitCw/XfRq6wdQE+gE8JuDGnv0
	 MLqHmOMYPexgw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3B31980BEC;
	Fri,  1 Jan 2027 18:06:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3A748106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2C5076088F
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mqi5mMeEeOiN for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:06:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E126A60606
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Pvr9rc8F
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E126A60606
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:17 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4f154008758so4804391f8f.0
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 10:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798826776; x=1799431576; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2aT+TfmmCUatc0TXukFFvobPOvlpCVviOLczmocAiag=;
 b=Pvr9rc8FeCz9PN75+sWVIKNlZEWj0pyBsFv8sRxrUY2UVhYG+OWQjA9DAF7h1HkhYp
 k6SFQkUrerdg6PUl9cpdNImgSFW9ed71JpCxVa7z6RvMr+WCos/3mlOkLyeDd1hAZVQf
 TlvEg0z6oW4TK4t85ahir70XxVXzFOpyZMBoxMnDX8DRh/l1BNKPQXi7axT7olnM1/21
 rteLu1AO9Z1ngau0IIGm5sfqX2SUZDdwGkA3ZIW6RKoguKBehZvPm+3/HSEopsW6tYDL
 +pwcUyL/7RM/D+F9w0xBtkqnCxyofnYOlpCfVJJ0bSSqe120rMB+0hhTog3p+z5KVDtb
 ANaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798826776; x=1799431576;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2aT+TfmmCUatc0TXukFFvobPOvlpCVviOLczmocAiag=;
 b=arBzNA3+5BFm+Zz+MWDQmYwp4dQRBOA3/NRfLx/2yalj/vGE1K9DK3j1+7XkdT2piq
 bHQIRBXw99mg2oJ8/cMd37t2ZVreCdQF4B3roClJ7WE002BUh5mNFvaYm3ujv8WFdvT9
 nEUujHCXc3OqeKKEGbqhopVYXKNmqlU1Wg/6bcK2ejubH8wg+Spd236XfZGoQGzw7B1j
 yPO8RYMLoKrK+o8855Hcx0St1+TqNuF5mwB+3H6t0t6NBu41ehz8Htj50G7jWxElu4N9
 eKn8ug1AqSKUFb2V+mjU+TVu5CCyN/De9KmBRn381BO4O6t1NXv3JREczaachYobH8vG
 XIeQ==
X-Gm-Message-State: AB4q+uGXnTTW4hvwKyARgdHZvIDlOJRbVZlgBMgNaPOHP48NYx3JjIMd
 PtlLMjMS0HtKgZXdII4g13TNwD0BTz0cRa6GShXPv7NCZCGPTZuLOht1y7eVnw==
X-Gm-Gg: AZFdTZdNBn+OHUr+Ym1m2+KLRArY5tylMchI9pFPXFcrE/xkiLL65ZTK/LdKV/or730
 eYk4aVWcO696Xg6aBvIsRir9WrOZmMLGD9ESMdBTyHD7NpMDv+9rAeqEcjIv9aPL9XOTNVIZodq
 Wn3UhX9voRjWQ5WmrwSYrosynRELEJW1gC/hodYD+cgP/lDvq6+npmeIwGYfVVNJdKjH0ceumKx
 gUPNL+HQvFIqc0gKYt+5U9qo+RWmh/vrbEfpPfVDdGb/EQKRiImkuBHeZNBYe8GWu2n+UQpoRKr
 fwx/gSXxg0buT97QMdcLhNvEbLUVaf71T+D1osEJjPPAz7f1NStZMTS1/MmqPMMrEUhXJYP+YkV
 fa6c43BVXTTxJqdTRDJvrMNulJ5XyC8AoDpEEHXLe26FsLniwqyllGZiWXE8lgeF0mNeR4fdgml
 JFN7WHuZTj7ZZmJFHD7IJbTa5fotq57C/hBOcAASfqUX39RgLXiJ5VnungflB2nEn20iG3tqXFr
 osiS4L3g16/4ucTwfV6pVYxgBlihH3RYHelj9N0Vko/Clmt9sS2uEIpwG+irK4awmWL5wiqs1Ha
 zBsd7l2yMvPCpaPPkCOqj8lAo4+AHCigzwL+fiRems23Iu+JbQ2sQC/Jz05FMDNS0lIksnSZ
X-Received: by 2002:a05:6000:288f:b0:4ef:bb36:7f8e with SMTP id
 ffacd0b85a97d-4f00e1e80c8mr48920550f8f.57.1798826775664; 
 Fri, 01 Jan 2027 10:06:15 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f227c175f1sm815962f8f.7.2027.01.01.10.06.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 10:06:15 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 19:06:03 +0100
Message-ID: <20270101180604.3981957-8-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101180604.3981957-1-angelo.compagnucci@gmail.com>
References: <20270101180604.3981957-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 7/8] package/python-watchfiles: new package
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

watchfiles watches files for changes and reloads code. Its core is
written in Rust, and it builds with maturin.

py4web, added later in this series, needs it.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Depends on:
  - package/python-rocket3: new package, only for the context of
    DEVELOPERS
    https://patchwork.buildroot.org/project/buildroot/patch/20270101175848.3860286-2-angelo.compagnucci@gmail.com/

 DEVELOPERS                                       |  1 +
 package/Config.in                                |  1 +
 package/python-watchfiles/Config.in              |  9 +++++++++
 package/python-watchfiles/python-watchfiles.hash |  4 ++++
 package/python-watchfiles/python-watchfiles.mk   | 15 +++++++++++++++
 5 files changed, 30 insertions(+)
 create mode 100644 package/python-watchfiles/Config.in
 create mode 100644 package/python-watchfiles/python-watchfiles.hash
 create mode 100644 package/python-watchfiles/python-watchfiles.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 7d274a3bcb..ac2d9c6758 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -269,6 +269,7 @@ F:	package/python-renoir/
 F:	package/python-rocket3/
 F:	package/python-spidev/
 F:	package/python-threadsafevariable/
+F:	package/python-watchfiles/
 F:	package/python-web2py/
 F:	package/qpdf/
 F:	package/qt5/qt5coap/
diff --git a/package/Config.in b/package/Config.in
index 3a1e43aa2d..172593e254 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -1539,6 +1539,7 @@ menu "External python modules"
 	source "package/python-visitor/Config.in"
 	source "package/python-waitress/Config.in"
 	source "package/python-watchdog/Config.in"
+	source "package/python-watchfiles/Config.in"
 	source "package/python-wcwidth/Config.in"
 	source "package/python-weasyprint/Config.in"
 	source "package/python-web2py/Config.in"
diff --git a/package/python-watchfiles/Config.in b/package/python-watchfiles/Config.in
new file mode 100644
index 0000000000..d671a6162f
--- /dev/null
+++ b/package/python-watchfiles/Config.in
@@ -0,0 +1,9 @@
+config BR2_PACKAGE_PYTHON_WATCHFILES
+	bool "python-watchfiles"
+	depends on BR2_PACKAGE_HOST_RUSTC_TARGET_ARCH_SUPPORTS
+	select BR2_PACKAGE_PYTHON_ANYIO # runtime
+	help
+	  Simple, modern and high performance file watching and code
+	  reload in Python, built on the notify Rust crate.
+
+	  https://github.com/samuelcolvin/watchfiles
diff --git a/package/python-watchfiles/python-watchfiles.hash b/package/python-watchfiles/python-watchfiles.hash
new file mode 100644
index 0000000000..08c2ea3872
--- /dev/null
+++ b/package/python-watchfiles/python-watchfiles.hash
@@ -0,0 +1,4 @@
+# Locally calculated after vendoring
+sha256  11759c238550924f3fcd144c1c67dc0e02a2ab4d1472ae8527a62f9305e6a83d  python-watchfiles-1.3.0-cargo6.tar.gz
+# Locally computed sha256 checksums
+sha256  4fd78355b67ce2677ede9fb6f63a250f377bb7e22088136a5f4699adb4bc069f  LICENSE
diff --git a/package/python-watchfiles/python-watchfiles.mk b/package/python-watchfiles/python-watchfiles.mk
new file mode 100644
index 0000000000..d8158cebf2
--- /dev/null
+++ b/package/python-watchfiles/python-watchfiles.mk
@@ -0,0 +1,15 @@
+################################################################################
+#
+# python-watchfiles
+#
+################################################################################
+
+PYTHON_WATCHFILES_VERSION = 1.3.0
+PYTHON_WATCHFILES_SOURCE_PYPI = watchfiles-$(PYTHON_WATCHFILES_VERSION).tar.gz
+PYTHON_WATCHFILES_SITE_PYPI = https://files.pythonhosted.org/packages/b3/68/e6aa0b77d217b31f8f486ec0cdfe5e00e6e38dc0be657e7d85819b9faf0a
+PYTHON_WATCHFILES_SITE = $(PYTHON_WATCHFILES_SITE_PYPI)/$(PYTHON_WATCHFILES_SOURCE_PYPI)?buildroot-path=filename
+PYTHON_WATCHFILES_SETUP_TYPE = maturin
+PYTHON_WATCHFILES_LICENSE = MIT
+PYTHON_WATCHFILES_LICENSE_FILES = LICENSE
+
+$(eval $(python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
