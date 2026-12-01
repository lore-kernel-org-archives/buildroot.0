Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07081606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Izgkcc6T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tVo10Hak
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C1CF560DE1;
	Tue,  1 Dec 2026 02:02:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zAykXN4JfY78; Tue,  1 Dec 2026 02:02:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C14FB60DD3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090561;
	b=DdNJrd4Tv3HCxKn2QOkKLX28DDTXB4NdsuT0yPjHMqbeKGLA8bLgdaBfZkKlThQsGDXp
	 bHy9Dxnd/zhIBgUfvKiJXf06JVmVlTObXU3/eaFwWFDamLoKfrHENzq4J1T5kXyIYh5cI
	 NxcGxUbalEryXLpE2epLkw4f1CZD2lObuxtscErl+Jpn0fg8E1DeMPMY8O9Ks/fDSLxRI
	 agjiA6Kh7URXV3HuBzO3M8e3Vg+3GjVOooUNCjTrZJZq+i9UQtDOGrVRbjdNTsxd1YiNo
	 /nV9uvHmkj03i7NBmGufjFFXgzuoQKY1W/E1wwBqG0kc06pI9dZmKkUfC+m7uLg65Ow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090561;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=YYVh17PCqFkYmgB7wVLqBSigxX+zQbCnTQmLKPgeAx4=;
	b=iOX3LsTLQU6C8HSvxW26ABrVQXJ9wi/w6pLoybZEUosHyZD0WGs7K9a4vqMgpqzBWmQo
	 gdW1x2qQ/LBKd/TMZRTyI8TMS/ffx5WtsgVexlUwSjSBIeFGyZXkoLSZuZ2ybl00LPCLd
	 sD5g60d4LiFzYjOQZ+v+VifiEez5DYZs6a8+ZGo8Oq/MTSaQa4vTPvM7ycLNs0Q0aLVbI
	 bxh6r07b7n/ez6FiH/VIVxAo8yXlKsmERaS/gVcOtUqglUqHXFS0BoE1SXDSz9DAJzgNv
	 GXticHwwM9zgS3oxtFdQM+VgI/wpS1JgagSN3X6eakG2gDQg0rsQ2EDyCo3dAIG+vyg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090561;
	bh=YYVh17PCqFkYmgB7wVLqBSigxX+zQbCnTQmLKPgeAx4=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Izgkcc6Ty67yXrRR8qpCMX3o52KM0pvXaFQskRf7UUIu0Z/Nmk3P+ysFG/c3yARde
	 IQBRQV1P7UIeT9BEcBb+sWMg9GBI6nFE5LrBzrpvj9u9pJ1gJCxdkyVHAEuNkcXebI
	 FMXVwpYes29ACc0wKSpLi/TedDzrELJIvfwWmU73nyNNIvVkyB8xKuC4dTDT14v1cy
	 aZR2QO2M/IY01RabcUdU58xlcE4ebe3SCRqaMw9fl/jd3bpPtMzJdZjljmENLXZxk9
	 CtCsfAOB/Y0PUOovFBdfX1s1XK1swmVITuwygGOUhdi4mVZPf8//g4i9CC6TFCGxIv
	 BzhwqKIDvUAqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C14FB60DD3;
	Tue,  1 Dec 2026 02:02:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 19175325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F3E9E80FC6
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MqWeimAz324B for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1A23481066
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2a; helo=mail-oa1-x2a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=tVo10Hak
Received: from mail-oa1-x2a.google.com (mail-oa1-x2a.google.com
 [IPv6:2001:4860:4864:20::2a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1A23481066
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:33 +0000 (UTC)
Received: by mail-oa1-x2a.google.com with SMTP id
 586e51a60fabf-48ed188ee81so5904476fac.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090553; x=1796695353; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9OlBrF6gNhoo5+HdTMYw9/4SlKIftSZqi/0wayy5p0o=;
 b=tVo10Hak9swDTk7nTeXA/dfhur7odERtqqHWP1O/yitxRcaejUfJUW+ExgB+3OZGO6
 IiL9eeeUDEO994Z0aPKxWTnp1s9R/2EJBpyZvgdHjHykE3UaD925RMzCUWsKW86Abbof
 Tl0MG5MUjK74+Ul66uTsIQB68pBJDzlIy28CDJ2qys+efZnL4+SHT267wUs13a2AZWJR
 R+W/Db9XIEzlDtLtVktrOqIW40mJAynBga5opa8mRRJ72iYlPqUdYI5yqcZdKpC+762+
 h1goLVJGtD6ImUPkn146X331+1QyZzD4olzkP/7dLb+YzHHbDqpS3BTaV1A0O+Z/reUd
 s58w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090553; x=1796695353;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9OlBrF6gNhoo5+HdTMYw9/4SlKIftSZqi/0wayy5p0o=;
 b=fcBKq7XZq+zJTAeN/scDVd0/RcqbOU5TA8dWvZ7QYnadwA2VOJM/wSqIQlIPhvkdWz
 xgiOvhIg2iagmbU3I94ZA6FNZkUdH/OvyT459RnpOpobFJ/dQk6DCkwAD8htmn+nYaWD
 OZ39qkwNJRUny/UUREr+kgWuywa/ui4CcNjGgdtMXyae/eD5TwK7R1WWKKt5j45RQlIl
 kbL+5UHo7SCaOlF23wQj6E9pKu2eNsQpJWZrwyxHphVuQW81ZkVNOaN00xudvhmaFVVO
 8DMcfgynA+TyWYJCk2h651ij+LwUxYMz23Z4s7fTngWI2LNSos6anqHzmZvMJBNnZ+Zp
 jVcw==
X-Gm-Message-State: APuU4Z9xxuv+7LFukltg5XvjwGG095MHbSgAMdx1RCgyjBLZidYuQytW
 0Mq6jHy/tn8PeYb40vMfUYdqS40+RWeFkNyR/9a610psKkQxzvCnu/3Vu0aiqTAptv0=
X-Gm-Gg: AZFdTZdo7fDhOzCI33nfIai2oyyQ7AINArIagzmIf8P8CrPuZXmFf+hGi9NbWpW7+Dr
 mbbnw+R7rNRFGvPxpW5qpGcgNemDxRwiMuuzP6ZpxFax2jSoI0D88CTPXP8NyM4MbLu68zTCW3P
 VumfPrR/s3OZJ/2O+9Pgd+DUj30R5/tpMtdOV18ODV2eSyELsrZAzx5QXAed0OkH3QvMFvsGcPY
 pf5z/qOnaRc/eol66BHBfyb95LNW18PmArzh2yIH2SCsS8ntftHPaOq8CPug5XrjON2hC1nAx4X
 jE+WIoo5q4FAV03IicG/yR2r0Rm8y1WZ8V0XqCfRwR+1cBoWyjZno4GCTo3Ef7v21FG+b5qu0mR
 qrUAUCzPKJ9HSw1NtdphiPcS0emcb+b4B3YC2B6lyTDABToYCgoDlzqu6je83Ezkdbfk3bBzTcx
 I4TyS3/x488l9M2bdNNqGmHWkK36qYMcAaRooBcziMcdiFcAc5VUWehYv6BlRnc1hmOFoWCAKfK
 VNtGrFfYQYxVLijcnzbgge9mzuMt6Phvo3986un5mANLqZy4XFFT4Y/5WcFbV/3Py8pv9JQaI2l
 V6nRlkCJi5XYMmaZO/JFIU4J1rxNajf45TFT/EKdI27WKfzR3v570VBM3JRc8oTvWQVMkC6DouI
 biUQn2aLoQX77ws300Mgri1jnzTGtWmFsw546mSPQ5q6jfI1llut+mwetjKOF7IRnBg378RxSaL
 G2xI//kKvU6/CflEpCFtyovPgCO4IWRY0PdzdsJX9+LdSwrppOjTtVHwBO3617yh0a0dklx1GPm
 FMtHw==
X-Received: by 2002:a05:6870:9a1b:b0:475:e2e9:4f4f with SMTP id
 586e51a60fabf-4bc85400219mr32910927fac.29.1796090552609; 
 Mon, 30 Nov 2026 18:02:32 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:32 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:11 -0700
Message-ID: <20261201020116.1873731-46-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-servestatic: bump to version
 4.5.0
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
 Sebastian Michel <sebastian.michel@oss.othermo.de>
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
 package/python-servestatic/python-servestatic.hash | 2 +-
 package/python-servestatic/python-servestatic.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/python-servestatic/python-servestatic.hash b/package/python-servestatic/python-servestatic.hash
index fd61364835..53aac230ca 100644
--- a/package/python-servestatic/python-servestatic.hash
+++ b/package/python-servestatic/python-servestatic.hash
@@ -1,3 +1,3 @@
 # Locally computed sha256 checksums
-sha256  1c4896ff49d0e6b0aecbd69701229d5ec646d0c00927f7294e8df9ee16a20e70  python-servestatic-4.4.0.tar.gz
+sha256  26daee2d3a8dc538116a07129612848e3612c2720498a48325d42cec0ae4e4b2  python-servestatic-4.5.0.tar.gz
 sha256  1770e2fc440cce75b2b2bd1580c6d59f58a497f0bb7abe91a0136bee0f688bf3  LICENSE.md
diff --git a/package/python-servestatic/python-servestatic.mk b/package/python-servestatic/python-servestatic.mk
index 3acf021961..90979faec9 100644
--- a/package/python-servestatic/python-servestatic.mk
+++ b/package/python-servestatic/python-servestatic.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-PYTHON_SERVESTATIC_VERSION = 4.4.0
+PYTHON_SERVESTATIC_VERSION = 4.5.0
 PYTHON_SERVESTATIC_SITE = $(call github,Archmonger,ServeStatic,$(PYTHON_SERVESTATIC_VERSION))
 PYTHON_SERVESTATIC_SETUP_TYPE = hatch
 PYTHON_SERVESTATIC_LICENSE = MIT
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
