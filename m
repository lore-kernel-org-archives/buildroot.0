Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF828606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Kd6eTFmY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJ/Mj1+Y
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9B09D60DF0;
	Tue,  1 Dec 2026 02:02:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k0sbMRytnpb5; Tue,  1 Dec 2026 02:02:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 46CDE60DDD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090567;
	b=RDJ408O0HIli3FrP4NrPMHeft/WoqchqLwbiDgo/IK4asvSaEl4ng20AazhnfWYNQZaa
	 9d+Gg6f1Fai7Ta4ZMayJ3J90h6kcoPZOjGU9qFAZoKmtxae/P+RSq0wGL6p5RU2VpOLIQ
	 ZgMZzCK0XCmy7tDcw+UjgHqFhMItp2cDjdiGODzXlQ7aBHFvs5OcUBUvgy91hWxDwbUPG
	 uqZIwIkV575O4nS4XHwldmKStu3+pywx+3yJjbLx3FcTxLTukHSZ5K6LJ0rMUyGE/feG/
	 D1gTkuytVMnDoW07WtgFacKTgKvRtoDuQmK5Hy9Y1IAUQ7Ai3CBv/HyvEUTn6hSckxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090567;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=qCL4dUja4qjuexD7IuNLSqz/W1TKx8T+APytV2i7evY=;
	b=ILJYngukSxJ6dk+vbCgtKJ1kc7Iu07xuEwOfr7CgnP06B9gkazQAC6afTq6tPbzyBP1C
	 7etoqzNQegAHUHg9bCI3pXYYdlN77hgINe+lFuOFwM27OokMuUrS5wccQRTRTZ2qztsAX
	 mLnQ+cKu8L/dEucyNb1UMcdKBgZav+pJMWh+pQizvYv5N1/Hyo4T4zTDSSJhlBF6sOLyC
	 A/irN3S2hQp2kLuaN3qIXRqK6qTElSB8d2PiMedhUBHgGiiUKtoRcxYvGzpOwu5wgzoTI
	 XyRPJ/i2CV/e0Oz/BFILnkKZRnYvzqG3mBqRP0iiKnwq9XbHSfuAMKh8922F2FXYQgg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090567;
	bh=qCL4dUja4qjuexD7IuNLSqz/W1TKx8T+APytV2i7evY=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Kd6eTFmYtHVnMlKH0JmClRTb39KduXbJYxPB0Rx+BIgfMuG7XZtt2CPeevGaU54TU
	 zN7NCbqgO+zOaVBLlVBBrXHuxtJH64awlObDt70r+WRkzVtQshv7O672w2MVub86rX
	 qXDtREYylAfjz0EDvtlJ5gmwjkPtDXNAXX05DFhRSytguTH7tO+liJxLcezJaEMOqf
	 vPXjC0P1vPtom3OkaT2IG7JCCKhUK5QriR38EpuUmnwwCoOjEkqSc1vhozkxqYYbUS
	 85xLO+UHlxonzeB+LHAqHRKF+gtBdmrlfhoKkJwNkFmwSVzcokPKdPTgvreIgEzyiu
	 736rv0YwPVcjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 46CDE60DDD;
	Tue,  1 Dec 2026 02:02:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A5916D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8B22A40755
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VsVIozwkV2xj for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A8A694074F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2a; helo=mail-oa1-x2a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=BJ/Mj1+Y
Received: from mail-oa1-x2a.google.com (mail-oa1-x2a.google.com
 [IPv6:2001:4860:4864:20::2a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A8A694074F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:38 +0000 (UTC)
Received: by mail-oa1-x2a.google.com with SMTP id
 586e51a60fabf-4cde045b023so2395649fac.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090557; x=1796695357; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=w3+sdRv7a46ecuzIDvfdxLz7LXHCh5iJNzlZkr3HXco=;
 b=BJ/Mj1+YmD7CSqZz6LeQ9+UAv2QSwdOT7OCFPx1rVe91sVcvESmMep3uWfUWPD/2TO
 anKTXANlCJdSVXUo6c25XmvCc8c3/HR0O/2j2lu1Brz1cFVU9nmO1fCWRGFvbBl1Wtq8
 lsJsNhleyAie1lWvSKwLJMQCU/0GovqzW/lLbYnBzKHmO3d8h/TpUaJLECgpOELpSOLQ
 n078mPxEzRUsz8jaAwOF6Z97cTEJkLUtOvbOdB63K+0G4+GWj4weWkIUeQMHYHVcqR6L
 J5s0bBr4Xtnd2spR7o/0J805G/wkxCoQzEmJ8e3UPWTVg/IyWWMICLZ4Pej+PUg6lNSY
 rhcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090557; x=1796695357;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=w3+sdRv7a46ecuzIDvfdxLz7LXHCh5iJNzlZkr3HXco=;
 b=OvYjLaXseXJhFCN8uCalKHZ+bbPOlS5obEl0PNdZUds64wLkZtt7Mq3rJnJv1UGSbn
 aCNO/UXk/Woa2AJBlS9KssoUgtHAMeUrmy12kCre58oW2fB4/buKc5E/eVEOQ1GBPtJA
 sUVOLULXK4CLpdTsCRQAoMukNAkrVOl7rspUIq91RkNhyuebpEGauQHXYPMIL2UXPrxo
 Z5RsWO3AobiXm1VnXm9+8fkRHD/emYetYAOyaa3HEuAOVef62X6jlEWOf/+39zhQJRrL
 /IgQnPBH8w9Q9S1N4fRPGUyObWhHOa3KxZLhMq0DvBgwDhyEcwwhX0guyzYudwnBlYkN
 38mw==
X-Gm-Message-State: APuU4Z/Ap7rKD9Xk/dPfB6LUm+peC/GqHsfDHAEKed484p90tSZv/DoH
 nl7LxBpInkKeyd1mj3Z8VqvLmlcbstQD9e8+knT3zn4icI3NL8qZ+Y/nhrJWkhD9TB4=
X-Gm-Gg: AZFdTZcU4FfV0ynFertUK/WAPU4PoOVPr0ggOIOCcfb8Yb0vQfCHh3KndP3dVM9cXF7
 Xj8NxlzrfrAl0NzJf2gyOv3hU0XTA2yR82wCZE3nxBQtD2lU+r/e3dOx/eABoN9Fb09C21AIQfw
 ugZ83a9TbiQKR0XHdEvf8460Ui5rco107Bkj88mzcQIkB7aIiwabn3zd9rSGvJAbRl/xoGpIFhu
 xm99Fx91wfY4x14IYMV0TI3JqhWwuV3K9wyCUevgxG8pVSbl4n13n8k6kOhFMmWUd/Y0K7rY+Og
 8CJHtj0P1audNJ/y6ZwUO0VvEgIPPApXkHGCvmQ1WBFarmJiYScaXpB/P62VoPlaSTkZ1P0o2AH
 8ao45otDrhq2iCm9l3F1GxiIup+ad0qQizBQ2Hi7TZ5L5FMz1Bw60SnJd42LdaveVcHmE/tUjeW
 RTzt/OiFoI2m9I36DfnZ6bgPUQwtuJcOuw9XBb6SQxY6DHLDmVkc9cTZa5EDl3OKL7hNY7sxKZw
 d4TT/2hfnqUCmJ+ht3mfHvKRkNgmZLvv4Z6cCNfr7G0E3IqFs994WpHnILMZn27X5Zesjqyi5C7
 Jban9mxTaWQyndvr+J3xm+fxZ/o62H7sdqazLzKBfzw8FSqFUjaa1MPOQnEMfIkInzixu5Sc35a
 2lVwdRwIjtd1me7rgvMingDxUPGwFqaesmzGy/BoN+qL06C1uvBnnFuw3Bk4Zi8rdG6LyBG7xxC
 L8GSRAQEJ7A00lPDxImub6LXwolvB1k6J+QFoL52vNhP6/WJxvE6WqR7l8NMxzI4cAtbdp6khTT
 XHPDXiePpiKkQ1aq70z/tqBag==
X-Received: by 2002:a05:6870:8104:b0:4ba:70b5:3a8e with SMTP id
 586e51a60fabf-4bc8327877fmr33680660fac.29.1796090557467; 
 Mon, 30 Nov 2026 18:02:37 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:14 -0700
Message-ID: <20261201020116.1873731-49-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-soupsieve: bump to version 4.1.3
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
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-soupsieve/python-soupsieve.hash | 4 ++--
 package/python-soupsieve/python-soupsieve.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-soupsieve/python-soupsieve.hash b/package/python-soupsieve/python-soupsieve.hash
index b9d6995ca5..66201f1951 100644
--- a/package/python-soupsieve/python-soupsieve.hash
+++ b/package/python-soupsieve/python-soupsieve.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/soupsieve/json
-md5  51eb4768c710a5dcaef95fdc24d23034  soupsieve-4.0.1.tar.gz
-sha256  7621e3c5f6b371ed2c5eabaac5de300ac3d66d05e6d7f34783e31b63c4f90c75  soupsieve-4.0.1.tar.gz
+md5  127d0a9580ea758fb34985de08659713  soupsieve-4.1.3.tar.gz
+sha256  13f70186c8f40bf8d0ff7bbab09a18fb149600b465269207b5e5b588f55fda08  soupsieve-4.1.3.tar.gz
 # Locally computed sha256 checksums
 sha256  76a0acdb98c3a63681e20b6f096699ef8cad5fb35d56eef8387e0fa71d797a9a  LICENSE.md
diff --git a/package/python-soupsieve/python-soupsieve.mk b/package/python-soupsieve/python-soupsieve.mk
index 13908edc41..c496529605 100644
--- a/package/python-soupsieve/python-soupsieve.mk
+++ b/package/python-soupsieve/python-soupsieve.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_SOUPSIEVE_VERSION = 4.0.1
+PYTHON_SOUPSIEVE_VERSION = 4.1.3
 PYTHON_SOUPSIEVE_SOURCE = soupsieve-$(PYTHON_SOUPSIEVE_VERSION).tar.gz
-PYTHON_SOUPSIEVE_SITE = https://files.pythonhosted.org/packages/01/7c/a64eedae0b7776cb9602d2da9cb8f8caae8e1b4c1da5e8e87bf1e68121ec
+PYTHON_SOUPSIEVE_SITE = https://files.pythonhosted.org/packages/82/77/d59ca6aa338bdd8d880234d15b7c466cb176e44502899a9df81ba2e13cd0
 PYTHON_SOUPSIEVE_SETUP_TYPE = hatch
 PYTHON_SOUPSIEVE_LICENSE = MIT
 PYTHON_SOUPSIEVE_LICENSE_FILES = LICENSE.md
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
