Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD868606A334
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=S6swb2d8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQAS/mbq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 86FAB40DA9;
	Thu, 10 Dec 2026 22:39:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lVIQoAj1ocQg; Thu, 10 Dec 2026 22:39:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 81D6340E20
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942381;
	b=JStXUvndjdZQ1k7xzLqPOSH0tOlU8UbtM0HUPM3lZII+9hRtL/6Q1/7D4oBbzI+4Azkq
	 yZh6OBEQ0HVXEA09GHNop9HagMcWU9LXdPf4aC5HC+9o6DeChRNRWP0Aq9qZdC8e9GDYl
	 12FRsZ9OrDezpZLfBoog4lfTQ4J2ygNFybnuLLmxZaDtfhaeX2cISs0oNLZkdQai1deOP
	 tev/uljtwsQXYYIXeLyGC5b7nwNi+/v3++czr156TuyU0hyw7SjscjqWxVkfmL/FFBsYL
	 jB1zBsbY2UsYZeFRMyo1yPnk6tRwEc2Mc80xBK5+ZEWVghiX0/PvufKPYW1ax5Kd92A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942381;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=agUxZOmucmlpNAA2xs129JKaW/N9+1o3RP/W2z3Vv+M=;
	b=h0Em60D2jYCJLrmkod2QPF8zKfUgkv8P8cbgFqp6gkvJlEtw8uVUVkoaFXS/Xc2bbd1g
	 PFZbwoqLaMT5oqZzyZBPHsdbnqFoMnGcepVXjmbf/8xLiQvL5sMZUPZOM7aUvtZrPPL9w
	 +YPMJrmasmcQXIsIt5f6V1rEHp9Vqbk/GAt3y1tHJDBc1xzgjV0xLCqW7cx1L+vAGIvOb
	 XS7TTEFhxerIk5sMMMc4aHRZu+LGwPJU0CR3nJD1PalmUkP/1EIbR3J0nthvJ40rhBiGG
	 hXyeVmTzRt6p5M7WrLJotIsz/zjNXYo9rl4dDTGM3zmMYdgoErSxDP+hhmw8GSkmdCw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942381;
	bh=agUxZOmucmlpNAA2xs129JKaW/N9+1o3RP/W2z3Vv+M=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=S6swb2d8AJPgP/ccdup9OhQaxLGY1haz5OMGHZfxEnqdmNHOi4gLYZKARhlAtSZB3
	 /Jyv3mSOle23Fqx5lehW/I6qxWa07VSw3LmU2qSuqOG8eWx4ls3f+4EKJTS469vCb6
	 ikd29yofhdasAIcjzw43GS2HZWNZSoxSeVUfAcER2tzsDPj0UdcBErnU0zMpgtKfca
	 Ft29zmqlOFNg7YnreAK7Vv0B3iEfEXzMt8ezy/+zb/E5QPYdyfJomj44w+kY4Fp5+3
	 IMOnPzrsYvGZI2Lvhozkp5eKKWHSG9z8b8F+x/8Ap3Qr7aV2k9e/EiOymlTUoHQ0pf
	 svuhTtfQYNoxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 81D6340E20;
	Thu, 10 Dec 2026 22:39:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 840BCAF2
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 75E9B60B64
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZIyeNTlirL1X for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9AC1F607D4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::336; helo=mail-ot1-x336.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=iQAS/mbq
Received: from mail-ot1-x336.google.com (mail-ot1-x336.google.com
 [IPv6:2607:f8b0:4864:20::336])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9AC1F607D4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:32 +0000 (UTC)
Received: by mail-ot1-x336.google.com with SMTP id
 46e09a7af769-862bb0a189aso167720a34.1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942371; x=1797547171; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dMcz3ubTOVkgYMUjSXnajEzNblykLLlHdU45Oc2IvR0=;
 b=iQAS/mbq5D6XG7pKHF/cJYge2JYU62C1kbBMjEjh5x8J78f0qXSkOzhj/hUOzoEsjo
 yRdCLtXePSkL9iWbm/8ZFZICfwdQ/MMzD+ddTRYlhXjE3aNvPZxbh9LCB5BVwzWHuU1e
 0Qzwcait/wGXOfA04F8NPY5ktg6XvQpYmEHHDGM+l8QT74UpNBP9WauYLlFuggb4K+g8
 aLO0gVgzf3CaCvALUmjZqwWwPFAL/ebMtL1cRB7Zkt9Q/f7/x73UJrhvvCa+AV9ogL/2
 sWLaofCsP37ZrkNadOnZE6mvIt/z1Q7Anm9UUyQdbE5yjAlaKOGBYXO38YsKwUhHR4cr
 ze4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942371; x=1797547171;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dMcz3ubTOVkgYMUjSXnajEzNblykLLlHdU45Oc2IvR0=;
 b=AnJMQM+2/ugmbpMBJTlddmix6sEc1Z9uy5WYw1KTGDtrBT7vsVam5QBpQ6o6yJ8e2I
 Y+0fe8rxRDEbYLVjHECvAwTU44Y+fSOHm4Y/qGbqfYG1LIOeGc0VjbJ6458xjk4BuEW7
 UjUM1IMUZxXQTwT84fqIFZNHp5oVswUUgXsyzlA8QgJ+yha/tZglWVkZWcfvpsrqlSse
 xzDgn9xZGrsmHvDdAL+R6jH53ETcbJi5TUukRrPEOR/oU1KpWGPhHavMGc8Olzxt5/AU
 m/PMwER5e1ftrwgPKLIkYcAVA0aF1ExhUeW9b9WIkbNJLPWe/XSFZjITEHC+kmwcQudu
 lggw==
X-Gm-Message-State: APuU4Z+9/u10EGxH5i4rQkfGviqHBEveoLzjPFKwYgbpFCVuBUivZnE6
 nU6Q5cjN0vPbB9pO1Slcqa41U36X1tKfIZ5BXPPJvwjw2eOMLDgmRva8k3Fb724neuE=
X-Gm-Gg: AZFdTZfDX+16GWLI6E+vNECPmCA2COYN56dQVhuNNuXZZVX2QjlYxKm495uMOxGRNg1
 9zyoZ/N3uN8Cbd3ZS4ZXgOPUbxTOkl+fqQIuD6dXseShOuTIv2ozlZuNyrqyF1Ed4me0YlanLWp
 cnIJZ0pjwDmPDq2gj1op8uAD+eT8SmzJDA8pMGwdt4u6ybu5CVndkp+cevHmc+c7dZpfEQFbwVQ
 v7TDo7mChvH5yCJWGLResna/rIHlnlcUF/RpNZkCdkVd8PRq+c6CL+rX2gtyVGqi+Qeo8CKquxk
 kfVJDS0TlRKpj1mhmPZRXes3wU/ggrZldXtT+mjaQy4Dppo+Au66cD8GkWx9jnU25Z2ftt01aTc
 kUVcFsiLnp4KfA90TIVGJY5D9JtebwhtS7EZDBQCW2edIWK9ht9epGcXtXqzPjlg5XjD4hbPxGs
 cHO0P84BDL5b60xTmXgYF8zGqIL+um3yRzEKcMpNzOCJTkCGesCc3YoIdva05Our2HPmAuJMgPz
 WWKnLJUj79VrU2/1XsVmy1SQGzYRhKZaA94MFuStdktZMZEsdHlGUUT3Tk5GtHKhZ58LJE3WTsS
 ZAfky/Oqypu81yoMKvNBZAVizWersnk8RRulAVl0O6Lgtg6xr4MNwXc/gMVFPwdNEg5pAiWxcS9
 d+Zhdro/LbJKD/oj58zrZNRlxLpiDgef3CnymPvAm04kTMqCuylPTtoN25B91EQi1NztAwwkO6j
 PS2C0i5I0wLuZhIKIKKkN665AM+yN06UPc59y6S45gqeGZbUc/yJ5U33XKUta7ivZTqXuzqRpK/
 N7C0ZG2oMj3j/IeAwbEwZX7
X-Received: by 2002:a05:6830:442c:b0:821:a094:b26d with SMTP id
 46e09a7af769-8645bf218bfmr1052664a34.13.1796942371552; 
 Thu, 10 Dec 2026 14:39:31 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:47 -0700
Message-ID: <20261210223840.3536640-33-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-soupsieve: bump to version 4.1.4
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
 package/python-soupsieve/python-soupsieve.hash | 4 ++--
 package/python-soupsieve/python-soupsieve.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-soupsieve/python-soupsieve.hash b/package/python-soupsieve/python-soupsieve.hash
index 66201f1951..111f58d973 100644
--- a/package/python-soupsieve/python-soupsieve.hash
+++ b/package/python-soupsieve/python-soupsieve.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/soupsieve/json
-md5  127d0a9580ea758fb34985de08659713  soupsieve-4.1.3.tar.gz
-sha256  13f70186c8f40bf8d0ff7bbab09a18fb149600b465269207b5e5b588f55fda08  soupsieve-4.1.3.tar.gz
+md5  bf6514175bea6e4cd49b78a404847b88  soupsieve-4.1.4.tar.gz
+sha256  9f12cb9fabef3bbde8eea07539412512960fe2320d67834b3c5be71d9aea522f  soupsieve-4.1.4.tar.gz
 # Locally computed sha256 checksums
 sha256  76a0acdb98c3a63681e20b6f096699ef8cad5fb35d56eef8387e0fa71d797a9a  LICENSE.md
diff --git a/package/python-soupsieve/python-soupsieve.mk b/package/python-soupsieve/python-soupsieve.mk
index c496529605..7b0ee5a673 100644
--- a/package/python-soupsieve/python-soupsieve.mk
+++ b/package/python-soupsieve/python-soupsieve.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_SOUPSIEVE_VERSION = 4.1.3
+PYTHON_SOUPSIEVE_VERSION = 4.1.4
 PYTHON_SOUPSIEVE_SOURCE = soupsieve-$(PYTHON_SOUPSIEVE_VERSION).tar.gz
-PYTHON_SOUPSIEVE_SITE = https://files.pythonhosted.org/packages/82/77/d59ca6aa338bdd8d880234d15b7c466cb176e44502899a9df81ba2e13cd0
+PYTHON_SOUPSIEVE_SITE = https://files.pythonhosted.org/packages/0c/68/ea74670eae744f7da505778c4e555dbd7b59bf4458342f56fded9fac09f0
 PYTHON_SOUPSIEVE_SETUP_TYPE = hatch
 PYTHON_SOUPSIEVE_LICENSE = MIT
 PYTHON_SOUPSIEVE_LICENSE_FILES = LICENSE.md
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
