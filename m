Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122CD606A32E
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hIVlc3J9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6B1eKMw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C399940D41;
	Thu, 10 Dec 2026 22:39:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tcMV8qcVQxfc; Thu, 10 Dec 2026 22:39:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D3EAB40C2C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942340;
	b=hnC608sbx8l4TJf9OjzV0+jmBKBNoMvVwZT3IQQt7hMJA1iYSwWzwDk71YHZcb7tk2Vh
	 veybDkolBykiAWz7rPiy2pqQgKq/h2LZk0bkvjUkqI2s/eZPvMpPsHsnGjCtcz7Bhed+B
	 YnqGanjWg/0/UWWBbDFFm5tt+CdPpVdMOWJITDMBZGyMrxBwd2hGat3l0bRaNRuj7BlA5
	 J9pxF9Ny2VuqtAAT5+LGRadF0c7YQDBu3jOHagoAbMXEfA/dIqysJ8+0o0XdrFF81/YzP
	 FyHPz6hnVzyQOmNKKRnfT0XvECkG0hnPLnFK1GZnnvpBaAfv/LRKN8TVy36WJdt1Dyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942340;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=E3lIlaT6IbajJHLWaOtcmUxY5b7+R60ayOn05A+EiBs=;
	b=DKh8djRZVrMcgL0GIdH+nHAAv++jHwYPzcvTcSVrQgnAzbMcEJdmuXe9wZScEN3I0aJc
	 BEwu0Nc8YYibY2CoKbN1jD5hCvfQrk7D4/R0wHBuef15+K9eFmxFzusszNMI1uRyI0GvT
	 xMeD9I9Ud1lR0AhGP2EoxbDAoGTVDHAFDbRnAyMXPfDr2xeRnKgY33mndV8E5El6j5jJH
	 aDEK4M12YdumTPpA+X3V4ewk016/JGbLXNv6nCTEZvP50zcVCqMMVTjeJLpdwlz4Yrq/B
	 LIpsoGXQtMNasm9vjO6LLMEJxYDqRghaYcbw1E18R+pYabAI0X2H9/CEEJVxu8tq+Zg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942340;
	bh=E3lIlaT6IbajJHLWaOtcmUxY5b7+R60ayOn05A+EiBs=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=hIVlc3J9Uc6ogGKIPYYXBoMAPZ8OWuM3MJmHPQ0U7F6twBiZNRU93VtPGcrY4U2PC
	 3xeEHizEvGzC0lVrPKVrTLilRquWp7oScVQgoEaPFa3GxvM1NwbsnIkrPnLiEZoWSw
	 EU+KMkNWdFDdhQp31u5jTcwKj+JBfVRMqO2NTgt52D/mnBIMLNS8pJbRlY7dWfWk6E
	 xS6QrV3tPS2f4IEiuFM97xwbgEFNWpPMLqHSPYxcg4eG1+v+nS3vyfRPjnaC6emm4B
	 2O72exQnlMWw3X6CbArCV7Cmau4KwgSzAlCN/+xwLOJwDWtsHr2O9fEHT+V6VpJ72/
	 2jJxrDSnOSP/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D3EAB40C2C;
	Thu, 10 Dec 2026 22:39:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3F5C8364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2557560B6E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t9lBsQEU7CDU for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:38:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2DC0A60B5E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32e; helo=mail-ot1-x32e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=c6B1eKMw
Received: from mail-ot1-x32e.google.com (mail-ot1-x32e.google.com
 [IPv6:2607:f8b0:4864:20::32e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2DC0A60B5E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:54 +0000 (UTC)
Received: by mail-ot1-x32e.google.com with SMTP id
 46e09a7af769-8470d7d430fso197379a34.3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942334; x=1797547134; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YcaqXka9tsr1tCj3eqIdJ4mFu31eC1v3q/SPkgEkn8c=;
 b=c6B1eKMw6EIFDg4cBuUtDiVm6y5UwOiiSSEvJAToo7XLF5RFadCBj/egAvJeByK3FW
 ruXvUF9SggFwYpqKdZHJhbRrX2BOCrJJrDFQ3XuSIHtY/Ud04Z9UdaZo6iLxFU1ixcFz
 20XgL9LRK4M7yUlZaDcpoDa0ZwcV9qNEyA5cHVWTX46094wIga2VVcqGgAtoUG0yGYW7
 HwD5KYiWzqiWvC6XAgKBpoI6AAqKJo/3FRBX8i70VPKe0T/edYvvtYAVuVbAfO1vRPG1
 SJZFNR8Z37VThtiibq3RQ6JKWIP7RVid1TtehuKUG6fJHbs3K2p9iOaCKMYaEM479LFx
 QLzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942334; x=1797547134;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YcaqXka9tsr1tCj3eqIdJ4mFu31eC1v3q/SPkgEkn8c=;
 b=ZhhMdnFpPWynor8bdXD17UYmxOtd47gw/WWWb8R+gWVrebyGC/Mbi7uOf5Yn1rNGpb
 H+6jgzFIxL9JMNkg41CICDFfTD5TYrVj43wO/l3G6JJ9EQBuiYbloG02Xlgc1hiilOi3
 GxzFO0uaFfi9tRYC+7Qc00geY9jSLgHI79cJuus/Sn3ubP3HCEUIyHhpRsAD50rFonTI
 GKXidtcGC8YaLVHmSHMNfNfZi01mR6A8P/+elLdtrSVzh8IR+JEGq1kpRdta0odEiPFt
 9f1Qlnph13ZuB/yBe4+mCsYq3IINerXC4kQ0kp+dnLZU0sV1oI51WdIXOeGOcDGzUZGZ
 r+ZA==
X-Gm-Message-State: APuU4Z9Q3rC9iYpoegkqCHtCSVa8utUl0q/44T5AO8m3H/yOtR8lOcjg
 I8qCQSw6NqCsNRSvRTYAmKfI0Mmozsj0sLjWcmF9vR7pXJ38+eBvno2OarFErAivRbA=
X-Gm-Gg: AZFdTZdAsHisRreMLkTyewl7hKEl8KrxT/W8Oqv0OXAbY8oWravWUZizPBgLIp9NQ+S
 2brdhfauftG3Jm0fK1bM7IPcrEbGRQCYP6JqSCWCPw3O30bQOE650sCANRGDFgTVFrMmP1BNOQE
 M73O2lu+hTnj004dZo30lp4HosZtngbCvSymgZs/Q7xRjFiFaq20fr1nknd7HcGXIz2n+bYcKW/
 +LcnbQbK5YK879n7qqTGq1fXP/YI48onPW68gEArdyBFNaHY9DDs30VU+Vgc8pOwFZq0ceVHtUx
 YOLmbvC3ir47smtsIDTnZuiJ2FGYgr0LKmdA2Ry8vA0xi25JYZhc3IkntvuOGCz9qZ5Qk8MtpSa
 VxOkmwKZedrvD4cdZiydQ/GMubVo3b7FXEM/upRLCrKYI3jNX/brb036nkPHxs0wgsOjc8iBNYG
 fAjuMqY5xJzDoqXhqLFj9WZYDQJLGvHzU9dlOQMTzXlVsaQy3/uGKNXdBZ5Z0kFaiXoM+vblw4a
 z8Ppd/z2aTlFeyNfwPl3U50405SVmSovSZOpBlt2GuvF2XnaOUQeygMPX+oaehO0/xh0eRvE8+o
 UPwWDBDZCkbnIte7NC9WrmV2dP2X6e5wqCbocOmwfiibGlXYF3xIfeUHambYVKcJc7X9AfKdatQ
 neneazSVbpvCfgDFyo09G5pc8bda6OQwNAepFFhb7O7oVyJv1mf4X2G1w9/UCkioSHXwXdlKr72
 oBersyzZBijKFsiP/DY6NpgO76LFqEa3vc6zTXdCaS/mAH2ElZx9WIclzHIepdyLC9I1ItH7LEK
 0nL5IVkYKFXmWz/Gr1rfJHw
X-Received: by 2002:a05:6830:2b13:b0:862:b2c2:9abb with SMTP id
 46e09a7af769-8645bf4266dmr989790a34.15.1796942334106; 
 Thu, 10 Dec 2026 14:38:54 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.38.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:38:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:23 -0700
Message-ID: <20261210223840.3536640-9-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-engineio: bump to version 4.15.2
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
 package/python-engineio/python-engineio.hash | 4 ++--
 package/python-engineio/python-engineio.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-engineio/python-engineio.hash b/package/python-engineio/python-engineio.hash
index 9a2ed24787..70372a3391 100644
--- a/package/python-engineio/python-engineio.hash
+++ b/package/python-engineio/python-engineio.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/python-engineio/json
-md5  f1b5200c2ea4546cd80fa604a2d7dc57  python_engineio-4.15.1.tar.gz
-sha256  1a412e798a90c64fabe7b20798939ae6d4a03f34da8a33d5a21a25a8bbbc3612  python_engineio-4.15.1.tar.gz
+md5  653e09220775f2e00ed2d74b821ad752  python_engineio-4.15.2.tar.gz
+sha256  e0e3e5229cc0caa586a97099c30ee9a547458b4ebae4635f72a6e171c82ab491  python_engineio-4.15.2.tar.gz
 # Locally computed sha256 checksums
 sha256  c9e97d3dbc1fbbcdb4f7808b282cd646db887aff4f5313fe6bbe8d4c31405a9c  LICENSE
diff --git a/package/python-engineio/python-engineio.mk b/package/python-engineio/python-engineio.mk
index 0a313045b3..6d4b59516b 100644
--- a/package/python-engineio/python-engineio.mk
+++ b/package/python-engineio/python-engineio.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_ENGINEIO_VERSION = 4.15.1
+PYTHON_ENGINEIO_VERSION = 4.15.2
 PYTHON_ENGINEIO_SOURCE = python_engineio-$(PYTHON_ENGINEIO_VERSION).tar.gz
-PYTHON_ENGINEIO_SITE = https://files.pythonhosted.org/packages/dd/91/b565807fa922620ed575b412bf978d032e4c5d79558b400fdbfe1008c95a
+PYTHON_ENGINEIO_SITE = https://files.pythonhosted.org/packages/2f/48/013adbc7e02adee9ed43a83030a547eec2ba7a593a8ff5d9ea9a80f36d62
 PYTHON_ENGINEIO_SETUP_TYPE = setuptools
 PYTHON_ENGINEIO_LICENSE = MIT
 PYTHON_ENGINEIO_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
