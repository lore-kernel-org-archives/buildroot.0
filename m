Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B211606A329
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Kz4+WMzF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0nDmA+8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E2BB240C6C;
	Thu, 10 Dec 2026 22:39:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IctilaVO3Tcu; Thu, 10 Dec 2026 22:39:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0EA9740D8B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942344;
	b=OkxX89GJmqyNdwQx2blA0nTnNe0KrYeYq1+laqqXGN1YcBiF/Oln45N59r0Q8U9vU5vj
	 NLfjEcnmRZemdbWOSVTuH1H7LY5E64dkB/jSc75xMFKc8+BQdUl3KKTch5VTL51l8ckSE
	 LA5UDTEUCLZ7w+IvJCNLJA/DW2XSpetIe3J2btYrRcHCw2SYFDvDHDwfPrgABlVYrPqfJ
	 KZNiptjZlW+Q54Wc+uSlZ95+fbyFFpe5MPco8t/s4UAu7deTKCTgjbHlnOyrAY8W6jaLR
	 yMDsx8ndzIE6b7b2P5RWPqJ/v9pkL9CaxwV5kziKiPOXZrlD+t8ns956EnBvf6xF/KA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942344;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=dandM8KlzJdgQWlDZU8eZh64V/DTqmq6MWzw6yoeCFc=;
	b=gSPVG6BpZwv5keChYrbtuDy+V1mKmDAGCyll+keL1hb0toq9CdTAxxdah8B46bajjQqU
	 Yrm77/9ENkC6yEYXUdNqfGzIScaAwhgMDAot3AW7s2HhFexxh0eZGSOI1t37mFztXWN2y
	 LbaKb5T0LOKnQnGYJ18Zcyu1+YzSpkApnmhQOp3XEGCDius8j+ophgiSoR3LrzX0OrNIP
	 1Eegoeo/O1gdW5TEbHfkXqUWk5nSEVD3+M3H4GS7RaGxLODc7ZKbZcSI1AGKhCmcvCvl8
	 UUKUQLggZxKI7Yf1oHZFe4RQlO6DEapVzl//lVSKpIQNsWdzrTqO5ld3dWFG+0hn0Jg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942344;
	bh=dandM8KlzJdgQWlDZU8eZh64V/DTqmq6MWzw6yoeCFc=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Kz4+WMzFhF3mmIt+DKwwEiMEjVuh0LOBAxgmQxhW1WMOXcOP5mzas5lDsdny/Wbj+
	 tXPLXWQhSZ0UVI3ELZGxxSOqTy6e2xELOFm53+p3QPcrme7pI2Mu/tHF1XZbRauJM0
	 ZfJnRrtOoFn3MRvtRg6/sBasI86iBph5EGsKeeWTXZ4mcfPtGE3WduobocMY1ScIMy
	 Da1I2WRqTJbmYE9S4gAsoGj0pkITF/0m+fZhbjydR7WKC7oixc8oW3Elo43WW0mBsG
	 4ro6ABS3yPn58MZuDfqRIpzRz/KZaClHEz7Cwe13NDUTZZrp1nC6XPq783ZLyyY7nu
	 nS5HrLMcSVHmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0EA9740D8B;
	Thu, 10 Dec 2026 22:39:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 39DE7D3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2BC2060B64
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lLeT1xw4oos6 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:38:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7036160B5E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::332; helo=mail-ot1-x332.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=f0nDmA+8
Received: from mail-ot1-x332.google.com (mail-ot1-x332.google.com
 [IPv6:2607:f8b0:4864:20::332])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7036160B5E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:58 +0000 (UTC)
Received: by mail-ot1-x332.google.com with SMTP id
 46e09a7af769-864496f9cffso37319a34.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942337; x=1797547137; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=TdhHa0km/DhOWQ3mEfNTKnQEkrhjfXcc6at+dzk1Z2k=;
 b=f0nDmA+8etmli/ILgSx2GLULFbyQKKkC5nZh1NaQac+ueStNqcG9ldLwgfB1O/kVKJ
 aL0m+emAB9PFVVg3WfZZSZbo/mo+wXvkEjkAoNlpqXkm0y6MZHmM+j6Mb9jM1x4SjwEB
 M1iNMVgFpbmAG5Ntf/vMYo9jvaO/PG2xunVtsW0nfd5/sESJ2aw5qQblNw2pCEdnhpNw
 +MYC4ezE4dIr5i00pBux76tt4ceXgMLq9k+FZ55mWkaxOLECsHb1BCrYypk/w3+4D1TL
 HHkM5cxpO9lgRaIMqv413Zv705J+CxGK8FthvavJ5iSKEIYsf4LfLQS1AqqVk/Op7mmf
 Ya2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942337; x=1797547137;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TdhHa0km/DhOWQ3mEfNTKnQEkrhjfXcc6at+dzk1Z2k=;
 b=g0dAiP2DjoG4mcsuVD6uEbbUtH+sT3+ByE/mgGCkdMO+I+8+XxC9zo1HhLMCmixcFy
 bgkd8pMuIRKXiv759twCsmRCJimxYrjHMRbcYn0ICgoJbTtIRN0ShVbCe88591XMw3pz
 hSwvFyVixKH0LXHnNBH/NZzNkeYQcQeGR60f651BuyUoeU14HooWuDRt30Gx+Fsax8mY
 /SSLgTgT30ouJNRRCoYh7W1QqvQBIGAr4xDOopXyNyY/F8qe+n0c1n1qXK0q40Zv7xWx
 TRC8IjQuDlvUTme6M8CCMU4Gp4JvSWW4/3lRvnD4Y+07S1yI7IwMJCieytelt1aSdtyK
 nRMQ==
X-Gm-Message-State: APuU4Z/+nnmMzWaeQ0UZ+bv3/SEmx0xEdITQgzFJl/SwgnIF9yB2+BKB
 NJYdsbtcYuZ8YK8B/8OZRP0fdYYLNv5E/h2UqDnR/P/KyORC00eUivz4suz/YfOdahU=
X-Gm-Gg: AZFdTZeeQcqAH6/BSRZ4lQmBE8FdzMtygCu7eGmWy6ze/iWoyNzf4lli5OAtjqcO5bu
 UD/Is91xqLwNsyE1wwk4j2zDIL6lnOijdoBermwNZojWMScNa5VYOXFDONwZ+Co2FeBE+FIdxn+
 JLbOsmYuE5flaTLi8ZtC/gLIzoyrqZuGDSZWyIAOl1spfExkRZZxtee4Z3p+Ezv/oSIDTgRCcQf
 0AoU3tJUA5EgK9wSr17TXx5riATQ4d03Lco32u0VnMKjGzUqUp++m5PGjMssko7e9nEnu4uhH5P
 xr3mGPZJZ7Egjg5ZZSEOp0+5lICdGyTZt3fpWAmWG5cVHAj6p3ng8kJsd5VhJtrZrGqkgdpTwjb
 0JIVy8wI5eYIlsl0ApB++tDjsm/agV2PZTOihyQk1IQ75pXbkH8BPauQ34RDxfFR6FYKQFXaiMs
 pyYAc8VSrxNLMBRDWxdmYvDu/CaCA3O2qML0rQHfBaS5SkJvlzUL6Vq7CqAhvpQOgUfe1P8J8cW
 /dWLSzIOjAFOqud6HylNdk335DJiIyRZGRaOf8BLaB21qG3K+cjYmezH2gHK6VRHinPOtPHARgN
 8oR5lmshtpHURSSPnSvxiYMlaB+Pj3UuvdO/uEXll1z+45Z5DDGkHwl96QaXA4FhIQ5FXwyRSLW
 1aLRngXEPLDEnq/L3UNyc1sgym8SM5MuBacn8KatB8Mi5Q5ICVb1zIH0xkvqZ+pd8wHa6GZjObL
 N7+6Hs/PBtfdCncBgB/AvsSq27AAJqDjVu46UjnoPa8t+heaznaJE54oUBoNrA4VRldXz+vRpVW
 Z68eqWa21KrAhg9EHBln85o
X-Received: by 2002:a9d:645a:0:b0:862:8871:5bd3 with SMTP id
 46e09a7af769-8645cb693c2mr333872a34.37.1796942337306; 
 Thu, 10 Dec 2026 14:38:57 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.38.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:38:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:25 -0700
Message-ID: <20261210223840.3536640-11-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-glslang: bump to version 16.7.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>, Bernd Kuhls <bernd@kuhls.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-glslang/python-glslang.hash | 2 +-
 package/python-glslang/python-glslang.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/python-glslang/python-glslang.hash b/package/python-glslang/python-glslang.hash
index 10ad80c387..74489e2183 100644
--- a/package/python-glslang/python-glslang.hash
+++ b/package/python-glslang/python-glslang.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  9c09b901149c729df745057dafa815278aaa101b84d2b6e14f16a42de52f97f2  python-glslang-16.6.0.tar.gz
+sha256  68b6beb0d4575fdac61b0530a46a427993543124f751fd08954048b4bf6ec04e  python-glslang-16.7.0.tar.gz
 sha256  17e70c676e1521ff3e4686f04a2053d93a7e28a33be8de7ec37ab0ff72feb677  LICENSE.txt
diff --git a/package/python-glslang/python-glslang.mk b/package/python-glslang/python-glslang.mk
index b4eef71ddb..c1d08b25be 100644
--- a/package/python-glslang/python-glslang.mk
+++ b/package/python-glslang/python-glslang.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-PYTHON_GLSLANG_VERSION = 16.6.0
+PYTHON_GLSLANG_VERSION = 16.7.0
 PYTHON_GLSLANG_SITE = $(call github,KhronosGroup,glslang,$(PYTHON_GLSLANG_VERSION))
 PYTHON_GLSLANG_LICENSE = BSD-3-Clause
 PYTHON_GLSLANG_LICENSE_FILES = LICENSE.txt
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
