Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83452606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZrIy/VyD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pL1zwLtU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4AD3C80EBE;
	Tue,  1 Dec 2026 02:37:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bv-134fGLFN8; Tue,  1 Dec 2026 02:37:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F0C4480F30
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796092663;
	b=T2q7ZHGlj4+UfWRhbYlgUzlMXJRHACOe5FM4ozIQawY0dmty4asm3mKVaj0X925x5JLj
	 Nf9zCL9/aghnQTSVXE8uweETQ9JtRzRFgpxvPx07SfC3asHRWHGcEhoBDrv1InT7Oo077
	 OwyxlgNjoPsMbHJDuCZXiDtPz6zFh5YCJo3YCynVSi3iVIAyu8n0JPfGQOWXzSLU94yXO
	 o7pR88xl0vmxXn7ub/vfX2eSR4Zo+Bihi/A2gEY7qfuT8sqUl7GiTBL7UI6/4tl5PW/TI
	 Zu4pPIqxSFdTPDKspOlAX1uCj8Gid4PPf28oGuGKdbLwHeayG1JXYQyMIS82+Smakcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796092663;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=lb5Zf2Sk1u9+3m+8zrVG7Lb0g42PAmdot2FxB/RW/fY=;
	b=GKJ+JG+xKF2RLHktlPQ4Zfpail62fGsq94BXsmdEm04HMaAdvKYGBYrbr7v5wswEnPZR
	 hpuZ385YeHNNdpCxniECjmvUC8Bwa1RdLkMxVkCwU7trLXuhPvSUbFZLUpC0xxmQdYvcJ
	 0xa/VtWnEmLk3Ag+8xMUrL//h9iZ/N+xgth64je/27nK8FESD73NS8WRjvjOeAGdlYUJX
	 bQ7CWav2HVuPkJV1+adxY2iVd3RQ6XOjSra9ZZ3Gyg7j4pPRiJy7skY4JXZ9URjvXwJ0f
	 FYVQ5wJjt7iz7k+1MT0j6ZMhEcFUO4aafSuixJggUOBZel+FTChwMB9s0DMhRxCxquw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796092663;
	bh=lb5Zf2Sk1u9+3m+8zrVG7Lb0g42PAmdot2FxB/RW/fY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=ZrIy/VyDS9skWDcqGuJBFSQfVex4ZNXyPvSbGzz4Pd6Ni+qBSsXjttJcsMFCpU1xo
	 OtRnjMPb5nPAnpToGHgJBBFZs65MuAxMpJSP2JIEmMA/RrzlW0rhZA0n3jbComksqg
	 6qQ3cmPxV3x0yfiAClM85AQ2HLl2upJkVYET2H7KjE3iQtcep3qqnk6rYocGDkxpFj
	 g3eemeWSXVFPOQ+/maMYeiS3dwOrdnuZxwJLO+IWV7euU/AdBr9e0x7+saoEe7IAyK
	 lZSheS4qJIvYRteq6ixFu6CyJZEop3fYrfbnGCNGe3fQKLF/mj5+LlNNCxSyv5k4r5
	 B35l35hBp4pkw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F0C4480F30;
	Tue,  1 Dec 2026 02:37:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4CF5B158
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:37:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3F23860802
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:37:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id caBgdk7uKVb6 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:37:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 37EF9607AB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c32; helo=mail-oo1-xc32.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=pL1zwLtU
Received: from mail-oo1-xc32.google.com (mail-oo1-xc32.google.com
 [IPv6:2607:f8b0:4864:20::c32])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 37EF9607AB
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:37:38 +0000 (UTC)
Received: by mail-oo1-xc32.google.com with SMTP id
 006d021491bc7-716d052dc23so5486787eaf.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796092658; x=1796697458; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U/m/naR/w3q0amUBKrAKr4dWsYD5/Kb8BYLKIeF+Y2o=;
 b=pL1zwLtUlo55WMPaiNNNd8JaVTaH3hN3YtrpIJccUjZ/fXDjTlVP00N2CMbuQyTZxV
 GvMEiGqddOw9bvtCShXbWkzfgqe9R0FXsFJ2U4MzGWr8/vl7lZJZxSy95QTMmK7aYOTk
 dpfR9aufSNTDE06K4QsvCVvyxQQjD7SCCmvydVWl1D0xfiyjlKXrnX5junkgo98I5y07
 WOvtXONltpNLRBRW0kt6wcOpxwwhBhpY1jR/Y1PYXtuBWJeph7orNq07i5UbR212Wl8j
 MD1E4jRJyZPURmVYmnDimg8YY7kCkvqUIobUjFkG5JnwxBOwJbeuskcQm152Nwfbk2AM
 gffQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796092658; x=1796697458;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U/m/naR/w3q0amUBKrAKr4dWsYD5/Kb8BYLKIeF+Y2o=;
 b=nXdxHq9XmVOy4DqwM1txy4LLZiYy5I4pgCosTlE/UdaaCkbD+tjleYKsuMQcdTR74f
 o5c6l1K4xEa2LPP2U1wpl5u9bKD6jDklYZu1YkYx4LhLaPepSGMkZBmTEqKt+xuKjhXo
 19cSzF7n7PW8Hi7+9EbuP06SUkzpJwFLHNxaLmNmSvQIyNpSgGg3nW6JmgoW2EmB/MNJ
 VFWPedbjkE9gouYaS/bZGKAAwCUB9UIGyPyyzvPZw4i7H+VZ48U+WF+4u7UFDK6xJrr0
 AazUV30HteSdG/tD692k+Wo2KxRmcVDnXf3Kljmzk8YBkbDHbMzohn6i9Mel/7IsiCzF
 C/YA==
X-Gm-Message-State: APuU4Z9BFb+rSqPD44th91ij8bV8liTO/fjBXkGcPZ3sACNINP2b9+TM
 vrfByBU7977Ht/pf0xYEY+QWpx1Wxc58eKEIVzHU60/4NVEmih81x19GDzKtZw2q1l0=
X-Gm-Gg: AZFdTZfj/ICimms3jpsbdlztaEthrVChaoO84Doa8pcQIlpZ5Yse7RReZ+RbKTP+yZ8
 chnmviNB4rmndkEcAvjw/i1jEVAUNeXFV7m/Y/JmXgbXsC33JNq58QL2RCh/34lp4F0K7Qyre3W
 9/eN/s1M9BMf5b05284mq0FEiKNBMlWTkT4YAjycu27gQnIJ8H8Ulfd61BM8bYCQlt+61dtRZli
 H/RCqfaNL0cgshA/VFqGpxuAE5608Nn49Sbots7zaFsm31jjaqZNoSGxrSFYw0anZTNW9lRwjOt
 9vtRuI3hW/gg1E06JPFbvh89B2jhcwGHR4lp+H6wiyWe5Ul1MvUd7a8nfQ+LECPdkHbS7tbovuZ
 AwucZHbkYhcaWVwaiOvRnh5ABTjenTKfBmjfov5CLUAAeTXfzrrnj4wfe+LzIexBZqW0djl00oc
 s1yimJT/ejAuMS4AQ2rvDwpX0TMRzTxsUa3hFtyoD4SidLSO0dt3uaP0EQ9FiSYpSe3VXHWdCre
 3G1FJSTg6+GmJQ9SN0T0RVfNlJoQezZODnrwyDRdtWtiu0ez3OPv3oq3DUskJnn5yO7CYks9Juf
 I90VJwPptZsmFxE/3RBXufTUH8ESXUIsRtlV+zdlemjAqUbMKGL5Vd4LEV0kitCqpxCmlfDuGxM
 gwgcB+F2laa5RO+41Zdm9P50rmjqz+i3mb3TJBwJV2l2J2HU6TmsSrL4IBKfLmG/DPq6qBOiufV
 A+XsgHg6cH/klbUNjb75GJsKMlHSKi2h26yv0yrtc5AHD5eKQfIX41F+JEiZkErHCM2fnGMFxfN
 Mq7Q/kD34e8uZDgb635dJMIXks=
X-Received: by 2002:a05:6820:614:b0:71b:7e03:9d38 with SMTP id
 006d021491bc7-71b7e03a10bmr16896809eaf.7.1796092657900; 
 Mon, 30 Nov 2026 18:37:37 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b6b680b66sm17252242eaf.9.2026.11.30.18.37.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:37:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:37:33 -0700
Message-ID: <20261201023733.1875599-2-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201023733.1875599-1-james.hilliard1@gmail.com>
References: <20261201023733.1875599-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] package/python-httpx2: bump to version
 2.17.0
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-httpx2/python-httpx2.hash | 4 ++--
 package/python-httpx2/python-httpx2.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-httpx2/python-httpx2.hash b/package/python-httpx2/python-httpx2.hash
index e347ce95ae..fad171d022 100644
--- a/package/python-httpx2/python-httpx2.hash
+++ b/package/python-httpx2/python-httpx2.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/httpx2/json
-md5  47d96fcace1556149f50a07cd85a5eaf  httpx2-2.16.0.tar.gz
-sha256  0d54c98128e8f2ff7fbbde0fca8c359e5f032edeaaaac443cdb7f31f685bcd7f  httpx2-2.16.0.tar.gz
+md5  7cccef24fd849cad58a26734063f609c  httpx2-2.17.0.tar.gz
+sha256  807d9eb393c8d8c20accf33a6a596343dfda6c7cdbcb972ed4163c900dcdf89f  httpx2-2.17.0.tar.gz
 # Locally computed sha256 checksums
 sha256  7e7d6dbaf7fe160d39fd6e84fd02c33cab96bcbea34d36998d545bceb4a19c30  LICENSE.md
diff --git a/package/python-httpx2/python-httpx2.mk b/package/python-httpx2/python-httpx2.mk
index c35dd46516..8bd03a70e2 100644
--- a/package/python-httpx2/python-httpx2.mk
+++ b/package/python-httpx2/python-httpx2.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_HTTPX2_VERSION = 2.16.0
+PYTHON_HTTPX2_VERSION = 2.17.0
 PYTHON_HTTPX2_SOURCE = httpx2-$(PYTHON_HTTPX2_VERSION).tar.gz
-PYTHON_HTTPX2_SITE = https://files.pythonhosted.org/packages/43/73/5ca2cedf5e4e50423d1c258877865a6b62793633b561c58499f8aeb33b7e
+PYTHON_HTTPX2_SITE = https://files.pythonhosted.org/packages/65/39/26097287d6ff579ce0e74e5d2e0559bc38cbfe193aa6b816d922ae8ec4c2
 PYTHON_HTTPX2_SETUP_TYPE = hatch
 PYTHON_HTTPX2_LICENSE = BSD-3-Clause
 PYTHON_HTTPX2_LICENSE_FILES = LICENSE.md
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
