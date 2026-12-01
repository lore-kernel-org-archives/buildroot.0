Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747F6606A325
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=D745kaaI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POaUyK0C
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4148080F37;
	Tue,  1 Dec 2026 02:01:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5-mh2wu9k3qT; Tue,  1 Dec 2026 02:01:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 58C8580E61
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090489;
	b=BTynmG1TWTOR9kz4GkBkWg2IqsgtZOi/vJPPq1jGeH/UvNad2+jOOh24takBk+xdHAlV
	 9oBJhZA1QsVDj1W7nYMFbCz+aQWMXtJIsp7dH0YQun1swx8nvJDk1ot0OHJazYyeuyGWl
	 IpWpByMFHZt8I9CZa9C8djzRHNSBeFOKra8o0OK31v6nZuAUmP+5EP/dZqCq9injCrq9k
	 I+JOHx4FQtW4CR+Nd6GC9IwuUIcXxZo5QOu2HLv5wc5k7YWHbkXpD3ASDmqBE9u7GgILR
	 wJCzkmWM+ZWps3oJiNOBsl3+6aC+vKfLSJmz3KLc+8f+94v7lVm5qn4JllMfsKvfwJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090489;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=9yN+wMMRZUqivvgceoUfqMaD0ZAnrpAJmt3+XF9Qjn0=;
	b=aCqR4o7J3O4PYJ39OidHLgBUk0VjqYIhkL9FdvClOcWNO7wynCYfX1CUzPFIJ7rAAMkM
	 3zh6SFy4trnoPDLNDz9EkVp6aeXrZ8qkXg/8xl4bp816fw2kC9R2dug7O+bBEEvvUcijR
	 yCE139ysImsdgWNgtf9VgMUiTYgm9P3Q2pr5hzzByvd4M/jJOMu0tk+00SnGYo7k1+CbV
	 DcdFw2XLe3Xm1b4UJkyjIoEpiNsWV+4NE/8nn/vjCTqZnwZwmDD6ma9PN8HBHgpH6Dee9
	 JpsNfr/55sgFdHxG3evY47IQQGbm8PX/mYNwRlMGjLan9KW1sB9kCFoeuCjxDDMNwUg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090489;
	bh=9yN+wMMRZUqivvgceoUfqMaD0ZAnrpAJmt3+XF9Qjn0=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=D745kaaIp59yl0gMP4FSB+SL25pWBxfXxZYkeqY4WsPvvWlqtmUaWJLXabCdf7AS/
	 ZeNGFOmTAbin/07SwUS5zlJMmnwr4k9db+HiwRFZW+37PSOcGiz7JG2sveqZ8A4/Lp
	 4npbY77Dlr/RDcnxnJ/IKglR4bbTVzT6nuKZVzPqgecw2xo2tUGoXbD7uX8QDIwkm7
	 qwUlbeOx85mrihECV2EXcHtZ+HIY+gyLVXdCp65pzwESfbYT4NMsaGRWaBJ6eCjwl8
	 SR+GMCv4Y0lit+Rthfcg7uGGPQLw9aFWFrSE+bgO/l19Pv8DV6o5623bMKvcDRtZgT
	 sUWOgEQNic3sQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 58C8580E61;
	Tue,  1 Dec 2026 02:01:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CD7BB325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BF5A440079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FO4XDK0mInoX for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C20D540024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::231"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::231; helo=mail-oi1-x231.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=POaUyK0C
Received: from mail-oi1-x231.google.com (mail-oi1-x231.google.com
 [IPv6:2607:f8b0:4864:20::231])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C20D540024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:25 +0000 (UTC)
Received: by mail-oi1-x231.google.com with SMTP id
 5614622812f47-53c156ba662so6441666b6e.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090484; x=1796695284; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RFr2mqktHgGxX7xIgV1Iy9QL9d+JceDe+GCwHAN1Zts=;
 b=POaUyK0Ctz3Bw1a1uvK/Ic5Z58oqRkdh/vLmcZ5H3EMPKhteyLEIdXrxjq5tToqcWH
 26WXAblHgSRHSoQ436W+UQFxjLyQ1Nf4oITA/qYld2OGmW+Z4q+3+dEuQxDKneSjfWm7
 dCYteCnai8x/Fo9Scqf3fTWrcb51NTn/lvhT1gj8Bse0mZ7+nK9NJpckt82GGOVKtHbo
 G6K4UhViGBXYvUGrme8Ng/tWv7wSW06Bub/v3falSf+/B1o8wFujDjsejZucqbuLwNhn
 UB8cMN4kF8y0yHc858tQQcHN+bzF4JJssy4BRde2bAtXJU/EoAr302xNLI9gS96Di+KL
 dJ1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090484; x=1796695284;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RFr2mqktHgGxX7xIgV1Iy9QL9d+JceDe+GCwHAN1Zts=;
 b=fcrOQ60RlJUaBF1iT+sh/1NB7O1qWmLefcIo+1rs6G37jYNm3JFEvPcbXd89T1yMX4
 K6IL04Ka0x70za92bqpJixkNPOqMseRUYXDCnddbIMyI4Qo4j0gSnvyXwhKuifea7f4z
 tIm3X4qhchWTURWIU2bTqiDyTMHSsnFm3iuUamm/SiswdvE7tLGoEOubGDj/u7JDWAyl
 3oiVJGGoNWTTMbrb+mj2iVBK3uigEsnZHs+W5LKVgDIUNPMiASa431OuwoB33No8mlPs
 NVUvd80XING/S3tLoa5RmwhstHoaUiBD355WiGiwGAPLhZX3cTHvxXb9L4MUyH91w0S5
 jtYA==
X-Gm-Message-State: APuU4Z9qJe9AyHh90+Uh6UXqCYbiKz3qhXhWAFtVT74dSahikeNNBFLD
 zSvTQlyHBLZFPk3SdwzujgLoeepE5skD9bUKmULumCQsDPjl4WlrsAnR/AbJVBHK
X-Gm-Gg: AZFdTZfGqqabLo+HHSJV4IyzbRPCjVFsABxhEstIZAtwoiUQkmIVZfWKe1aj4v4XzqP
 ULHXvKR1mJrMEGA/oWXJ/+/7g0RGl78uCBn0oqx0SabGQXtYvBKHdFJIazY9X+5FY3nZ/zoAwM7
 ok4WVtIkLLofxZBnHiF1Ni3tXT2v7COxo0PtmFvKDTQQTIT1wjTVij4H0kgNDyZ/x2IaMU8D61y
 weqYKJvVh9mJPwr5Jv01V2SIPnOQet49ipk0bO6W8HZXsbOeqp3I9CUCxhLE7p+TOuoe2td1bIV
 309bA5jBesTkzFbhSCuXpJTp8TYrZVvZTRh8tQJE3OYyTeTdqCmhYGFlwsCmJsRJepocbGoiYlc
 0rQrFY2Wg1mLjJxyT8XeGTPZfce6EI7wtcuUUeKWSOm9EeaoBf434QOUWSbxcSzFuNrRxeIOcDz
 arnaBfLrNHKecGhkFdoimw3e2gmn8YOEdPGDeRfmqpEEdpp0g2s09r4RXKlt3Paf9RpC1kSVnpo
 ttvtdUQuf9e6fs3Y6w05HRwkJy9shttY6BJtb346bN5uwypbUR1uHbJhnZ6By9M+LMIGr6/SkG4
 ujD03iZtzKDlExJyvFAFZ43XOv5U0OQwA7RhqVra5rVCWfVxvCKJqAkhntnwIkyTob/0DzYYdvk
 YhXPCS26sNOJzEmaAeAaYl/YWTX9UHJv2+0ACRoXFR5NTMimsHeTarTptQqQrm166djv3Npomx1
 sooHIrUosd40LPlw5nusJJ9ZIOv+N5BJCmQ8bwEHs9mSzVjKrU48YWcmKPEMoPl8SsBBD9zeXFh
 uQJ
X-Received: by 2002:a05:6808:3083:b0:573:6545:91c4 with SMTP id
 5614622812f47-57a0b03bdb1mr45185149b6e.24.1796090484179; 
 Mon, 30 Nov 2026 18:01:24 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:30 -0700
Message-ID: <20261201020116.1873731-5-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-asyncssh: security bump to
 version 2.24.2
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix SFTP path traversal, X.509 trust anchor validation and handling
of compressed SSH packets.

https://asyncssh.readthedocs.io/en/latest/changes.html#release-2-24-2

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-asyncssh/python-asyncssh.hash | 4 ++--
 package/python-asyncssh/python-asyncssh.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-asyncssh/python-asyncssh.hash b/package/python-asyncssh/python-asyncssh.hash
index 7fb836d57d..07ebe14eed 100644
--- a/package/python-asyncssh/python-asyncssh.hash
+++ b/package/python-asyncssh/python-asyncssh.hash
@@ -1,6 +1,6 @@
 # md5, sha256 from https://pypi.org/pypi/asyncssh/json
-md5  dbe1d5ffadd6f17a3d59430c9f1dc781  asyncssh-2.24.1.tar.gz
-sha256  efcd36e9b35f79873535b06444a7c9b0a3c61d97081b208c7fdd3fd8a40f1eca  asyncssh-2.24.1.tar.gz
+md5  92ec0da581fa41a7e1f937932bff1e80  asyncssh-2.24.2.tar.gz
+sha256  d55e313d66717a697d940f55adf5eeef7d740b4b7d177fe004212ee98e337bef  asyncssh-2.24.2.tar.gz
 # Locally computed sha256 checksums
 sha256  8c349f80764d0648e645f41ef23772a70c995a0924b5235f735f4a3d09df127c  LICENSE
 sha256  68c286b0cf4507bec8922103efe861adb0bd3218003b1ec1b25e2e64bdd76bd3  COPYRIGHT
diff --git a/package/python-asyncssh/python-asyncssh.mk b/package/python-asyncssh/python-asyncssh.mk
index 80d1e46c46..9309ec0010 100644
--- a/package/python-asyncssh/python-asyncssh.mk
+++ b/package/python-asyncssh/python-asyncssh.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_ASYNCSSH_VERSION = 2.24.1
+PYTHON_ASYNCSSH_VERSION = 2.24.2
 PYTHON_ASYNCSSH_SOURCE = asyncssh-$(PYTHON_ASYNCSSH_VERSION).tar.gz
-PYTHON_ASYNCSSH_SITE = https://files.pythonhosted.org/packages/0f/c5/41a0d5477865c48cee65050586092dc3ba3fc1c52e29b47fba08d3a44581
+PYTHON_ASYNCSSH_SITE = https://files.pythonhosted.org/packages/53/e6/34d6b8007ed5a39d234ca39494ef54facaa63ac9f4a613fe2add9e6c83d0
 PYTHON_ASYNCSSH_SETUP_TYPE = setuptools
 PYTHON_ASYNCSSH_LICENSE = EPL-2.0 or GPL-2.0+
 PYTHON_ASYNCSSH_LICENSE_FILES = LICENSE COPYRIGHT
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
