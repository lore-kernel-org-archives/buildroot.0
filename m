Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F73E606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=V2/QQyjT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fe65+7x6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2099C80FA7;
	Tue,  1 Dec 2026 02:36:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a47tiUwe23K7; Tue,  1 Dec 2026 02:36:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2584780F89
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796092587;
	b=Jk4TsgpFdz8wlzrOu8I3zSgoz5sVX/wrjsPCvd1KM+j3+Gzuub2/IYyjF5Y8YjKIZI5M
	 oc++0+K1857wobKmgURZb5WplfEkeS9HeRGtEaZ+1WMU8GBgwTQLCP6e2e63JWZRZLoGS
	 CXPCJ12RAC0EpM2ma9Clavc7BYNaNMJ0kPZt/MVPV9dYWWjG6N2P8DO/HFy4/ym0sz4ZR
	 l6tG1fkNJLIPhBnSsfZhsWZzbN/c2FVDToYCYaM004b64KHHSeKyIfWK8JV9bBxT8Zuao
	 s+gZzJ18AjWvtl1Dff63ZKf+H0oa5AzQwfnv+PaM4CdBz2BYKmvcftGQlR8zwzCl6Sw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796092587;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=tw5sXZrt/DwF3vn056vfIpl52EvpfA0a3gsr6CCr6+o=;
	b=YAgKV1v0JvInSg5M8EUAGZ+i2fzKXU74GlI9ImNS5gbYtltQlpBf1HUTLkH1H+CH/k9n
	 gMseSc9KPzfM43jNYIPsgMW7IwJJKH59eEcLjvqt77pNiVBjdxVsSG1cH6xym7f0jK9lo
	 4SzOb+e2HYvcUeT2U9VJTYVvYlSESTxJBaFeKIU4rPrZFGIt+ksbBLJAb48x9ihTfd6tW
	 pD62AcOWjcwOfeyXyooLOxsciBzPsSZlQCgYtA4ZEv+5GUEmEYzwhJtxKL79UhidxNTd4
	 hm9CUE97/edbCe3adnOeWdtfgcKvUhUcOONa91OeSj6WUrA4WeqWzIfFkLrYGWFH5Gw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fe65+7x6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796092587;
	bh=tw5sXZrt/DwF3vn056vfIpl52EvpfA0a3gsr6CCr6+o=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=V2/QQyjTuz/KjxwoBzvpwdfy5uewT3nYaoQVAc8E/R+Dkh2ygWWjCE8TDVUKXM80G
	 kmQfx7rWLzuvn65HesPCqyATGIrpihZUtQ+/D1XZMDjyS26VusZf1P7ZgrVpUUAl0G
	 ou4SMM5tI1MGP2a3QkQ3hpBFcr+Hmwn78V/K7J4y+QO0Cm1I4ix4gGxfv55AM9H42f
	 80AO3b7gWq7OSmw84nN2P8nKMfzj7LI+3TP4IPM9XEpWrQseDiwFxmA6we1zrjncQU
	 UBFSNzV5LzkPdRUHN8LpSgXjjvAJioIL7nDOq9VmJqNuXPbRDlddVHN9lJkpXhpjbU
	 NxxKRxAhKkUHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2584780F89;
	Tue,  1 Dec 2026 02:36:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 35053158
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:36:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 26D8980F22
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:36:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cY3XAwQMLM3X for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:36:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CC33C80EC7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Fe65+7x6
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com
 [IPv6:2607:f8b0:4864:20::c2d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CC33C80EC7
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:36:23 +0000 (UTC)
Received: by mail-oo1-xc2d.google.com with SMTP id
 006d021491bc7-71ad5f20016so6984970eaf.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:36:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796092582; x=1796697382; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JaT2kF57CHrgK+6frLYgjtMw1qUOsiGSpa7RTlHJ6SY=;
 b=Fe65+7x6RtsUn9NxdqLCFj5yh97QPE6vdyuDaYWto30ImMQG8DsNRsa+Vsnb8Az8Jv
 32QsaQIv+2LTzDP6Ir9PYnlAldUuHtsK+aqI1668lGwV5i5U7ZZVQ5pttqWRw//o3sSm
 Z4PpyhpTxAahiz+/v2VEb0RYhreDVdm86+NJQDvB/0ZvpdPDcOw4sc46JiireqFfBjsL
 pWA31zAZECXPfSxVCvphoO9zIwH4pjIsisw8CfCO9GpQiGdyiFcB7sPOcVT6nKnDB/2+
 92cZbwgA8Au+h6MXPuLAIqlNBApqlDkaF46b4ICuj2II8u4sGJnUFEajs0e4skJpbiF8
 WsvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796092582; x=1796697382;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JaT2kF57CHrgK+6frLYgjtMw1qUOsiGSpa7RTlHJ6SY=;
 b=Zfi3qmKANE4eDv3yLYX8euDiH8VKZ0v5+Hw4zbJU+ChfVCS6KwJ0z7e/THNx3AKRp0
 RbMveoxxag6ssk/3CmeYKNWs9Z6TO9WbBmM8m1woF5vz+6qeWefPdYUKZS8y6fOM4SeZ
 bqXAU4pJXjlGgojooe5anw76eK3bD7BVhEjp6PqIAwkqDe0NudDxQoJZCnRouvOF6w7y
 uSg1cPJDsf/vo4Ay4OZr6zs3BvQPSWcSsou4tqqhKnRXMaeT6/Vy4OcK06P/PKgEiWXD
 FuY/ewHs7zscbvpgrA5VqPE5Fw4t5L0Dr4C0D0zGhJOkvbqBvvRcA65i9H4JgJZMto5P
 wvGg==
X-Gm-Message-State: APuU4Z8MDZTQX+GmtP6lobB/xoOGhcAFiESmSWgQC4KTRTb7xaAtuFKm
 YRfnaXNuIjkwJ/pBuFq6Fzo3rySDGe8ppK+sx/PsLynFr0qRHOiHlOuVq2YsN7gWfug=
X-Gm-Gg: AZFdTZfWQeKrelGONeaFbHAZ7DZbji9CPKh2+Thf0OiqP4NQSmZJMEbV3G67deJb35i
 3LTg2zrgt6IYmIa1sCx/uI5obbEyB9sZNhUbII9l07JRgq6U1ubFwD9w8v+NpRidNhtj3HFBvRU
 vLfZEcZ9L62jtjLAilR6AkkQgNWgXBE2XeCv7+U0Ub9AMQvEWxkI4xMGd5EH1D0PcMD3bXAePGu
 eoxDl1zQcgwCnMaIdyiv/zrcNN6E4vLEU1gFN2m07C2L3yKs1YvIX8rRd87gepVWFeMaucxTxTr
 kMtAROEm6bh/jlw09PLQvZLWl0S+bdXjtO+OedbjALCRsNPExMCsUNWap1V8YQc+W5yO3CbYSGq
 WnI+8Jmpf8i0SNwTE+0rXkIEJ9sGLCd3F5mRn0sNRWHwb3fIjdszEZaMY+IcerEqYriFnMqaGHb
 Z1qN3qsufUCgGPhG4mRBw2v2yieeGlt7FPV32XZvpNBBI9BHOgOsIhZ6g7ToLc0OPALrO16yC2v
 1WEfoGBFgywq82lg9d5NioP+FWf6wOSeKISTrTSd+OE2CHiL18ZQ1ff88f72g45dmxzVPLH2u46
 YMcdCsu85cCOfFqkeEN51+9qYUX65gCTUX+RdjZt3U+tob+YT08Al+KvctEWTC6SGLV30tmNSTc
 yF+T1sCSA9Ay84KlClDjNC1c58szknkVOcfqBSgPkMJfXqmm5Y99tzVn/fqgnfFoZ/uPewGjRyX
 D1GMIuoTKKmMl4KhOnLMTO/3ykVXxFYnNYZsjWYh6/UQwRAuKwdiSlsUp8p6d9lGU9kIw/D570a
 HxwsUjeI9fdcLQutIXu280dUQ==
X-Received: by 2002:a05:6820:1686:b0:719:1627:6c11 with SMTP id
 006d021491bc7-71b391fd987mr30933880eaf.11.1796092582305; 
 Mon, 30 Nov 2026 18:36:22 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bbfc14667sm2152005eaf.5.2026.11.30.18.36.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:36:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:36:18 -0700
Message-ID: <20261201023618.1875364-2-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201023618.1875364-1-james.hilliard1@gmail.com>
References: <20261201023618.1875364-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] package/python-boto3: bump to version
 1.44.15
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
 =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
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
 package/python-boto3/python-boto3.hash | 4 ++--
 package/python-boto3/python-boto3.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-boto3/python-boto3.hash b/package/python-boto3/python-boto3.hash
index cb5ffa1f5e..687f99c205 100644
--- a/package/python-boto3/python-boto3.hash
+++ b/package/python-boto3/python-boto3.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/boto3/json
-md5  194ff46fe8616fbf7d0c5e96baa75a0b  boto3-1.43.125.tar.gz
-sha256  5a635a0fbbd51f319e465b809cf043668705defbb9dddaf26ae66747f70b2a49  boto3-1.43.125.tar.gz
+md5  5ae8475884d865db96c1dc6dade8924e  boto3-1.44.15.tar.gz
+sha256  578f6f3c6fa240ab822978e10824643407e18f5e8cd88d7dec0872fc37e9a5d9  boto3-1.44.15.tar.gz
 # Locally computed sha256 checksums
 sha256  0d542e0c8804e39aa7f37eb00da5a762149dc682d7829451287e11b938e94594  LICENSE
diff --git a/package/python-boto3/python-boto3.mk b/package/python-boto3/python-boto3.mk
index 3bd4b8728c..56e54dc4c4 100644
--- a/package/python-boto3/python-boto3.mk
+++ b/package/python-boto3/python-boto3.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_BOTO3_VERSION = 1.43.125
+PYTHON_BOTO3_VERSION = 1.44.15
 PYTHON_BOTO3_SOURCE = boto3-$(PYTHON_BOTO3_VERSION).tar.gz
-PYTHON_BOTO3_SITE = https://files.pythonhosted.org/packages/f2/c2/9285c749ca49c213ad90aa239884d0c5cbbdc58f02c4c44bcc4a3bf59023
+PYTHON_BOTO3_SITE = https://files.pythonhosted.org/packages/80/99/3d79148462a1164fce48a1df29c524123caa9b3f54aebea08ce653094483
 PYTHON_BOTO3_SETUP_TYPE = setuptools
 PYTHON_BOTO3_LICENSE = Apache-2.0
 PYTHON_BOTO3_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
