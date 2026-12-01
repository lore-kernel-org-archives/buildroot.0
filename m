Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CAB7606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fXsucCB+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNQkYzNe
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E3698607FB;
	Tue,  1 Dec 2026 00:20:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hrf6tY0_cSIn; Tue,  1 Dec 2026 00:20:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0B2FE607E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796084438;
	b=DIaAh90X0FhIfaQhTdGnk99ot54zafBBJiUy6/PUMr6mAaiT0xFELBTQXlY/7M3t4uQD
	 EKwhPqcIY3KdvlUD7b6aRCwHGnokZUcAz7IqYX3ALUz5jKPh+2VYbbPLnXGYcS/OmnQ7C
	 fwK1CeqRUKbhjJ5sdAGEzytO3iB8xPLlOzDMtUwl+O0b0iNroS8CM2YRXMb9/JdzxuIV/
	 6C0Y/xxuTtLZ8KyeA3mj3bZ5n1ZifVvubsF54vhkPcs9tHS9Iltl2ec1lBZ79Qvuc773x
	 RT/z0EL/4HScL34nSXBJKIvDuDcUYB8/w5M+Qpc3N1WUqk+7UAR2xRbL7LQJ367HgqA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796084438;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=wR9tWkuYTt3ghnsWF4qNC2BizfwRMHw6L6V8O8cYS1I=;
	b=OwyXqm26F4kADOn8covQEa6IjvG1RVv8KtpIOknDU7ozmIuSmgDZLrhIRHQc9kdjeaCZ
	 c4vcpCuBO5c2z8or4Y/J5Dz4ri536qsLwx2RzlfPmHUq4qdsoSPfkwen7NeQQKA/sjuah
	 MZ2NLoTuh43EjWjeamvPeu0ZomzDEH0scqli8AeV0zxLrkG/c6/rGJn17whsLGIwBZeCd
	 ftAsSaQ1fpuqLGtuiTvbeTGHmJjNN6xfEp3ynC/f7kxV7MzMQNcRckrqDiOzd1JlR824N
	 fueE+rENrgwjLeQS+MnBLnbqFm8Q/MWUiZvB17QAZ6m+tWOZ7S477yjY/No911kk/eQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNQkYzNe;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796084438;
	bh=wR9tWkuYTt3ghnsWF4qNC2BizfwRMHw6L6V8O8cYS1I=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=fXsucCB+UgoTmw9eA6coow0Cuu8Vm8wsGeMveCQ+EZg1ZNYngBk7cz8Hebyf2JouA
	 4NS75+e4Pp5le0E2SFs6qTMqeDqxndlGN4uAspvkR9e5wQ0ViPtdxrUCm2IA8+/PLE
	 uGxsxgKCf8SPNibjsIBmh65Bpc85rDVStwKABTFSEH0XiJvei8ysYdEtdknW/t9tcU
	 2LwZVAvFzwv9PiX+YyFXVHYShFsFE8WQR8InCbzhzxFRQMPZaRDsECINk5mTUhpuWG
	 07WyLNX38LmA0u4LvbFx9mWDpaT7pT0R6wyV9RtPfS+7xWPW/6PpxynejE3wA8Uqjb
	 FFpeW5AYEDhEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0B2FE607E0;
	Tue,  1 Dec 2026 00:20:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C0427D41
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A5EA3607C6
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cfGUbERayWW7 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:20:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C60FE607BA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2e; helo=mail-oo1-xc2e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=YNQkYzNe
Received: from mail-oo1-xc2e.google.com (mail-oo1-xc2e.google.com
 [IPv6:2607:f8b0:4864:20::c2e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C60FE607BA
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:35 +0000 (UTC)
Received: by mail-oo1-xc2e.google.com with SMTP id
 006d021491bc7-716d052dc23so5432027eaf.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796084434; x=1796689234; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YYGCt473o/aAm0+DVznvG1jex25POhPwPyuoD1xF8tE=;
 b=YNQkYzNeacAkQTAZhVbrmBZQXvVkalFQZ0M0enwaSPRKpL89EICccjWYdlweyh1p7K
 liX+MjUaTRdIECMa/olPta2y+sbccYp/P1ZZbUS8ErQXmq6ZTx2r9HjWwF5bA4+gpF7l
 Fm1NDx4Q2jOapjVXRT9aqqmPeyIj5o1U5rNR4CUgOyPXjWcKiepY16qlgoj3CyZy5NAs
 ptTUbpSOb1TVd9H1R6zaG1tVpKdm6+v/aclmJcLCt5RrWkJCZ6yhu6prnjVtmIpNyNfH
 qUJRM+yWP2lgNUhmpyHArN+be8yyfJX7MuEzCSFk0qqt1rRg7xtlxAAsW2xRLzqm2b+0
 FJbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796084434; x=1796689234;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YYGCt473o/aAm0+DVznvG1jex25POhPwPyuoD1xF8tE=;
 b=LFC0570BYWyYIebR7O94wdpKwAab5vN7ywfI+1hpsnmM7Q7jTe6P47iFEvhALG2v+x
 Kw4vPwjiaTtqUkUWIP7WSGGdcu8z/x33l6eQ1i/wDWvPlRzWzCdotScBOlJ29o4g0VyM
 chPDxPvLMxkIdOS1geB3HZQp3f6fKKJqf0qPCiYi6a60uj/FFQlQnBNM/exYG9FeC0SE
 2iXn1f8yjneD8lb8EHoY/DrXnJptR/8iyHGU2ecaNZIc36uWRr/2Jc9tCeUr/LNIScDo
 ZuJjPmLWCCuO3y62eH3jgFzFo9DgskQweHXY9RkU+DEHyLWtpsFExFHhUxCupUQOL7Ag
 ZUdA==
X-Gm-Message-State: APuU4Z8FPK267l+Ky+5UqY0keT90/sUaosHLC37S3FLWRzdXnQIdRHM/
 v5JqtIok/MwxurXwDNZN2yMmCqdRrljorzZLLzm4tNieVQU0r0GlBN9T3kZIVE4V
X-Gm-Gg: AZFdTZfM97yEKgd2yopOxRvwiMv8PU99qxuv3OECNGMYEytWminhdkvYOUYmLA9+vIe
 uvm0/tvGNXm0VO1RlZSI/njuwHFKiXNpvN2IWOpWFMLgv7+CwNI88AcQ0MTSOgRzkny8OwuNNp7
 7bxtZmqwUyXz0yXa7YupbaCU6R8qEVPddGz392nhe4fQngXb4MDIoIHIZa6ymQnVu/7KRTYOJhu
 fRrWxUyKa8c2jrScuavKf1rDJhW7wdJhtfso2o4gm/bhqR2mXKxvsrFZxrlTApeacN9Hw4T7JSJ
 6QzWX1IXdmexHT1EOH5pdLRt0qEHp71+SPeUMNfQqa4tgzGTs4tGnNXjb51MRqfmMlaiz8nyulo
 /njoM3NNAbU91MO8k9Kl1uzodq1dmz3cYugFIDT6wglQwuts058E4qGf+Zm33R4WhPsQ6tDyC57
 9Bzd68SQO80KVyuIHLXhTfhMTsGDeUG94Bm6vHEMACtBPoRmT67pveJRvhFlJ2KLa8oawzADm/l
 7aYt9T6AlrdsO7sX30ZjHAvrzRW2refbKe4M6+vmY8HmTWphZXbLexjzF4/3H7FuJ9w1pDUeTi+
 mIdMkWx+rjjcmD9PF0WpfuiLvkCkCGZO8pSXAfINtnSrUXDrA4o7K1U/RXqAmaa3U41MKVvfIuD
 ZZTD79LiEiW+QncueTSNAtfFViIbKkeWD+DaVxlc4uvFhidWxsPrDbImz1c2KnPdy0itiXt5EBj
 Co1BEPelOUJCo/riuv7UYSbDwxHWt9T6VFs+msnLeiE40LZLQonR5a0Y6UvSQhW0fvUB2nCTNg5
 3cU
X-Received: by 2002:a05:6820:a74f:20b0:71a:f5b7:e0c6 with SMTP id
 006d021491bc7-71b394e1c5bmr21023170eaf.51.1796084434468; 
 Mon, 30 Nov 2026 16:20:34 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b38015c51sm23726743eaf.3.2026.11.30.16.20.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:20:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:20:01 -0700
Message-ID: <20261201002025.1461003-5-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-cachelib: bump to version 0.17.2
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
 Daniel Crowe <daniel.crowe@maxmine.com.au>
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
 package/python-cachelib/python-cachelib.hash | 4 ++--
 package/python-cachelib/python-cachelib.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-cachelib/python-cachelib.hash b/package/python-cachelib/python-cachelib.hash
index f71be417c9..2eadaeaac6 100644
--- a/package/python-cachelib/python-cachelib.hash
+++ b/package/python-cachelib/python-cachelib.hash
@@ -1,6 +1,6 @@
 # md5, sha256 from https://pypi.org/pypi/cachelib/json
-md5  e57c5f1465e91fc49c91ef315fda545b  cachelib-0.17.0.tar.gz
-sha256  f3c7dc8d3c1132ab699681ffdf8a52d341d9425ac1401c538cf0b1d87b1677c8  cachelib-0.17.0.tar.gz
+md5  fea3771b08ccc0305a18180f7004f12a  cachelib-0.17.2.tar.gz
+sha256  583958fcf24a89b8fda57a4d9439162dfcb81a3a6199bcab7154b9844842bcdf  cachelib-0.17.2.tar.gz
 # Locally computed sha256 checksums
 sha256  cd418120812dc2626281ae027e81b648229d166b5aca7472cecd510038d36e7d  LICENSE.txt
 sha256  1e07e9c25f2618a040560b70e63f42259eab24e558d0f3532e6163d751cb4eea  docs/license.rst
diff --git a/package/python-cachelib/python-cachelib.mk b/package/python-cachelib/python-cachelib.mk
index ab51cb586d..3b64620c2e 100644
--- a/package/python-cachelib/python-cachelib.mk
+++ b/package/python-cachelib/python-cachelib.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_CACHELIB_VERSION = 0.17.0
+PYTHON_CACHELIB_VERSION = 0.17.2
 PYTHON_CACHELIB_SOURCE = cachelib-$(PYTHON_CACHELIB_VERSION).tar.gz
-PYTHON_CACHELIB_SITE = https://files.pythonhosted.org/packages/c6/f4/b20875916b83f68775093554ce2544b12255396ba69abd93d8903cce0feb
+PYTHON_CACHELIB_SITE = https://files.pythonhosted.org/packages/67/e8/f7e968e40ed6c07276a5ab20bda22e9ed6a3f152292787995f0d5ad2ef16
 PYTHON_CACHELIB_SETUP_TYPE = flit
 PYTHON_CACHELIB_LICENSE = BSD-3-Clause
 PYTHON_CACHELIB_LICENSE_FILES = LICENSE.txt docs/license.rst
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
