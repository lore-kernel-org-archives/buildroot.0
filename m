Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C077606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GHRUKM1L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CdILKGD0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2E045607F5;
	Tue,  1 Dec 2026 02:01:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8-5GGWbZ4G5O; Tue,  1 Dec 2026 02:01:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 44C94607FB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090481;
	b=p0ZPT2zVcY3ajb801Y1Kh3Anu6gaCyHIyY+rtJmK/KFgnngohrw0HVhLBQf3NA95BNy5
	 Oj4fW9ua5dx3uhKXQ7uPdeK1V7TULtlZqUeupZgJ+1pSSg/NMlaV/u4UAdDpVmN8HUG9c
	 89V3rCVLLi79RPl/7ONZahXDiQcL3EFBR/0pJ1+FD+20yrvdQxXwrZ++ZACeXaIHFPKdk
	 z5iScMPCIqV6gx8wKuIgT4DueFMjlTkgMKDk+bN1EuAcOPPvb8kkuVed0TSIRbvNSNUCx
	 J6RPwuzsD/drEj0S7AV8MiQFIeg4M/tyWqSkQrwfZvHESqTzZjnn9neH5rpjkf5yRrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090481;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=iNn1m3KHP1oVcSPU2Con8+eNKF96zJvzpMYrgVZKcfs=;
	b=W8UTniktyT1a0qQ1vCCVhXHMpOa7jKmdRiqhK2XnfD6YsRbk55dmZQS2WgPEL1FtQBvt
	 TnG2LH2ADcel5m88M6s/V24X7zFdtA8kVv43RI/Zl2PzfCajpndE5GzbsTxJGIyG43Yeg
	 l03L/4SLwi1DJnfyVvQ4xXcZNt+Ac3ODi2Gg6OKMrvT0cCz86Pac7pUs9akBcsc84LyLJ
	 L3/mnGJmj0yUB424v2v+ZaBvAcUqwWGS2k9JGwFo5UiqunRmrzbL9/pywF0ojTq267Gpl
	 Cbzuyi/0JxiSp6pA27titwDKWdCkjNzxbD4sKtY/4hbFHhfNODTfk/kuz6iERriM6Xg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090481;
	bh=iNn1m3KHP1oVcSPU2Con8+eNKF96zJvzpMYrgVZKcfs=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=GHRUKM1LuoTPy9lCX3rQosdFh9bmF0bRfg/DUGPL4rV0NyG93xlggEwpZjslEFGs8
	 SnIfpwiVIqhRW5N95/k9KleS+Vqblrfbg7v8uH9Gihn6F0o13q8AL/hVneXtdB/wy5
	 mPl2pSGSSMwUWBXtrU3mphIMZaI4YJ07eFcfWtqlrXA2FN2q5BXrT8K4JeUMg35fvs
	 hhV+DJY90r4hKcu8HxRotXFOwv9njOz4WyQBg5U6RrjxcjTPz/0AyhUyTbiUJawR8k
	 SnKnlV8BKhltjRK4Em0keoKKaHop5oYlfd6m0PJXyhZCnW//ZxaQIDoDY37552Gbhr
	 jiLPaJZ883yaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 44C94607FB;
	Tue,  1 Dec 2026 02:01:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4A970D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 26A5E80E2B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TmlcRczedFG5 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3274C80E1A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::33; helo=mail-oa1-x33.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=CdILKGD0
Received: from mail-oa1-x33.google.com (mail-oa1-x33.google.com
 [IPv6:2001:4860:4864:20::33])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3274C80E1A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:18 +0000 (UTC)
Received: by mail-oa1-x33.google.com with SMTP id
 586e51a60fabf-4d3796f9f13so1439387fac.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090478; x=1796695278; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LRbXUKlDG5exG4ocrNCYLZowlKmFXTOSktIeot/scc4=;
 b=CdILKGD0l4rptn1/17N4rt0xtsjiTTiEsQdCuWyibiDz0gMQCFtkzG00ihL6h74+OJ
 9zMo8vdhRJMg4EMFORqJSLW+lsKbXL+fZ5h5ktQk3pckdhD2hOnKXdBfwHhMgjNg20da
 A1IJ0Gvb2AjPpn0iYy3tGkiwWGmw2S3L74vdrSpHC82SjA/2RKF3tk7PHFTJYowxH4By
 o/27CbOLx1NfOZBb2nRpEvw+THKUclUCJzal6eixV0xmlFuhBpC6VeonC9LtTVVR+oB/
 3zo0iYzEkU8DtiIcvv0yfpe9vvJYB/66N8k8chgQ0NTHaOoYz6thYzR8LejwnTyXuZnD
 lhNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090478; x=1796695278;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LRbXUKlDG5exG4ocrNCYLZowlKmFXTOSktIeot/scc4=;
 b=sMoJ6nFwpZpMNOD0UDm8QC2/KoCE4fkdcF30k0r2ysMrPN4ZTpJGwdoOooozvAlYDK
 cHWp+asimECq3Pp7Bt5puKyxx6kO7Tkmp3eXaws0Tdvoe4zH3sq3179ukcxo9J6LAqtC
 Ugngae/p2RVkjVIrTZJJifHRYdL74qFvAgC0RozuU+T40/WgtSq0t3Eo8T8fVav6LaBQ
 atcaSDDmhwADjrzLH2VRPaMYHoTTgUA2cedm0O0e/H5i2couY67M4GDSuP2HXHH5PJy5
 49WNCcG6W+oRu3ZieTFvythNK10p3WKUSS7CsFFOUiENichGLn171ZgHtLxYiBoTpaIM
 kPBw==
X-Gm-Message-State: APuU4Z+zePkEYXFGunOVZUmmgYA1gAdoFBbFfjJWRKcNyX3IO2qL2V75
 fjrhQftHOa0RxolCSMQAEg/BQf7gZfzSmz7VhMD4ZOpqv98drHFwnt/5xcg3GcPx
X-Gm-Gg: AZFdTZcDyh+i7zjNtPIE72dzBrbjUahlAE3mUia28l4+2zTiwHdxomiD/Kbt9IEWVky
 2Sef2QNc7b+Doz9jS3R+5i1DLuxWLLpG/Zz/MCmKCcWBwfEsAMhpTQl++MhkDQwTwjLys/EfQx6
 7RzPeY8Y2+bCCBm1pF+/canSb3qXftXLvNnsyQG8O8o4d3W2pV1N/TGmMmIBhXI9ey95HtoXnI/
 Z6gjA/0agDSzBEYpkTJWGZLv8cHcfdVH6NKcc6HaBlexbKX8Lh+fqgfiHON/MFUiLyOn8or4Pi0
 RhQfTQiW9oodMb3jGOqQhtSxuTao5LRU3Kdix7KzcLOgDCkqNIYFJN3/xOo8tz5nx2240MKHhyp
 J70wAft3L81ReAVyPPTIESRy5bp2p/U5aDqKnvUZ2gvoDJhmdqVnXWtQEneU5Nj8O0x93W1PqU/
 M5Vea1D6gT8hZOV5SnI8yNvqKnJ/xBqmsRVAW8BfPS6emaKJ5rHRdJaI9K2C+vJnmKj6HWc3/IX
 Y8R9AalHp+lY1k04ZcU4W7BBdQUtkIvvR3JsHJ0b6RkYTnS2fs8vyFOyRqZqiFG1UtTkj3TvU0I
 LozUtTDKn+06KJLIh3qE7vB6QqtJr+ah+a/UioI0rze0LhHZLy4pOZiZ5iJuHbxND2PWggo80fI
 9tXFDMqpjjM+fkEEGrI7jzLBArRpLGWP/yeZdoQWuGdJqpbi9vUa9xgof7K4ceUoBmEL7BP0WW9
 bPsUBXwnrjha6jO1DPqf30gizoS1UKmpokpZyet3Hj07TTylRnSF2DeGEvcF31FNW21GThc7xVk
 Fg4
X-Received: by 2002:a05:6870:b28c:b0:4ad:64fa:2c2c with SMTP id
 586e51a60fabf-4bc7bea8180mr31036345fac.7.1796090477575; 
 Mon, 30 Nov 2026 18:01:17 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:26 -0700
Message-ID: <20261201020116.1873731-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-aioconsole: bump to version 0.9.0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-aioconsole/python-aioconsole.hash | 4 ++--
 package/python-aioconsole/python-aioconsole.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-aioconsole/python-aioconsole.hash b/package/python-aioconsole/python-aioconsole.hash
index 97ecd1a730..9b9c399c76 100644
--- a/package/python-aioconsole/python-aioconsole.hash
+++ b/package/python-aioconsole/python-aioconsole.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/aioconsole/json
-md5  b1f49c48b6652fbc41e67b946879b83a  aioconsole-0.8.2.tar.gz
-sha256  25cb5530f58f7ab431e9af84fbb5417178287b6c3300d5b1185e3b129a227cef  aioconsole-0.8.2.tar.gz
+md5  1bde68081efe1b6b4e0dc8f96bca2874  aioconsole-0.9.0.tar.gz
+sha256  f60483fc28b72789cc092c2738c30a9b63cd6468ac4092feffda997d6ad91841  aioconsole-0.9.0.tar.gz
 # Locally computed sha256 checksums
 sha256  e1c0ad728983d8a57335e52cf1064f1affd1d454173d8cebd3ed8b4a72b48704  LICENSE
diff --git a/package/python-aioconsole/python-aioconsole.mk b/package/python-aioconsole/python-aioconsole.mk
index 13b0f8eea7..0f1a2ec6ab 100644
--- a/package/python-aioconsole/python-aioconsole.mk
+++ b/package/python-aioconsole/python-aioconsole.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_AIOCONSOLE_VERSION = 0.8.2
+PYTHON_AIOCONSOLE_VERSION = 0.9.0
 PYTHON_AIOCONSOLE_SOURCE = aioconsole-$(PYTHON_AIOCONSOLE_VERSION).tar.gz
-PYTHON_AIOCONSOLE_SITE = https://files.pythonhosted.org/packages/76/4a/71f535c85991e18e1626429a283d4fc6720053f38211affa888809089ded
+PYTHON_AIOCONSOLE_SITE = https://files.pythonhosted.org/packages/7c/89/c326812c036444aa9adc32278a0dc6a73d2af60d2a460ac604860d2c431b
 PYTHON_AIOCONSOLE_SETUP_TYPE = setuptools
 PYTHON_AIOCONSOLE_LICENSE = GPL-3.0
 PYTHON_AIOCONSOLE_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
