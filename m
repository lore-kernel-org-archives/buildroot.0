Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07ED7606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DAaqgGEz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DN8902dK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CC31160DB2;
	Tue,  1 Dec 2026 02:02:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T8nAW1vUhhzm; Tue,  1 Dec 2026 02:02:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4004860DA5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090551;
	b=GDpmRtHG+q0F6BNYsrBdsRZCNolf22c0Wlu1QXvcEqLgIj9r6yIm9R0r5J+4JwxP3q8f
	 +T8E/g7yeG11FUU5TAAGlCq38fW/ElLYCiPBfXXm74RMORClLCypy9KDrkphwVQuvtMSi
	 KyP+LgJ9oXU7M524aLSrvjkI+OiB+VkWD3Z/7Diaj7G3NRKU78zjYQjTt9alk2QT3FsfO
	 x4bc1cj9Ay3GmhyR84251hP4Px0gbc4fVNmeMBKKnK2gBa0kXOinn1Nyb/KGwgvKU81Pq
	 l58p/BaTOC8TKjh2T7ijg11Wv/BVabpO2J6SkVsu1AeSyuu1UzjupDUY/NQRHa+vNrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090551;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=kFqgEipKIEz0iOoCes9g4NxEtSFf6NZY4SN4OWheCFo=;
	b=SE6CBiNRCfjp7l7fWREXVKDYf4e/5xDvUY1+t5hr33kh3MX8CJqg9UzTAA7pAQEjV1sl
	 Fu/qmcUDDVK2xm36scw9Fit+G6yGXA9veuVsvzJeGMIprvhUK2RPXZ8cRYy5oXl+TFlPd
	 6ykOj0cRQtElg8Xf111Wsvn3mHj1BtFwDaNsIYOM/6jK+7PPaPR+a5qg5gXosKPHyvC06
	 5/+P3x4yOFr/uGjyTznbtp8X0BdHUqOdlWj27YuYdjMrysa+nTWtRkWDY5hfsAAYazSEN
	 aHdeDH7w1vmw2okFwqGjgVAKbVuK8fGh8xya8lJclGmTN/F6YqMqLelajs4Q3BF9kkg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DN8902dK;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090551;
	bh=kFqgEipKIEz0iOoCes9g4NxEtSFf6NZY4SN4OWheCFo=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=DAaqgGEzrNxCm8vLNpybTMfc+ssI6DA+JpaRy9uvnbu//hNb/iXCttis5PuxZ0k+g
	 AFc6F5/pEdZA/0EckLvBdcQoXIO064SH75CWxdKNxZ3/e7Zgkls+BH+fyoRpQy+uGN
	 I6wONCMD86STnCUAMsaY6bNP4XASi4jsgiuL4UE7WSWwWQILpKwFQOMytPyKv6++6y
	 Ye+G5/G/6TD4Qi6RGkUPHE51wDohkGQxzxxRGm3gwfF58FrpqsCViBb6iO1ZBiz+nw
	 E2wd1nQh0H61iucGCfvLy1UewbFn1MPgaaT4tpXvRXS/nm0yUjOd44BWrTrdcUHnte
	 Hqv+bdb4txDWA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4004860DA5;
	Tue,  1 Dec 2026 02:02:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CBA52325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AE1C860871
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3-QtdzAr0UTi for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B34F760A63
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::32; helo=mail-oa1-x32.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=DN8902dK
Received: from mail-oa1-x32.google.com (mail-oa1-x32.google.com
 [IPv6:2001:4860:4864:20::32])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B34F760A63
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:23 +0000 (UTC)
Received: by mail-oa1-x32.google.com with SMTP id
 586e51a60fabf-4b5138f0991so5675260fac.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090542; x=1796695342; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=s8irjBGgEJLp9G29LCzaK7bZ0bN38e3G4aUmrozMtI0=;
 b=DN8902dKF7c2tIgGww2JjJ8yqLxA/xRjITyB2iWK1mnD0dEohVg9RpTMqDA0dwSGeJ
 1O3QKQO6K7gDXrHjVv0EPJ85rceXTPm/zyGg3qqt0EuQiD30/zUR5dFaOgadaaMKNH2P
 6XaoIIQon4t5FgB3/cdBfpdE/Yp/5vkzafwip5C1+Pfd+fmxhQv/1FgS8u1+fdTf3CeD
 VtVdR2AcNvMzLMMwPRBqMJaJz1c85IYev87oRH2FKAqmfxEUKtpwjYlEfO6QZYo2ifgE
 BEzGo25g1ykxlTE+nnPGBi17PhGIOE1gpMJ281tsEaoOrLnsArczFekMonrxchU5F7zk
 sW4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090542; x=1796695342;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s8irjBGgEJLp9G29LCzaK7bZ0bN38e3G4aUmrozMtI0=;
 b=kohuvZyUtsKrGnzUbjkSRzv+csuw8wCGKo/dKiv12W18JBB0Wa+R78TJxdAgUukM+H
 9LWT/qJF5gVbIFL+DlKZlGcBr0AbGZXY5tnptq51X5UbC0uR9KeNNF6+K4ch6snXYHDE
 H0maNRIIz6F+SgRps4ZhJ0jFTiS5mAmohY4nOc/LJqqhSjtBlI4+8wNyKSJ+fV4SZ5kV
 wIYEJMGgWL9WyCwTSU6tmvwnbDnRBHKcApPkWJz5xX9kx4pEsJ6t8cjJNQv8Y5pLMGXB
 uCKnnTyOH/f+HN7FoRF/j0nhd5CC1vaINBb+DnIitAAQZMG4w5bZKmBPVMb+lMCOThpy
 2mKQ==
X-Gm-Message-State: APuU4Z/yKLt8XcgzutaWDCH8WDgwIuLEWv/TRA0mQNpSwRCL9mtKxtIq
 1SNp8sSNoIyAN4V43EzuQU0hWMQ3mem4Xn15UnPD6eKAx4iN21uE1nPWwVBM+3FR2WM=
X-Gm-Gg: AZFdTZe9MNL8PD25N+nCNPBBHidsENUtAm8OfwxywKc8CQepfR42ne/h4+jK0BsHCgH
 hVFM+s12icCD6g4/8Mw69D7yPKhLhn+tWtYf7PLxx3iaJt3DE2uoUEpcX9XhChpgAviMtaRX7SI
 uwGzEqdcfjLZJL9X18TiqDkUglTuejN7YDVIBTKL04LfeaCACUN2bFvrOTI+qv6Q8jP8gYmDS35
 W7pDtuLAa/lTGXgIpqJZkCp6R8iKbWf3TlcshuiNF8DGUFOmvBlvHMuZoihyJe+ukBGHL5XTcQ1
 rLCK6YFhhYYik42t3Q8VfE0zCeQo4yhEsDiRyk+rjG2zc5pyhwYW4odJOhL2yGesY0aTBWfzPJs
 Vb4cHczD55j+UAXgm37mJQF/GEr+DxasBk6W33cEMHXKpfmq+UoOXJ0JgBFyh/+HzJdpwMXdAX2
 It+Xp23d8Jitn0CHrAJKYJ/iUq2/XEikDJgb89ngHNnP4Z6U4YlbjuzMr1p6K+0pDD2IFucmLJg
 jYKllQM6vaWalhebVJj48D4UeO4zD2PYGW0fiPmmVgR2C8L45MhHAbofVlxV+HnK8zOkExgO4SO
 90gE29BYPS6BNVpCPZ5M9aXN1t9b8gFj4zg+/UETCm4uCenHTvfpiFXv6kcCrlPyPW7ugpgGpWV
 Wgp+m8LlLqZBTlnCqU7XGCFlNtduch1UufTl1XiQOlpDqnGtQAxbhibe0XyAbiuaoOmfeyk0WtE
 LPwfERgFWYR46K1MMtUfgKIh9Mikll5GrFb5Qo1iceiStt/vtjHiU4oJPwmpSh6rgwD39JHrCUd
 nNB
X-Received: by 2002:a05:6808:2383:b0:572:f8ec:5340 with SMTP id
 5614622812f47-5797dd97e12mr26934623b6e.40.1796090542295; 
 Mon, 30 Nov 2026 18:02:22 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:22 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:05 -0700
Message-ID: <20261201020116.1873731-40-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-pytest-asyncio: bump to version
 1.5.0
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
 Marcin Niestroj <m.niestroj@grinn-global.com>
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
 package/python-pytest-asyncio/python-pytest-asyncio.hash | 4 ++--
 package/python-pytest-asyncio/python-pytest-asyncio.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-pytest-asyncio/python-pytest-asyncio.hash b/package/python-pytest-asyncio/python-pytest-asyncio.hash
index 4e11ff37d8..4f9cb1d904 100644
--- a/package/python-pytest-asyncio/python-pytest-asyncio.hash
+++ b/package/python-pytest-asyncio/python-pytest-asyncio.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/pytest-asyncio/json
-md5  5004d13aaae9be1c548002985d75040b  pytest_asyncio-1.4.1.post1.tar.gz
-sha256  f582d9ea4a1c082195abe8bd29a1fe106aeb1cd435e3dad2d3bc2749935c36a2  pytest_asyncio-1.4.1.post1.tar.gz
+md5  6470068630f0afa967e9c2ac7f0bb4df  pytest_asyncio-1.5.0.tar.gz
+sha256  92c8fa83ca419fd0d4bd6a34df6520dae435841d3733c319343249492adf37f7  pytest_asyncio-1.5.0.tar.gz
 # Locally computed sha256 checksums
 sha256  a8ad31b1c3f40dca5a84119351b8fa8ddc868edd77fad8a8ebf6d8f2d16fa4ae  LICENSE
diff --git a/package/python-pytest-asyncio/python-pytest-asyncio.mk b/package/python-pytest-asyncio/python-pytest-asyncio.mk
index b25411cd2a..39d4a341f0 100644
--- a/package/python-pytest-asyncio/python-pytest-asyncio.mk
+++ b/package/python-pytest-asyncio/python-pytest-asyncio.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_PYTEST_ASYNCIO_VERSION = 1.4.1.post1
+PYTHON_PYTEST_ASYNCIO_VERSION = 1.5.0
 PYTHON_PYTEST_ASYNCIO_SOURCE = pytest_asyncio-$(PYTHON_PYTEST_ASYNCIO_VERSION).tar.gz
-PYTHON_PYTEST_ASYNCIO_SITE = https://files.pythonhosted.org/packages/73/7f/c60a4338420b33453d4f814ac0c930abd399f162b9bdd21af4b9e363037f
+PYTHON_PYTEST_ASYNCIO_SITE = https://files.pythonhosted.org/packages/2c/de/80724f9b5b9eca1a654179cae6edc51aaa0a355a9834a736e2a188b91780
 PYTHON_PYTEST_ASYNCIO_SETUP_TYPE = setuptools
 PYTHON_PYTEST_ASYNCIO_LICENSE = Apache-2.0
 PYTHON_PYTEST_ASYNCIO_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
