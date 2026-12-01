Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B5F606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VyW1W+vW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DwDnWyOL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1FF5480FB2;
	Tue,  1 Dec 2026 02:01:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e_0xI0EYFrDY; Tue,  1 Dec 2026 02:01:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 53A4A80F97
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090505;
	b=HptRwyFoPCVfCQOnJqOIcPq74InzVktfbdi4vy2iAx1L6IV9ravCGGrNAfpsySIrsX5/
	 MGpTfYxoeVrzKGPwIFUTIcm7sDQc7t/+4oAbmE1DjWKF3tiNanPssaNMkl5dVh+ydVTaZ
	 H6YXvprpMrqMgWLlsu1TN3Zi5wiPgvfQpmSf1DSL0dWAy5iD5c4VlKcxbwd+CgIF2qJ8x
	 wMDpwkW8axrZsbH51mvmRcq4IO7M+AFrZbA7lZv9e+V8lc2yRI5F5KgYisRCklVvdbayL
	 ZJFxNez4OfGVshSKaEWt1Shs9/InqWrGi+x35i/hIIAVp70GPOdTxDfkg9CPLwdtAgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090505;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=UKyinlQXTjXANveRFJPrP2j3ka1Yiz6Mbi7LZnQekOo=;
	b=NinIZUhlcVfqu0nkTiV68C4BtIsT4mymRtNSO9Mwj7VvF4FUUdlsXKzwf60icUn5Dl6Q
	 D2ofa04KPlaKMnh4MhNsXL5Sy6MJ3R18mf4xkzINdbm4b4+j2rlHu/MUFIWH2T2+gOkJ9
	 XdOPKRTdYgbFmG3oE72sNUbBwu1eLbtNzIME7RIwk7twgDUm63i3LsoBqXflVB4cC4t9+
	 XFJ8dMfYdihSN49xlNv1YFrd06tuEQWXPsjUAC0m7gUmKgvPGuRTjLqdd/46epeB6LAWv
	 kYgsVAANZj1W9UKoYjZ7anJxM3RuX+M3xGWFMu+kqE7i75cuM/HHS0p1LBd0dhy8e6g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090505;
	bh=UKyinlQXTjXANveRFJPrP2j3ka1Yiz6Mbi7LZnQekOo=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=VyW1W+vWAYfb5+C1FDf/xznvC4sTGugmgZz1+AgYsGrhU/a+JBXdBZyUkFG5mGMwD
	 BeZPKGhCFsVQF5zw17bzIBJezc+l2aP8AA/f4FfzwLvHjj7b1wMwosFrv5OgIdcf3g
	 4kOA+j9gnWEAqXgewtc49Htwkrn9bnn81ku3csURu/yFXwT36e1GNV5UCGASzwFV1C
	 dkRt6N1nS09xdJl7Sgghr7mRlVLsCgjldEEl22jvk8wZ7yr+YrxNK5txy+LDleLaqH
	 3dpyDKB1d8NzHhQYFyul5sZGcLKHRsdx7uOjlOPPgY0x1cPkpG9fZ+2BZQQYCiWUuO
	 +XLYSPk2vOi5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 53A4A80F97;
	Tue,  1 Dec 2026 02:01:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CFDEDD1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B3FBA4074C
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aAVb6rT2ClD5 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CCE114074F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::35; helo=mail-oa1-x35.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=DwDnWyOL
Received: from mail-oa1-x35.google.com (mail-oa1-x35.google.com
 [IPv6:2001:4860:4864:20::35])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CCE114074F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:40 +0000 (UTC)
Received: by mail-oa1-x35.google.com with SMTP id
 586e51a60fabf-46556b9e02cso8319486fac.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090499; x=1796695299; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oLXRTyT+55mDi2rIF8lVkQ/Ic/J/ynZNfn3jd7Aja4g=;
 b=DwDnWyOL9ZIy9R/wL8/dsh/0ZIG6qdrdD8rBRChBcwKtXufnDR1neP6VUyTU54Jddn
 +qI9E92VrEZvX0i0hS1+0cEX1EeP3vyH00mSmjosB3DPJMRpMuGi+LN56leSA5Nf+TkI
 3TMi6hWyel86+XZyuBGRRUKqo/P70J7CCQJHutc0O/DEefMaB/YMg7TCxlaoOIe2xw8F
 e6WegYzVOqI9K1yomC0oyMLngGRJY9WCe6iCAkdMQc3QR5ORIZpaAdKCnWmIsuqBuqYq
 VvJeDWfktiJ9HVfQ1ejvESSycG4ez/szpqO3C0R1pq2Y7S6ZqlySJ5S7BjQJ1TiX8fPW
 EsiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090499; x=1796695299;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oLXRTyT+55mDi2rIF8lVkQ/Ic/J/ynZNfn3jd7Aja4g=;
 b=yFa0qMkl8KGhVTZPXyt+Ii/9UeInY5KUcwm2N1TPgN02oBCOoNkvoJOLfVKnML3g70
 MCKkd9xfFZjmBR9VN9QatyLyOhWSamoyKJdwuvKtt+XOAvTkbyOrWg+3WUYfjMMohfoC
 oRz8nP6Uww6/cyqv16fRieJEg60mlUns9qD+6gsy+2X8wuwv7VHLT9IudpQsETvYFJKB
 MewkHj7seFGwijAirF1UgYlM9AyGDBaeIzrg1IGKr0TWQTMnY0mdZDE6elCI4qUXNDCw
 TY+1EfrugrXSlY4/qspVvAsHqszdXP/8DLS5WADX1Rc/B8+cjxfePt80gn3ca7mVwNLb
 5eGA==
X-Gm-Message-State: APuU4Z/11qQH8y4lqsDugQiXwqUMqm42JbuhNPnjnb0LBHfUdfb+9LMl
 u7wzrHrOh6Q1S9G/0RKtKFe7hCgeAMcuSf9e+r4h4Ob7nAB1Lr9H9c8YkzX+caR0
X-Gm-Gg: AZFdTZeYuiHpKzN9Vipz7K2MtvYrULT/9F8iFR7+uB5q29ehFEH9MlvPsk3cwMbR+BE
 at4gBGspZIEEYwndsEnGNm+i8cZumTG/KhRdt47szqdeK6QaoXvijEl1aFEMKDJduc59DAsDhH/
 jVJeV6Wq4GN6yUSc6SMFtWUbUY1jT0sMVe/Dy9gJ4H8urn2kIFUSLMOlF+yO4lnutrhsbChCyLX
 uyJPj9sm82vbeYqYr7W1v4K+XquSTj662xLFqptRj1GDyRjnQGpn0I0vsf2litWslvxkd/pLbkq
 56FiZXLhr6aT03yJnecYi3gMwKv9rVdPdbOn7Ob2I8wEWbKQv2OTtGN3Lp9m/N4cOpKDfVhc74e
 WkHHJjl8nFs+wyuMRgvfIh7tfDdYuM4r9V5c9MaeCIcA9lLT7VQl4GngnTfm7vKOZ+PwBNN3+D+
 pcXIezSfLkMWhnIs9wLfhOOv9y5nQoEQENRMZYwRqFwA6u/OQRvKDFaWMqpJgZ/6jnJU6oVHcUM
 7jDy+YX400FTQ0/gAW0giN6E1G54TjiFicwtYhk7/wqA1B6BLMlcA6E390v9sYG6m196pvWHSKw
 N/O7DhS7d/HQ/UEGHY8p0ICaIxtRQAP0VQCfqAGG4O60LURRPr78UAHyhDZfWiUUQUt55Y85/2C
 07zfYKsLd3TtxFXJ5NohrFWR//4vB+HUQbvzi3bd2oKJ9RoeCle7fsO78fcYyeK0fp77M4a1Kud
 BkHWZrfEkuJqpdY92K5m6+0SLHkdUNVv6sU784XPNtxwWUYOueu96L0OiiOr2D+lsqyfCzeAcXL
 CJ+
X-Received: by 2002:a05:6870:d207:b0:48f:e0f6:bd4a with SMTP id
 586e51a60fabf-4bb3b1a7465mr23009020fac.31.1796090499415; 
 Mon, 30 Nov 2026 18:01:39 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:39 -0700
Message-ID: <20261201020116.1873731-14-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-cython: bump to version 3.3.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Joseph Kogut <joseph.kogut@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>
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

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-cython/python-cython.hash | 4 ++--
 package/python-cython/python-cython.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-cython/python-cython.hash b/package/python-cython/python-cython.hash
index 5637514ca7..50257052ef 100644
--- a/package/python-cython/python-cython.hash
+++ b/package/python-cython/python-cython.hash
@@ -1,6 +1,6 @@
 # md5, sha256 from https://pypi.org/pypi/cython/json
-md5  9e5b3106f42ced6d0d8b22e66e796bfe  cython-3.3.1.tar.gz
-sha256  e0e45989e821bef6aa9ae15c7d583ab5e055f7406c4b3624e49e06d24e90375a  cython-3.3.1.tar.gz
+md5  fdfc1460ab46317b6119d2f992086277  cython-3.3.2.tar.gz
+sha256  e789d9fd939b74fb8c572fc2b689e3b14bd141ba95243693a546064c8179a1d3  cython-3.3.2.tar.gz
 # Locally computed sha256 checksums
 sha256  9568a2b155e66ac3e0ba1fd80b52b827b9460e6cf6f233125e7cbca8e206ddc3  LICENSE.txt
 sha256  e1eb1c49a8508e8173dac30157e4a6439a44ad8846194746c424fbc3fc2b95d7  COPYING.txt
diff --git a/package/python-cython/python-cython.mk b/package/python-cython/python-cython.mk
index 6ff967d1b1..418c33c99b 100644
--- a/package/python-cython/python-cython.mk
+++ b/package/python-cython/python-cython.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_CYTHON_VERSION = 3.3.1
+PYTHON_CYTHON_VERSION = 3.3.2
 PYTHON_CYTHON_SOURCE = cython-$(PYTHON_CYTHON_VERSION).tar.gz
-PYTHON_CYTHON_SITE = https://files.pythonhosted.org/packages/99/ca/18e324972e5cac914816fdd7bb03e19a455b90039c277a538f7781b50c85
+PYTHON_CYTHON_SITE = https://files.pythonhosted.org/packages/98/de/dff7f5fcfd06a947b16bbd66568e3e8f291cd9a17c35fd04b43b5a7ad3bf
 PYTHON_CYTHON_SETUP_TYPE = setuptools
 PYTHON_CYTHON_LICENSE = Apache-2.0
 PYTHON_CYTHON_LICENSE_FILES = COPYING.txt LICENSE.txt
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
