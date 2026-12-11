Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B708B606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 00:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eFcYy4W9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DW+2y97G
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 784F080F1B;
	Fri, 11 Dec 2026 00:03:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fB4rCVm4Rvih; Fri, 11 Dec 2026 00:03:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A0FE48111F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796947413;
	b=A0MtDNnpfKoWf2cLytUTHDgBwjAMTg0mjvPRB4PmFZXucYURKvTq6xg5zeWmCrFufesm
	 QPniLTNSN3Dp3HUaEw7fZ2AAjfKt6YFpYOyA9mHW1ooS0eiMsdCpCiBOGeNtycGl1H+hB
	 s4vO/EbksTRqqXP1riGHlnwg2WI8e+RSXpCkX9AhoxhMUjCTBuQItcWV21b1R8A11VuuK
	 VEWuephbl1lQVd93rWQDLqlBc/aVE9VhTwcqdMGbHFvzmDOnG8E1Kj8eHc1RVb3WwHknL
	 /fldhd9mPbbxrVbazCdJSDKWzAVUOPQ1eLEV77/QZ3Ltq22kVXwmC1msSId3z6+JGdg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796947413;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=9wSZ0l8C21PbjOR15NtkZ3rNdcge03OVgPP2z+/2vrc=;
	b=HC39SqI8QHqM466lYmxhGXzhkgClOXe5VkEx3a578YpA9jnFkL2t2DYDTTz2uJne/lRC
	 V2nhX6s+vpDaFf8sNxFSTGgVvF9kPii+zv1z7Q1B1uy9uEEGnufAlRqStIhIa4SQnPZiV
	 MmXuZOPenGKJuRI/7RzvlkESBCdf78mT5cjzyMNqL98YySx/1mYZ+TdS6GQ2sIgUBuZPe
	 Tvz7wkexmmCv235shSDIpgqE3+kH2SW7MGJGXXyqDFhvzuCQtgajmnNjG4PYcJ7vsycmF
	 2CW//jTnCFe85v7F2kmwW5+lPr5DB4enlS1OBH08fCdrnnIxBzdU4674WUcPUFcwPDg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796947413;
	bh=9wSZ0l8C21PbjOR15NtkZ3rNdcge03OVgPP2z+/2vrc=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=eFcYy4W9Hl13sLbqxSXqhmyD+dZzCVJ7W6z//HghLwPOvHeQsTVb96hsxXUrrgWYr
	 hKlnH1m8apbvE6aKgh1lk6IziAfmcOEV4XCrH0K9wKGhHCFOlMqUTn/5dsY6+HW5Ml
	 PzBQ6CNgHoj+QMK8q+khfONgp9FqoucUtD3EybuVHHCTC3K6kh+UqrthZGRJ9VU6/L
	 hk/J+aopj6C+04AsF2CX/nsWs9MXE4vTl8cVJclgbqs+o1CbOSl6hjnT0IpMEE6fr/
	 BZO+IGHGx1DehBYzoo227H6tA8OVI91yPQlFPcfpAFsLwomT5tbjYiXPR7IixfRhV1
	 s+0KOmXg+RXIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A0FE48111F;
	Fri, 11 Dec 2026 00:03:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D2D2F426
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 00:03:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D0DA1608A8
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 00:03:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VkG2oHJFJ5zg for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 00:03:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E0AA2605C7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2a; helo=mail-oo1-xc2a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=DW+2y97G
Received: from mail-oo1-xc2a.google.com (mail-oo1-xc2a.google.com
 [IPv6:2607:f8b0:4864:20::c2a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E0AA2605C7
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 00:03:30 +0000 (UTC)
Received: by mail-oo1-xc2a.google.com with SMTP id
 006d021491bc7-71aea92f666so271451eaf.2
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:03:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796947409; x=1797552209; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=n4RhhiyulmXR7qoADoXB6Bum+gpq3jO1ondin5T22ak=;
 b=DW+2y97GN/Zta8YbX12MfCtsY4DVghCTHC4aYsBLQK9qIpCQ29tIisnpt/plzErFCR
 zkur6Rh2Om+MDwhrOzteKf1esJP5aCZO1kZv2BbT0NYvgiabaFsKl4VIUT+drMHBjGsN
 IMaI/pi6YhG2a54vhI3QirOvhygz4j4LXOonaqZE1whhCAF/tDFh1yaouPlX7dtHR7fr
 dUXrX8RbRtTirjH3VQMn/G/U4QE62Uxcb5c2C58JZdAshYqzdEQZcwbhHjs2wndWy/nz
 3JR61Kmw/KAWaw4SVHawmXlhHltlln/i9NOzZ2fcr0AMZaR6mhOo7/UBHCQLGV54vBBW
 fbNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796947409; x=1797552209;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n4RhhiyulmXR7qoADoXB6Bum+gpq3jO1ondin5T22ak=;
 b=KqxXy4uf4s0WdE8E0Bi7K03p83XU9aCqQFGHnTaxOxLV/IRrJwHPSAyEwF+4ONG0S9
 3HsIu/+GZq4TrWbcmTM7m3o5kDrviX1yEpnvLlwqbRMZ8yuofWin9giKfP486ivsWGKM
 7SCmm/Aw12uBnJk8rl1M03rlSb3jF3FdCFgeWapgEecBG+ngcvidhzlCgMcHeZzGcQB/
 +5XbC3JEyOdhLCoxElV1iCErTg/xlHu1aqNDiQaSsVu3HnRnhWXlM46kPItmK2Iib4B+
 jCdrrmLW94dxw/qZcHPfr+fcWbeyucRKKLDI8mriey4OyRSZV1yhiDgxtrcx2sb/dIic
 S4zA==
X-Gm-Message-State: APuU4Z8ws+cPsi9spk+T7mJ/cgPKKGm6QANDl3KQAo6n/eDA/v/xE13G
 Y0U+LS/umv+8zjxF1iP7TDjhJiL1lzTYxWxczYoqdhBIGhJ0L2Vp5ZxT5wPV3GiuPno=
X-Gm-Gg: AZFdTZcOIwai1SJ+12BOIZYIHa+qjZ/zaFJRDns4JGOgARCwAuc1iqW76gzFozS8Pvg
 hrLSrDV+xyDmKySawflMrCz8vFBKloPPv6/X3nOqfB6yxVosaFtTwge+1Msn0OqkVW+kftCFrkZ
 dE1TRENiDYnL7vhewpVgfacXCnALpC8HiBW2SrWpMuZo4jHkSy2qJjN10w9PttmPNDp3BBA99cK
 AIi+YyljgqXqqe/9Va4UOy5T1Lqh889lgmWrndTSTIeRqKXaw0tGiz6pTKpvKZvpM7MymtMFWMX
 wrIENVhY1H2vyuZNTSgXvhMkZ85Jdgvm3TOHfBOLhfJB0UvWP0fXQIdviYo7UEeVZyU5S41fi3h
 4fK4XG99XayzptWqrxFD69EQaAfSzapZStTtqmtzIuZQTX6DonbYtKUeSqK5xuQiczUrXMf9122
 mEn8K9DVJOoxPvYs/duabAqoaB8YLVauxYc/VuUMjPi/e64UDd3yruk8Bk7XW3cgsdcyz/ad1X7
 PiQY4KnjY+kRFXjRTx3d0IKWajsCg/1MvcAGh8bWabb/LtIhkfGKHqCEXDelFmj6HTKMIu8LlCP
 ZADUqUPVg6zwa4DBzgJTYE2RLkb3n8dO9vlcojXoslMgf0lls3tZV0hq2qhClvyO7VDuFQB9XYb
 8tWD+8AT7Gx2Uig2Nm/JkoQ8X5wkUjTJza8C0q7uFP1UVqcxHYsJJ1u3Ts4kmPnwTiWMKyk9Ddg
 xcFNUDYzSqkpurHmdgNs/7DgUtFVlSEfdpsf/lR8VZm5ZchPMmVhFRzptgaZdQtu0hEtLXGFUAS
 e0fwr2BUhXOMrhqkr47m2tH
X-Received: by 2002:a05:6820:1692:b0:71a:fcbf:2472 with SMTP id
 006d021491bc7-71c4cd58facmr689832eaf.13.1796947409443; 
 Thu, 10 Dec 2026 16:03:29 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c4d5b5d60sm449127eaf.6.2026.12.10.16.03.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 16:03:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 17:03:08 -0700
Message-ID: <20261211000326.3590103-2-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-fastapi: bump to version 0.167.0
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-fastapi/python-fastapi.hash | 4 ++--
 package/python-fastapi/python-fastapi.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-fastapi/python-fastapi.hash b/package/python-fastapi/python-fastapi.hash
index d49eef2b1b..ca2cbc2035 100644
--- a/package/python-fastapi/python-fastapi.hash
+++ b/package/python-fastapi/python-fastapi.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/fastapi/json
-md5  35f4a15cb69f95ce9205cf93362f4a0d  fastapi-0.165.0.tar.gz
-sha256  dd94d4128319c1e1d50535ab023ab698f850a4d2822f0e181747b46f4ff3c0ab  fastapi-0.165.0.tar.gz
+md5  7469ed65fc094fa74bfe19e355455334  fastapi-0.167.0.tar.gz
+sha256  824ab1a0aaed21e2bfea98c9e4b77e673d5d75a26e7e2d61c599319b822cd432  fastapi-0.167.0.tar.gz
 # Locally computed sha256 checksums
 sha256  4ec89ffc81485b97fec584b2d4a961032eeffe834453894fd9c1274906cc744e  LICENSE
diff --git a/package/python-fastapi/python-fastapi.mk b/package/python-fastapi/python-fastapi.mk
index ea4eb78e0b..326a4f9edb 100644
--- a/package/python-fastapi/python-fastapi.mk
+++ b/package/python-fastapi/python-fastapi.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_FASTAPI_VERSION = 0.165.0
+PYTHON_FASTAPI_VERSION = 0.167.0
 PYTHON_FASTAPI_SOURCE = fastapi-$(PYTHON_FASTAPI_VERSION).tar.gz
-PYTHON_FASTAPI_SITE = https://files.pythonhosted.org/packages/27/f9/e7820ef181026fea100bde02d811445bf8e883362d7092b6928767147056
+PYTHON_FASTAPI_SITE = https://files.pythonhosted.org/packages/49/30/9373e95567a79f52586378b4465414ff3bd0459345e96040df6ae83552f2
 PYTHON_FASTAPI_SETUP_TYPE = pep517
 PYTHON_FASTAPI_LICENSE = MIT
 PYTHON_FASTAPI_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
