Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E35606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rxRTkExt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQUJ04p2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 02BA660DBC;
	Tue,  1 Dec 2026 02:02:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 68BwIw6mySLF; Tue,  1 Dec 2026 02:02:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1BF6C60D96
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090555;
	b=N97K12/tJ9lZ04kJoYY/byMOTL2iJoP1gn6S7XX3nZStXsu53IaI4jvbQPEQIN6TwB47
	 E3mi8n5dCD0TEBwXJ8fpODaWtrM+hiuqtXLkr6oRebGWltoaNkCL8VVeKsDq4ud/9Bk8L
	 whSf7MgL42MYRzxKWPjBY5hGBASRWNNu10WWQCzYOjSVy8JY+a0V39g4RUFSMVwJsekyr
	 8nZP8VlmiXsu44iPvLCaIo37IlskcYwB7bqKqPZ0MsbqbC8ezIlo9G6BbRZYsCvqZnVAW
	 PHdiMvK9gLAvrypl1SUc3DmibTsEZ4WDODINxDBtv9m+SFQ1WfFCXtwXxxiLZlaxHKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090555;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=7QRj/8LnT9hiB+CMI01GemzpL0jyRw2IVbQzkQD30FE=;
	b=TvSKrYxYsLVtyuOtFlhWx3TuFcBIZOc7vVfLFBBYhUcfLmcDc7IOfsNw0jsUYRxln6K8
	 M2+8zxjaH91MCpk+Wk0CUatlVunvcBncg2iZK+nrDhez4vTozvQcy8mkOtKTja+otRCIj
	 foJo9MBt1tBlW9r4roOAUrxjVJkLsZbLRdcybgCRjL8J4f0tsRNSTdZIp/bg50dLULitu
	 g9MXHdP4NmQTTDiHPGryTTqlBKVp/krrxa9SWR8VbT5aK1+FPvdbgomz3NU9N4o8JYQvF
	 3xWu9VrpTBaUIHZb8MbpEmOXFgV2H6NaUwCRje1kLGUUkfsEwSDwnI8fhlVliZfq0IQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090555;
	bh=7QRj/8LnT9hiB+CMI01GemzpL0jyRw2IVbQzkQD30FE=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=rxRTkExt/qX4vn3XS9ZwG7AYgueUdILlIyHMMjSuPN83G4u8+kbMuw69ZQdkPANoS
	 KyKRgnayO1yvlLJ5wYOpXs232NLz9M40fcib56BlsOI9NQfaZdyGICh/A4V8ZeUeaj
	 1g+KWZo+MWI0N1lCsMXZLvJ6brJvIoE0ygQwvR8+Gcr7Ypqy/fWL8g1/z6itgtpfbZ
	 B0zz4UQcCO9ia5HUGQNipjWmsfX8zD23x4GqpryJxzKu7aYiMP6HhXAqijyenIoLOu
	 t6X899ORSanhXCHp+3MNf3Grt4yt4dF9yeldMhqbKNi+6NOAq/TXyKB3Oq8QWxc40o
	 0d/D2VCO9EDyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1BF6C60D96;
	Tue,  1 Dec 2026 02:02:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1FDE5325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 05B8240755
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ghl5f4DQlIuJ for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1AE724074F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c33; helo=mail-oo1-xc33.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=AQUJ04p2
Received: from mail-oo1-xc33.google.com (mail-oo1-xc33.google.com
 [IPv6:2607:f8b0:4864:20::c33])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1AE724074F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:26 +0000 (UTC)
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-7190d9bdb2cso6838089eaf.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090546; x=1796695346; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fzRFSANzk2ldXDMZwFyP0YuzhqpBMhWlcfAbT1Jyf7M=;
 b=AQUJ04p2C/6w+34s8wcHtt3YRqFXIvkIr86ufY4PtQfhNukL9eUTnFGW9PyUMHIar2
 lb62X0uFt+UFvkUlCvxWnsPCeuWf/Dv9Ek7rGG9n8hkDQFD3AjzPVIaEweZsH8Hb6zcK
 eo8QWyj+5Tqac3uCZtd9SjBDPzWjXF0JZ8qQDaQFlkFZ9QheI4+3B/Q2pO6jNyJmcV0w
 kpS4ZmXvybzA/kW45NwnOHg4LnqVhdXu/wEdHZH4AWeVRxzMeWJDzihrmso16xT8CDjw
 zy6pvVHxvU/56cT3n9pBghvoPzRNKrsWj9nHigGCaYjnjhpHLo4e/Tlp6SIcLqVwa8sk
 dLjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090546; x=1796695346;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fzRFSANzk2ldXDMZwFyP0YuzhqpBMhWlcfAbT1Jyf7M=;
 b=UR4DvZy0C507KQ+9hAPyAFPxiWM50l6G3EC4QspTB3vFHTqGkTphFHia7psITLRSAF
 i6Yr+RiIdS+stTaG09wwWdUVaowqMBsD31eZtLFV1syilf/Z2wmrcEw+JUrw9DPCL4jZ
 scjzM9moHhYeloQ9YVzkmxyMm5vOHm67OK8AsEHvQZzZGlgQ9znXeKLWvDlr+KKydyC6
 36YcQ8Pq6mCz1r+1s+dUxgAO2A/2eBhnrFCo5O0vvX8teUJ4I33EaEpjamNBMTSha3bh
 0aIssUrFQ0l5r7HdI68q47GM//IJMHIjPOxUh3n2AZIeXlAcQjAqNYJsf6Pai4rWSJl6
 WR9w==
X-Gm-Message-State: APuU4Z8Vayn9q3Fn+j9kSWTO8E6aajM1JUdiBGNofMZ2IwZujA9RbHIu
 g8QOyHON2OEHDOmBChVNuxXduIi9bZ3KdwxBkqYx0E9GXaz0o8iXUmwLJ/a+yxZCY18=
X-Gm-Gg: AZFdTZfYhHUEc0I8Iq1SX8XCEdZDw9HLxsnYGy9HMAO2Kc7PkxJeSZBS8Wjz4wIoMDS
 u6ZEVqqWPhQguaRUOA5UT1rpIOxnOPYUqJQNsM5bPcP0s6dZBpHxGOPHahNoH0c4AAxwdOlwn75
 PTOw6p5Zk6x+trkgWjM0DPWzDrzaBiRaK/ATogTOJsXGJlpSp1t9ZsDkEJKp0td3jIr8OsJw3aH
 QKa+DBY1uFao48EG+Bls43AEO/wEuAGCh8EzAM5kK83JC9CHzhqNVt+Ic+Ue2PFz/hd37J4fgjM
 NzWc/UcbvtWqcT2iLiJAm8MEMAS3neyDKHAaBwAhsJDHNei1+kX+RxtKwKj7yBOOyTx/kI8tAwN
 duiFseBtIswf4xOmEesSpyRZoXgS0NB6L3gGg348ZpMYWNbkKYWpGh9gMkvKnf+efVdjlaw7KhY
 LthpoFmHm+IzWk5VekueBC2bU5rce64CstWWPcUuvDPP6TWd6vTo5JWlD8+lNLt6J00kee6NjOC
 bhqdGXTTWXc6ckX6a9apq+3kPIrcf0UePiq2wDPbI0eWlH+daqh4Eaaszc5eJpVUQdeAFPDZKKD
 w84oFbMTm128QCpbv1YiM6tuRsVkJGywkmIp6VwBkCOAf+3EEMHGd+SXmOQbs2QMY7dI7dRBXU5
 I/iFyCsCGcLvvn3yTHlubTlgWg7773wJ3Kf9xroYX48TEDpWVNR81Adna4ssV5wgzKNZptnS/gi
 pDKLeGyoMd9DEB+Lk8Ve/scuMPVnToz19QUxgYCG+XLvatfeDqmpEpb4KnsRPi9w==
X-Received: by 2002:a05:6820:410b:b0:71b:8dd:7e8c with SMTP id
 006d021491bc7-71b394899bdmr26440032eaf.28.1796090545687; 
 Mon, 30 Nov 2026 18:02:25 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:07 -0700
Message-ID: <20261201020116.1873731-42-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-redis: bump to version 8.2.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Grzegorz Blach <grzegorz@blach.pl>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-redis/python-redis.hash | 4 ++--
 package/python-redis/python-redis.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-redis/python-redis.hash b/package/python-redis/python-redis.hash
index 9df2a4f3e0..413fc93aa9 100644
--- a/package/python-redis/python-redis.hash
+++ b/package/python-redis/python-redis.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/redis/json
-md5  582678e33dbcaaabc7b0e54acd99632f  redis-8.1.0.tar.gz
-sha256  6e1a19beef9225c83efd689c7e6b7da2d5215b1f42cd13b7fc3714d0a09c7b25  redis-8.1.0.tar.gz
+md5  e9db88e74d997199da24f8d12ba38796  redis-8.2.0.tar.gz
+sha256  58b1493d83ba8f0e3ffe6bd781194ca5c01c91267ae03d29c1087b0b3c7d79c9  redis-8.2.0.tar.gz
 # Locally computed sha256 checksums
 sha256  a57b250a5bf03d7afe55b74063313f2adb7b00d546c0ab149a89398333fe3cc8  LICENSE
diff --git a/package/python-redis/python-redis.mk b/package/python-redis/python-redis.mk
index 6695b65f62..cfdf19ec99 100644
--- a/package/python-redis/python-redis.mk
+++ b/package/python-redis/python-redis.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_REDIS_VERSION = 8.1.0
+PYTHON_REDIS_VERSION = 8.2.0
 PYTHON_REDIS_SOURCE = redis-$(PYTHON_REDIS_VERSION).tar.gz
-PYTHON_REDIS_SITE = https://files.pythonhosted.org/packages/a8/99/604f0b666d4c616d891cf77ebb9db6bb21601344c051aebf1b72b9ff915f
+PYTHON_REDIS_SITE = https://files.pythonhosted.org/packages/10/8a/408dd829367bb62972bd5d91bd8cc283c24c8344f80a880d4b3901ce43fd
 PYTHON_REDIS_SETUP_TYPE = hatch
 PYTHON_REDIS_LICENSE = MIT
 PYTHON_REDIS_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
