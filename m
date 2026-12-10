Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F60606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TJFj5Uyp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AwYx+I3l
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B27FF40E4B;
	Thu, 10 Dec 2026 22:39:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c7JyD94if0SE; Thu, 10 Dec 2026 22:39:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 800ED40E16
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942395;
	b=JEf8izsckAd1XVG7wm0L6pXw5WZv1/sK9R8vzrSZ66OGiSyhMSEnBxxDRzg3wRtxKhIa
	 4cE85aPxmmLe7Bv0cT4kTNZlwDcz15ihoAp7nN/jpRSRhmZXjW/1btSIC9aiBsao0rvMj
	 QpgQPO9uruyOw9zB8cJCZ4LxE12oa8vCh/AvzjF9GEfHt3Q94GZ90b4PxqA+cPCjdGDsG
	 9Kh+grC05UU/E4NcSTc/+CMbjiy8vaj0BSPbgjkprtlEzcod6X8Td3/MDDSdeUStLQ6UM
	 StmVjGtDBpVlSqN6vZU/NYQXdzBZG2LDaHMUXVmVbLlYIVLZrMJGKbPmzhy4ZRcf42g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942395;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Vr7ZucCc37orXAaM34RjTHHlj0BQSIVM0hOe8jbAm+Q=;
	b=OFTgPjuO84YS6F++mVWuYL9napr/B9zuOF3FcaqOSCWIDjUcf/NK71RD11PxhMCKAFKt
	 b3dg+WghLQamwDkRUw5yQT4yL/2x4svvybezYzd3U5qlVjl0GhJb1WpxfY7bbl4Z3HiXx
	 +MuFzY6huHbGQUVElzyuN+GhIx6stBHy/5/f/PPXlKAlyPetHKlZPnyZ5AAUFRcT45t5j
	 wxHJ2d9kYX3plRKpFafJiQwEfpbWXpBsK4qr7jAD7iEaZEB1EGiLPlKnjMzIt1raMKuPD
	 c7NMBE0IimfYTjjaIJDiQmdtvuoO3ZVrR/oiakhH60pImkiWyWoLfeCfofNPRRt5kKA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942395;
	bh=Vr7ZucCc37orXAaM34RjTHHlj0BQSIVM0hOe8jbAm+Q=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=TJFj5UypyhZtgtK7ve8o9oQhnQTAPLqeV0V/UOFL21LbIM7dKKpiRQSTuGX38VEQS
	 BwGGt0Jqsme5hhxLkc/nqDKGdB6RwOWITwnysxcAp+KWyZYKi+CyblKssnQ43z0/15
	 1yHGTdXDdJL5psZVSzYhA9hM4Mt3VUN+h3ph7/iURMPUIxadEoSLtlIMdnmT5aZsEF
	 56h9a/vK6tLNCOUFwNjmB0ICiYp1t7MPJedhmVIXNvslVasKZs7K2yvRwBu26PNpAx
	 Al6SRCECVfaOxRCjihZo8TA9BAmSRQ0WOmlpDHu5GNxrAQowC54VCFgKfWIiDmTg/d
	 BrlHUp5d/uB5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 800ED40E16;
	Thu, 10 Dec 2026 22:39:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 640B8364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4AAE881F9E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X76wzmZDOTdu for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3F6DE81FEB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c30; helo=mail-oo1-xc30.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=AwYx+I3l
Received: from mail-oo1-xc30.google.com (mail-oo1-xc30.google.com
 [IPv6:2607:f8b0:4864:20::c30])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3F6DE81FEB
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:44 +0000 (UTC)
Received: by mail-oo1-xc30.google.com with SMTP id
 006d021491bc7-71bec1453ddso349775eaf.1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942384; x=1797547184; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=2s1vtmDMkNsvEh/stKX4zjUydTN7i9rl79TgINJ0sY0=;
 b=AwYx+I3l7ixqrHLRfVrSX9F3acMhR6xkd8SKY+v4aEsg2G2Ma9Qf5IrNgg91sefpYp
 VBy63BTLPj9ZM4FmRLFjgWzrZPSA08m+hBnzJkd5/9PmLE5S84bLOr14I/+/LV8kWQoa
 dQvCRgm7g7TLzhgI6tnXFYEiq3tgBtEd/lO1Dk2LNLnsXhEnKslUSjmgmUzbHbBTstfw
 +PF8bMpbyqNnOat1DsWimA/okbI0gSk9Ayd16zIS41NXqt8Lx9eiNn7rg4tne6eFS6X7
 D2nKxwCycJ/6bmrKiclX22YE65lrCnOd4sdEyx2NMfxtmDuCaQaotJhXtuI+nxGsUElM
 NY3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942384; x=1797547184;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2s1vtmDMkNsvEh/stKX4zjUydTN7i9rl79TgINJ0sY0=;
 b=NUv/SujxnN96zfNdaFtBgFFBKqmAP7hL6GtE+4qKX0rdE/ju9aFgiDxY+m4fi8vlgH
 i5nsnlCzC2LqqHpv9cEoPAKiojszNTOv8+0J87yjy1O6TUlQPOlcCJO4HTx2myecC4ST
 TLB7cCHK/e/UO7PXvcA2UDvhtFauoDkhLQEHg39m+W33yAb+Hm7Xk0MIYDQVGQbXxtKz
 yKgVu42pcRhi2ILF0yvoX+jh66QKdWa1/1g2p5rLEAVTSTcopXJJyydWaqnFx0jI43Cw
 XTb6J4H14RqKP5dnF3podhx/mgwju9lE9GVOCFQWiX2Xw+Rm0Is1poKWGaZLxRMisZKU
 LNMw==
X-Gm-Message-State: APuU4Z83zMSRWMx9/f5tn16P6W9HnVx19Zwp7tCv5i2Yr8lTxR9yLJAU
 yCcWTzUZEZoU1dMaMxsfn3tkps4pZ3hnzAjNrHt/vPptpULAm7J977Je9FvzyKCjXPM=
X-Gm-Gg: AZFdTZfNJ4ct9ibH4aGpdhkVLbBPFGO6TZAWD/L40hjSLE6Wy8Cfa1n9FMgkR0/z4RB
 FOjh9eve/lTbIExe+lkYUkIFPGAHlJwOVTkm9PsDkg05dAi0jNYyqdw4FBQCR7CBTLOoB5K7ng8
 WH8rmvFV2uvD8sgRmVMQK+ITPYT8BQGe4Yr7fvzSYtZYTwCe6Xtb2D93qy5AOTtiY5NYnB8rHPq
 Ys6QN0BTe4zkCJVpizPW33rmj8tme4JNOrhZExeN9XupwKJO+M0w9jxRUYnVyIP9ZzW0jlDdi3h
 JH7ucZZ6enTvhJY8vtUrFSjH0SuURFUYpkXPs0caugI72lcG+7KaqGxfVjC146R+IjkzLmhdevA
 g6hn395ZWa92Tionj77d58NjmIK1SWAm6tET828gfCABxrIgkFwKQI91CYBWODYBjAPDchmuohh
 bdtRmmzvfD/IgLZZw7x09KwlSxSxfQdshvMIj1DjxvsZmTsTW/qF1UqDWc6AoWhXhK8XlUsKl3w
 5pUdUPnbYKp3kvW4+f9mpjUw5BqC9COjoMJnzdYoyfD+B3Ix6oUxIfXBasn0Q/DwO1xYsTEGqen
 cvPZtnT/5tvjEhVX3ctCyvAe1YvOeTRL1VU74jWkmEeHpPSo8QdHtSzqgev8XHFysnK2vos7wFH
 m+XqGwcE3mMhFqNiAQuk6PPZumNVFnJkY8vEcQ0KXnsFiT0El/n4aMd5yVi9FCdkRZgyj4GtKYb
 ScmSI+YRpYHA11MR2hmC3AX0T+EBuqRBOrGtCJuJV3Z8lCnm2FoNzjvkBmKhGsXnTQzdXBL6Sit
 cVCrZ69q0LVbLt1pKdOhyXY
X-Received: by 2002:a4a:ee84:0:b0:71b:cfa4:c1ca with SMTP id
 006d021491bc7-71c4cf52ff0mr500327eaf.56.1796942383914; 
 Thu, 10 Dec 2026 14:39:43 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:55 -0700
Message-ID: <20261210223840.3536640-41-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-uvicorn: bump to version 0.56.0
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-uvicorn/python-uvicorn.hash | 4 ++--
 package/python-uvicorn/python-uvicorn.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-uvicorn/python-uvicorn.hash b/package/python-uvicorn/python-uvicorn.hash
index 8ab2232430..78a825a232 100644
--- a/package/python-uvicorn/python-uvicorn.hash
+++ b/package/python-uvicorn/python-uvicorn.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/uvicorn/json
-md5  c069fe14e3a5725441838f2a57efff05  uvicorn-0.55.0.tar.gz
-sha256  b65ae5f0f30cdcbc26a104b93d7d19723aa5f46fec3915a6c247d5795449331c  uvicorn-0.55.0.tar.gz
+md5  ee0d1f6588fbbfcc6d90fad475aee2cd  uvicorn-0.56.0.tar.gz
+sha256  060a22a20146effda0dc29a84b500504a5645f357b796f2e53c075b39c3ca440  uvicorn-0.56.0.tar.gz
 # Locally computed sha256 checksums
 sha256  efe1acf3e62fb99c288b0ec73e5a773b7268ef4320fe757ea994214e4b63c371  LICENSE.md
diff --git a/package/python-uvicorn/python-uvicorn.mk b/package/python-uvicorn/python-uvicorn.mk
index 0c688d92d0..5991ae6060 100644
--- a/package/python-uvicorn/python-uvicorn.mk
+++ b/package/python-uvicorn/python-uvicorn.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_UVICORN_VERSION = 0.55.0
+PYTHON_UVICORN_VERSION = 0.56.0
 PYTHON_UVICORN_SOURCE = uvicorn-$(PYTHON_UVICORN_VERSION).tar.gz
-PYTHON_UVICORN_SITE = https://files.pythonhosted.org/packages/60/32/ed1b49f4eca183639f1048bc48494c8e24386c865dce1357cd108d5871ea
+PYTHON_UVICORN_SITE = https://files.pythonhosted.org/packages/b5/ed/e5edf642fd8ce51f4695d71ce6ac8a3396bf04ddc0c58fa1e88979096117
 PYTHON_UVICORN_SETUP_TYPE = hatch
 PYTHON_UVICORN_LICENSE = BSD-3-Clause
 PYTHON_UVICORN_LICENSE_FILES = LICENSE.md
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
