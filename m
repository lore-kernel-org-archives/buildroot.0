Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406B1606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 23:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NkF2pj7k
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 203FE40346;
	Tue, 29 Dec 2026 23:18:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ssOWLHfEaat8; Tue, 29 Dec 2026 23:18:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 233434043B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798586325;
	b=X2hZhDRfdo52TQC4V5aNYibyBjkN4OSt7dds6J/Fgh7pAfWk/tuhnqIX//xnVhbrpoPS
	 6Lkm/uY1sT6qYB/zqP7J1+FIDtLhndEODtFR9/dyfzEgZdEQ3eWIR7M2Q4EUu5a/x0LRw
	 llFU51rrXDzpp6q/3Z7PGatu70BCKnmzKIo8OsQ89aXKdmk9VXiiKFq+c05V9TZIwD4aa
	 i1RsaiEshl78H5hqpYHXPZ2QaUVBvzNX3u7h0Y1P+FbfOVUb908cjkf8uab1udX+oKD3e
	 IMst6N7jNcJMPfjQUFhbQxNOzeSeAqWESb+ySFddx8+dCCZBF1UZew8T75/PPtiwsXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798586325;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=/pm7zkKji8HrfqU0mdopwYYM93RAvMJLmnE1ZwRG+Aw=;
	b=fQ8st/OJgh4hpZXXuoVGuyXiTeTwmaY97QiroQujcXrsNwd7eDAkLfHu0eF2LrQK+/XW
	 Z4w9D2U5HbLlA7a2Av39JF8+rffz4VvArqvSW1qVfG8OluKe+A7FRtUhx+c/UsSTWbeYl
	 O+2kySJEHNxySZSNrIL9sx2yejasfNt/Y1bF17ZNBc1Oi1KhMmUhxX/PYjqfaUSMP8yGT
	 qI2oQ2lJW+B8TTHG+6PZuLg4/Zades+VjEiUBQEUN9l+p7sRIHe+p3+lwdZuV0Sd5vh0J
	 Xeu0dcnxcgytQTLxuD+B0Z9ldHOP8ARazaYlOZryBb7gHqshS3J/NmhmpMQMvvenGHw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798586325;
	bh=/pm7zkKji8HrfqU0mdopwYYM93RAvMJLmnE1ZwRG+Aw=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=NkF2pj7k3tCSFEEIRBSAndGe8HkxS9aGtapVvkeUPDEdCGwnQtTF8dg0+RKXII3kn
	 gc3EGJWarP66REb99dWRQ7SVr+HZ5rnABWVqCDvwjxAJgoVDy6cpoY2Zo1FUHyKpCv
	 nf51uJ6c98/4N6/IjkwclpmXMhja1SJEU3N0xhq6jXxdhInrjPNvOM51dlFuG13Xa9
	 PpwL2qRWTcWN/+5os+LRi4llYPxlqNxfXtZXyUVMZg38WK+eylTZhbV4wKXp7n3dZ2
	 HwdrRIX5nu0WUDb5A3miq4zTCKRdQOltKPh4q/hgGXYgWh2ih+SVHFdTigjachontj
	 7uJw6/JZk1N5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 233434043B;
	Tue, 29 Dec 2026 23:18:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E852643
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 23:18:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E598240149
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 23:18:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id grp26MvqMkdT for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 23:18:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 4D3C240087
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62c; helo=mail-ej1-x62c.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x62c.google.com (mail-ej1-x62c.google.com
 [IPv6:2a00:1450:4864:20::62c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4D3C240087
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 23:18:41 +0000 (UTC)
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-c56bf0629c1so1108166766b.1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 15:18:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798586319; x=1799191119;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wnd5cEQWR59mLSm/7zPSjY+54wim3i795YZSakK6bOg=;
 b=YFZ8jHjBUFChiErb/bVzipJNSUI1+PFatVG+7ON4BoWvV/hmNtW3qdGjIqj8xkuXFw
 bwFjngG97Px73KKvVtqE273t7zPZrx37Dj0MEeBx1+oRVC5En8hjewuryvoj2cvFXKnN
 YTgPcu+sYrHujpmUg67PTW/eBz5wefWlrQGEdb0xCSF4CL757Fi9p1bujAuSlw6xbO4U
 JmSPaJknAL4560pUmc2GmlXSJBm4z2XzaZPShMmgI0LOgthiCr5k3hOqa0Oygbij+90F
 T5Qnn0sbF5w8t3Os7t08syiQNBgWOMvZDRRVBBZzVVdk2H3+kyAiCJBvd1445R/OYK/f
 ZI/w==
X-Gm-Message-State: AB4q+uFSmN5hoojTUNmRWfHP3A2+48Vz3AqICagbSffsZsP8Scgq3/9M
 onWraXyznrtXMBf2wAqBbOcEvF0AQ3CakwGwD/FaPC1yko2mD+CxS28+rhG0CA==
X-Gm-Gg: AZFdTZdD8fY80rc7CEcT2LicffdwjGiw0kjBhzommV95CjiPgTZXYYgH4/dZwB/iK7R
 VvIvkkrKtNssdvJc0zSQp8rYXPui2ZrqPD7bat3Pyz0Ug6PFO0NKTtKaagvQXqcbGOgC8r6hn1K
 uX9zwS/IVubz+5XnJOekmWCQ6qpjMBrqJAmsR4HE6LvBzndJhpSjr3ZsxjQuv18Ei/AJ6bhetTJ
 eIJEqt1RcSXsu1OLVusKPUNFDJpydLREeba0K8SRuHGM7qVM1m6BxpS883PsESUMbHln9Fv5PBY
 /qIhKfZrNWuTaU4b4QnZn1LlTbNFqo8TXGOtso3PWRXsENfsDKUHMb+ZLMzdYJCuE3E18hpAFt/
 p39+cMolSgfgbqe7n01RrU76X04gueuSLAeJnzmdFgu+zhNJaQ3XJnb3f22Ggt2NEC9jxDX+M20
 jZ2HwQoVuVGi1DPmjGVnXYa5SblAEbMCgeB65uzlzbemUo2k1pUGaNJeqqu6eS+RIri4ascfWkg
 LkwLDaHfoBl8HE5l9d9fuu//Ywm7o0TzikB/UBNPEGlSgEynnI73qnCPMQ/YZb1EnjyGJDTaWRH
 luSO/QBJ5OaBIK4ROZ5gSYxRioztfyvxv33+VURAaqpKEcxrkh3SoaK/CpzFS2kHwceCzA15fAs
 cUoVhgIvL1sABc1lSqIVcXriQQERZKA==
X-Received: by 2002:a17:906:8f8a:b0:c55:27b1:2dfd with SMTP id
 a640c23a62f3a-c59e12c145cmr1521616566b.15.1798586319005; 
 Tue, 29 Dec 2026 15:18:39 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6376ddsm886851266b.55.2026.12.29.15.18.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 15:18:38 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 00:18:37 +0100
Message-Id: <20261229231837.2073690-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-can: bump to version 4.7.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/hardbyte/python-can/releases/tag/v4.7.0

typing_extensions is now only needed with Python < 3.12, so drop it.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/python-can/Config.in       | 1 -
 package/python-can/python-can.hash | 4 ++--
 package/python-can/python-can.mk   | 4 ++--
 3 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/package/python-can/Config.in b/package/python-can/Config.in
index e3f47813af..88f6d10a74 100644
--- a/package/python-can/Config.in
+++ b/package/python-can/Config.in
@@ -3,7 +3,6 @@ config BR2_PACKAGE_PYTHON_CAN
 	select BR2_PACKAGE_PYTHON3_SQLITE # runtime
 	select BR2_PACKAGE_PYTHON3_ZLIB # runtime
 	select BR2_PACKAGE_PYTHON_PACKAGING # runtime
-	select BR2_PACKAGE_PYTHON_TYPING_EXTENSIONS # runtime
 	select BR2_PACKAGE_PYTHON_WRAPT # runtime
 	help
 	  This module provides controller area network support for
diff --git a/package/python-can/python-can.hash b/package/python-can/python-can.hash
index d3c86c4eae..da6694b156 100644
--- a/package/python-can/python-can.hash
+++ b/package/python-can/python-can.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/python-can/json
-md5  98a1f02a9983f7c117a23bfc444ae524  python_can-4.6.1.tar.gz
-sha256  290fea135d04b8504ebff33889cc6d301e2181a54099116609f940825ffe5005  python_can-4.6.1.tar.gz
+md5  1a1f198ea6e50b9d15a7494920e27cb7  python_can-4.7.0.tar.gz
+sha256  081931457a878fc5620e3214752288360dd2b300a0d51e44e7fc2bec7530e8f4  python_can-4.7.0.tar.gz
 # Locally computed sha256 checksums
 sha256  da7eabb7bafdf7d3ae5e9f223aa5bdc1eece45ac569dc21b3b037520b4464768  LICENSE.txt
diff --git a/package/python-can/python-can.mk b/package/python-can/python-can.mk
index c1f27d6709..59f8d204fe 100644
--- a/package/python-can/python-can.mk
+++ b/package/python-can/python-can.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_CAN_VERSION = 4.6.1
+PYTHON_CAN_VERSION = 4.7.0
 PYTHON_CAN_SOURCE = python_can-$(PYTHON_CAN_VERSION).tar.gz
-PYTHON_CAN_SITE = https://files.pythonhosted.org/packages/74/f9/a9d99d36dd33be5badb747801c9255c3c526171a5542092eaacc73350fb8
+PYTHON_CAN_SITE = https://files.pythonhosted.org/packages/eb/ae/6fe4a5d1e970ab695d26657b0dc6c8a432df56a475aff7bab5bbda603bc2
 PYTHON_CAN_SETUP_TYPE = setuptools
 PYTHON_CAN_LICENSE = LGPL-3.0
 PYTHON_CAN_LICENSE_FILES = LICENSE.txt
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
