Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 089C0606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 08:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NR/OuBnN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=M77h6D2r
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D593C4062B;
	Tue, 22 Dec 2026 08:40:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mNbeEDP8j-LL; Tue, 22 Dec 2026 08:40:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E4438405FF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797928811;
	b=eHPvWQKFnEv5xvYwTyQxAm4sMMrF2Y1NvznABUeDO0y1S3q6du8djnp/8a1X8ecot5Xt
	 p1rSaCUm0vEm9jyN3dYCy3dTFJvvtg7kgv9qjLxciCyTMKQkwjQ6vBtvOHty4UmnWoGfO
	 Opogt4sJeTwMBUv/VdYGJV3M0muiVhyD5AMFJy2Sz6GUKrwkoaRprF69oUQrOApxyU95b
	 nF7/pQsI9NNG9VYvOTZIlhCd+kcAqbuXRIeY5rM7bi1MzUVfUdk2ijhakocz96OUspDCM
	 ZSb+RRhHB0CF7kSAq0S0j/THZJKeegshbbGwi5JEDaVpzLSAnwQ3o1r1JQg2vbZMKjw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797928811;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=apnWLLjQ3bqOHQRBqxaIq8pobcGcN9yo0lE5JE8/OGE=;
	b=UZHB3i2XJNZuVhSQyxylkpKiWD0hfmi8GbwRwgDwLgF2AgXrZrvukuRCUBLHT9Sieh7a
	 HYaYaoz7jr1QPFIIUOunffzwJ7Jl4fotRCuXgNvVw4OIkXNyzexuSw8ZV9POK1xwiX+kz
	 5inUijXSLIr4gW/BDX8ydS6hJqY8pDxyaDLoUfgGDk5p2jqjSETnoGmP77HljCBLkcddw
	 aXePQyQsQlGKOJWVM1sgT7BFn2QWYmE3OqtPBhAmgX9vsoXCPWR9hOWu0TrT0wjCvldtn
	 Q1Vzo3f/x4fiDBoDTzxKtJONjI+Xl8mQDEJMwuc7ts5uUKnO+4J95AX8r399NOXWt3A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797928811;
	bh=apnWLLjQ3bqOHQRBqxaIq8pobcGcN9yo0lE5JE8/OGE=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=NR/OuBnNe0K6LtsWBQ3wo4s/qDrb1kJC8N70FctoeE4h36fe+cLb10q6nluIY0tzN
	 YrGEjc6YkuYdWz8lspd9IR9G2A21bKOlWZG7j4phXa1aDz7KrmXn88ucdCo/Y2jg4t
	 CIqmXm+cbcHgsJpSzCBeUFtHdUKkMuPItNTQ/3niRFHaLH4VA6XH/mav+l+slPMYES
	 h0eYQ04UTlmMKcrmvC4CyPy60aGvfpfVsZJ3K+4uLHG/9eP5W251jdSM/Kc8JjcF5p
	 3EMjBxwj+dKcNCqXATW7x/YyWmOQlH0apuDKKxCgw2asx4Ps5y69Q9GjR7osWynknx
	 8UPcTyIwn+BvQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E4438405FF;
	Tue, 22 Dec 2026 08:40:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4C0291A6
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 327C76080F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hk31Rh06javP for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 08:40:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 195C360816
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=M77h6D2r
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 195C360816
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:04 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fvPfx6cgktleFfvPgxIbGb; Tue, 22 Dec 2026 09:40:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797928804; bh=ZfdPBNIwY7TNJQJD7HjtcIb0lX2iNVAeDDqgrZBrpLs=;
 h=From:To:Subject:Date:MIME-Version;
 b=M77h6D2r3NP8tkkiXkMxc5swqZNaIoSusJ5T3MmjtQl5o04UW8z10XuLDgHDjyEjH
 TSnA6Lu8LUYsgNGbj15zCXpMKQTVD5Z4hWC8ed/J1pXdI6hQgYPEv12gcePGzuM9wg
 xca9K9cCYdByF6HrsT0MaccPIOTgroaYFDQdt36oaIM9HOKkZEJl1Jf1EZisw6CQMs
 Md5eqt5agK/hu686/OwA/Vxhv7CCn0zchWm6Q8iw7jv58ODhOi/JEeIPIIlFH9WOtJ
 m+ccgzcTDKeLBvcd1b/eqLKq//MKuOzTf13efMSXjRxZ7WuuDDpRzSj9qA7h6djaoE
 qFUJWaK27p5DA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 09:39:37 +0100
Message-ID: <20261222083950.198742-8-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCQqYauKuWWXTwCOxAqggUajL4OSqsJylcX3nUeJ7HRILhQnDxqGUATItZGUIKv1Ag9d+ca8LD/uxiXtQj41euyJMK3wRy69MM8nb6V6NN+azdqu/hky
 HFFZcWVOiTl2+XU1suz2MAnACuCJx1Sz0N8WjbgQwXNgfJA7eZRhp8HMzhOEl/Ho9yUB+mZZkdzi7xCVNeSvXZ0zeZOxCzeK9Nd4LgtAinByuR20SZOIgUKB
 RVMHtGsEVJZ1dYiVJQ0Uih1YKHkiQJNxLTjgySs1HnaOB4m16a3Q2Eeoafkf2GFNIAHFGv5DzCTpACY0lvsUkw==
Subject: [Buildroot] [PATCH 08/16] package/python-hyperlink: fix build
 without host-python-wheel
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hyperlink lists wheel in the build-system requirements of its
pyproject.toml, so the build fails when nothing else has installed
host-python-wheel beforehand:

  ERROR Unmet dependencies (checked against .../output/host/bin/python3):
          wheel
                  wanted: any
                  found: not installed

Add a patch, submitted upstream, that drops wheel from these
requirements, as setuptools >= 70.1 doesn't need it.

This issue has been present since commit 13b242fdaf77
("package/python-setuptools: remove obsolete wheel dependency"), as
host-python-wheel was pulled in by host-python-setuptools until then.
That commit is not part of any release yet.

Fixes:
https://autobuild.buildroot.org/results/c8bdf3defed9645d90bf5799db6ed947742c42c7

Assisted-by: Claude Code
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...-pyproject.toml-do-not-require-wheel.patch | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 package/python-hyperlink/0001-pyproject.toml-do-not-require-wheel.patch

diff --git a/package/python-hyperlink/0001-pyproject.toml-do-not-require-wheel.patch b/package/python-hyperlink/0001-pyproject.toml-do-not-require-wheel.patch
new file mode 100644
index 0000000000..097e701836
--- /dev/null
+++ b/package/python-hyperlink/0001-pyproject.toml-do-not-require-wheel.patch
@@ -0,0 +1,38 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Tue, 22 Dec 2026 09:32:47 +0100
+Subject: [PATCH] pyproject.toml: do not require wheel
+
+setuptools >= 70.1 builds wheels without the wheel package, so listing
+wheel in the build-system requirements is not needed.
+
+With it, PEP 517 builds without build isolation, as done by
+distributions and embedded build systems like Buildroot, fail unless
+wheel happens to be installed:
+
+  ERROR Unmet dependencies (checked against .../host/bin/python3):
+          wheel
+                  wanted: any
+                  found: not installed
+
+Also raise the minimum setuptools version to 70.1 accordingly.
+
+Upstream: https://github.com/python-hyper/hyperlink/pull/216
+Assisted-by: Claude Code
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index e7efe6a..6b85335 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,6 +1,6 @@
+ [build-system]
+ 
+-requires = ["setuptools", "wheel"]
++requires = ["setuptools>=70.1"]
+ build-backend = "setuptools.build_meta"
+ 
+ 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
