Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3DD0606A688
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bfRGh1Mf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHB/ZaYI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A22FC80C4D;
	Fri,  1 Jan 2027 18:06:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wT0SMmDGaux5; Fri,  1 Jan 2027 18:06:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9C67280C8F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798826785;
	b=XWV3rYYtbQMnx/l5mtLQnvBKqG2oxBtjlrUTQWrjoz/rNZ9MT4MOn5jygtBcvbKriqIx
	 PPSI+hJiobXVMBO+kNWol/k3mQCpHNWV+Ta5UnF3W/T6SjG4FrNkpyAmYWcei9Q34ZRun
	 2jd83/TTuzSs06TnFZFf1lg3UxeO7Jk5IMLkvG4XghlTRrrn2EiPweFp9mq8lvk9+7J0w
	 uBDQKwja4P37FOEdvxlDyJmlQvksSQVFsuVUtyf0SV9bj5/PAzpmL4DFATPuv7/pMi9ke
	 8fa45ke+lVNbx8tgvxFLQxkXXQUWvBoL+RdFlkXnSm6vlc+ih8FigHkzFRy5PD2Me6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798826785;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=dWUx0ojWUbxkKzb9zG0YjVSbL4+eOjcbmCDAijsD10o=;
	b=EncWhFb7BmvfI1nmDnBwGFCdKa+inneP9aonjVk2IbxecJOTeC3AqoGc24JpPRu1hQOi
	 m8dbcnMN9nZYj2s3mtWsKUkXYmjYzevsCuvoK7AVImeAOdVuGux+VhGA50zEXgJHZmn0r
	 PoAeLeuRI+j1nX0nLU7qjQLfaheDMAjTtSVASSPZcVGd2jh43vdU3pzFKmmTNDx0dw92S
	 SOv8bKdnfCIQYZ8KqPWycIhC9iq43kOettqsP44l/hhOUAOcyVowOqCLkI7RcQeLZOlLc
	 s3MxFJ6FZqnPKbDTr26pBXf8wvTt6XcOdVISBIpPjuLX2OkZQwzlSv6RtQ01q/mXtIw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798826785;
	bh=dWUx0ojWUbxkKzb9zG0YjVSbL4+eOjcbmCDAijsD10o=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=bfRGh1MfySN+XNMlovTaHUCn2XcyNxI8YqWPjfr5Ozfrh9JKlQMrBf5jxRwTrXogM
	 NH901f2NuXZ/ni/8X2QFDARywXTFxoaoLqow2FZPNZmVdyXlwWb0mlpFnpTpaBbZAI
	 NsIvVOUBmKkax8xqthgTRcV+DiBV4BGvQm3hvdowgiguBEMSkNvQKC7c6KD4tn589K
	 2yfZFlRZbHexO6gxje8oB5QheiYizQ9UULy+XqxgGxwyr3CDoPl3KPit+3YhpEHc2S
	 pd42RtMtBCFq9uR7TRHoP3gR02hCq0vVNLPB/W1vRL/k+grwnbXl3yDcOht05CfYf1
	 Cn+Op08NGxUyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9C67280C8F;
	Fri,  1 Jan 2027 18:06:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D66CD7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1E744405D7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HemngVfgStJa for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:06:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D66C24074A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=sHB/ZaYI
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D66C24074A
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:16 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bf4c2d96e1so8820085e9.3
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 10:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798826774; x=1799431574; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5sFtCvU6gE8UmHn7qFVPuUHEOySZEpRgMc8aKFUsFxw=;
 b=sHB/ZaYIKQsV69c/NmCvc8n0xsd1N+2Na9labRrYjACSH8LhmAA+jJN4PPIfzrF2Mh
 WOMz0WfMYS61aRf5K5vPLbEu+HaL0LYksethgAbi5/JUvGRJ7qwJBW/HmMCotemWypUJ
 eMlNdrOQBqjzaVp3/sYgwSAtpdFwr0KdCPuKVF/z9OGBMzV83afVov9WjkBChpe6ft1v
 vsH+2wtHaQ+sYf4DPZn6n68M9h+ZIpOThQomfq3F704kHKiTikIo7IOqUGDs8iMdW42n
 YtCx1Z9yoWGx6iFrcawBAIUxzrcy9kl1ETdFbAZ0AFx1ItWnf8rk2808HmCLM7rMazfF
 v7cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798826774; x=1799431574;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5sFtCvU6gE8UmHn7qFVPuUHEOySZEpRgMc8aKFUsFxw=;
 b=O6T3osr+1BETQb20VQxVkv5Grtauqu7D3+KNkGPOZ/bzlAu+wkPLH9WrYbN+wvTfnd
 uUv/sjJR3ER4brU7ypsUXWnfN45PczEbsggo+p//CQvqnDiJFSpGodiPXr+nFLc1wthn
 6vXGjttTh61CZ4e0k0580EtCNOz975oW6BgmnXgUPMFNpOGlZwdsXmbNCv6Gs28Gd8/P
 VdL4mFCb7Cf7LVOemgLdPxgQIhwWpaMtXvEqYlsV+VV9SiOBbiyt0OI5ykRWrnRxFF0U
 ob8c+VKGX8r7RDC1GjjxflI1Bi/6APSJfAH65td5CQ2WWYYLRQZkbhY3kMClT/bwurWI
 cPFQ==
X-Gm-Message-State: AB4q+uFqFAB3BpfJox4uPOlAk6SFtA/kKdUMGIrwH3YQ+2VXBOZFBWfk
 Vr7p6TQT3g02qJ9TGEv9s8pnRX9IlvofOLZ3tIqN3PiPW9bYZvXao7wItaDGew==
X-Gm-Gg: AZFdTZeD5SA0XwPJl86tRgPz6kVDV0qatjcSAtbhuuZYei5ju0RZOX4q1ZqFEMqKanu
 WJgQfCmgDgKhKpZ+VAq+ucAtEpkuLVfiHaIyYRDsTy+AFWOkFts5hxyW5PL4XkYUI4u5dfFRu5Y
 91Lp3iVxItRMMV2zQ1rbKORLw2gg0dFJbDrrHn4ID2QpVSAUCywAJqmSjcuKxZBMkrJxfobZrh6
 nhFjsyLkGv1pfm1cgj2tjoNRzIJ9otYvES/WleH+c13DOHenTTqLo1op8uu6PZWtylD8Psske6n
 s3vMsOhZzugZlM8OuiHz7Qrfb57XQ9tRYh3+Wo9rhi0LDHW7hZZqoO41Ib6GAt0p/NmZ+6a7fF4
 4fBe0MzTkMC4Mh1XVlZSVVndmI5ZJb1SoEBAa2qUY+M4JVx1Px0wndmiJA+OgqChSGWIYsA+SxO
 Os1YuQ2SHzSMMzvjdFIQrSKLMzwjz/Tj1EdcMqu9f6l/IaZvuPzoQAnzbutcx/yrs5TU4yRpO0y
 y1y32ij9bAkPjfjvYPExhLg3nXRY7QyN6WU9VdpUCY0iDRE2DBgZht41KNsXCd8B8pGJqDfcHqC
 vD7NJqHQ4m2yW3hs+4yzxzSjHeeIN33BjhccLnnes07zYsf4gEiIooZqUfrqikwK/UBJIAxC
X-Received: by 2002:a05:600c:c107:b0:4bd:c0ee:2035 with SMTP id
 5b1f17b1804b1-4bdcf8bdd54mr391161905e9.30.1798826774514; 
 Fri, 01 Jan 2027 10:06:14 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f227c175f1sm815962f8f.7.2027.01.01.10.06.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 10:06:14 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 19:06:02 +0100
Message-ID: <20270101180604.3981957-7-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101180604.3981957-1-angelo.compagnucci@gmail.com>
References: <20270101180604.3981957-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 6/8] package/python-pycryptodome: new package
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PyCryptodome is a self-contained Python package of low-level
cryptographic primitives. It installs the Crypto package.

Buildroot already has python-pycryptodomex. It comes from the same
project, but it installs the Cryptodome package instead. Since version
4.0.0, upstream releases only pycryptodome: pycryptodomex stays on the
3.x branch, for security fixes only.

py4web, added later in this series, imports Crypto.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Depends on:
  - package/python-rocket3: new package, only for the context of
    DEVELOPERS
    https://patchwork.buildroot.org/project/buildroot/patch/20270101175848.3860286-2-angelo.compagnucci@gmail.com/

 DEVELOPERS                                    |  1 +
 package/Config.in                             |  1 +
 package/python-pycryptodome/Config.in         |  7 ++++++
 .../python-pycryptodome.hash                  |  7 ++++++
 .../python-pycryptodome.mk                    | 24 +++++++++++++++++++
 5 files changed, 40 insertions(+)
 create mode 100644 package/python-pycryptodome/Config.in
 create mode 100644 package/python-pycryptodome/python-pycryptodome.hash
 create mode 100644 package/python-pycryptodome/python-pycryptodome.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index cc592932ff..7d274a3bcb 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -263,6 +263,7 @@ F:	package/python-minimalmodbus/
 F:	package/python-ombott/
 F:	package/python-pillow/
 F:	package/python-pluralize/
+F:	package/python-pycryptodome/
 F:	package/python-pydal/
 F:	package/python-renoir/
 F:	package/python-rocket3/
diff --git a/package/Config.in b/package/Config.in
index 698e14e513..3a1e43aa2d 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -1338,6 +1338,7 @@ menu "External python modules"
 	source "package/python-pycares/Config.in"
 	source "package/python-pycparser/Config.in"
 	source "package/python-pycrate/Config.in"
+	source "package/python-pycryptodome/Config.in"
 	source "package/python-pycryptodomex/Config.in"
 	source "package/python-pycups/Config.in"
 	source "package/python-pydal/Config.in"
diff --git a/package/python-pycryptodome/Config.in b/package/python-pycryptodome/Config.in
new file mode 100644
index 0000000000..b5cec42ef7
--- /dev/null
+++ b/package/python-pycryptodome/Config.in
@@ -0,0 +1,7 @@
+config BR2_PACKAGE_PYTHON_PYCRYPTODOME
+	bool "python-pycryptodome"
+	help
+	  PyCryptodome is a self-contained Python package of
+	  low-level cryptographic primitives, in the Crypto package.
+
+	  https://www.pycryptodome.org
diff --git a/package/python-pycryptodome/python-pycryptodome.hash b/package/python-pycryptodome/python-pycryptodome.hash
new file mode 100644
index 0000000000..6546ff0c90
--- /dev/null
+++ b/package/python-pycryptodome/python-pycryptodome.hash
@@ -0,0 +1,7 @@
+# md5, sha256 from https://pypi.org/pypi/pycryptodome/json
+md5  30099fda0e11070739a3ee6041ce93fc  pycryptodome-4.8.1.tar.gz
+sha256  693d42605003de166ce91f4b0eaf1d952a20e32f0c1f723e73913cc9b9410d3d  pycryptodome-4.8.1.tar.gz
+# Locally computed sha256 checksums
+sha256  a260ad1a6f7137cfc79d371529818ec279a27a97bd86e02ebbf1900a23087955  LICENSE.rst
+sha256  1c730e3c2cd4f70e058519ef3e910d8bdd4ed822ae2ce689f3c63d32fc52314b  src/mlkem-native/LICENSE
+sha256  22f7173776d0a36d3f13ec1f45d51e0502e67d17e384bddf39690d833974ff93  src/mldsa-native/LICENSE
diff --git a/package/python-pycryptodome/python-pycryptodome.mk b/package/python-pycryptodome/python-pycryptodome.mk
new file mode 100644
index 0000000000..5cd3599d55
--- /dev/null
+++ b/package/python-pycryptodome/python-pycryptodome.mk
@@ -0,0 +1,24 @@
+################################################################################
+#
+# python-pycryptodome
+#
+################################################################################
+
+PYTHON_PYCRYPTODOME_VERSION = 4.8.1
+PYTHON_PYCRYPTODOME_SOURCE = pycryptodome-$(PYTHON_PYCRYPTODOME_VERSION).tar.gz
+PYTHON_PYCRYPTODOME_SITE = https://files.pythonhosted.org/packages/02/c9/53d756f9e9dfaf804354b7fe383fd6660701e0eebe47f2341dab1b7124db
+PYTHON_PYCRYPTODOME_SETUP_TYPE = setuptools
+PYTHON_PYCRYPTODOME_LICENSE = \
+	BSD-2-Clause, \
+	Unlicense (PyCrypto code), \
+	Apache-2.0 or ISC or MIT (mlkem-native, mldsa-native)
+PYTHON_PYCRYPTODOME_LICENSE_FILES = \
+	LICENSE.rst \
+	src/mlkem-native/LICENSE \
+	src/mldsa-native/LICENSE
+PYTHON_PYCRYPTODOME_CPE_ID_VENDOR = pycryptodome
+PYTHON_PYCRYPTODOME_CPE_ID_PRODUCT = pycryptodome
+
+PYTHON_PYCRYPTODOME_ENV = CFLAGS="$(TARGET_CFLAGS) -std=c99"
+
+$(eval $(python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
