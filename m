Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8557606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oEupnGtg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rhJn7aVc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 810EB8100A;
	Tue,  1 Dec 2026 02:42:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D7i3cq0vpG_o; Tue,  1 Dec 2026 02:42:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 905EB80F89
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796092950;
	b=nYG5Rm1ojDp75yEMWVMh7TSlFCgnfkHBOMjY2Q7zCppmz2zL5ZdB8tSOuCgn2BN4u68l
	 kWLvhZzkh3TmCpIMgxXsgAofeeczxNjUyTIPB9A66V+Q3yrDV6VqYSeKffQ9nTE5/8FBB
	 9saSvGAKnzyzjITuo46CBsQI+6IBg781LgWlsCEcdWkpys9x92gfOZZuXuON6utw1+Vhq
	 KDK6+rULVdFw9YO7Bq5FvpjvxIqoSI8uPfhrA+dllnAD+phKTxNRdYy76vAO2HtnF6X6Z
	 tKMGKJDJWY8DmfyHa50Wm3bt2xgYnlpeZqW3L5pyUuQVIPvPLpvmoVIt8lUivMB3n+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796092950;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=OXSTgOAz6x6ai2+dmSBT28i1EJu2mkO1l4trQDniWNk=;
	b=D9r+FuEN49Sqhal8HpCkuOKXa53PXm88HCwY3ByVYpHigUcOH7k7MpMSTf3FccAA9fEI
	 X1hvS0q2/O8orKYo6efr2hlRwTrJxwiCKuiZBDKUJ/MBuPugwMpIFHWLUezDSDpPsNfJK
	 T0Z4BzFUstU6rZTXYqQ9fu/vj6tb8fUK3QzD8/lIBjjNIbxVXOCJ4BpUH9+juf8jTxOKm
	 ikMHxx9sbzSuYeUGsvmyR8Op1IWlYiqgGStY8HuYJ1D50mGZcldoB7DuIbfDkVXqKkVpl
	 w0h6jbNJkjc+4B3NRUCZqr8yF+E6m5QSvjbH7jN0VvxgCh+YgrlxpGe0t5FpKrnSLEg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796092950;
	bh=OXSTgOAz6x6ai2+dmSBT28i1EJu2mkO1l4trQDniWNk=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=oEupnGtghoAnVlrrVpiEszDgleQEqR2CBwSXnJCIQPeir3jMK7oRmNKGyW4hP0gjT
	 GRsKVMzzssgZGDkOQlLrPRC2LPwfRuQyjFLPiSIkVUSQC8I/us+o2X6+OrjcFfZcck
	 VEOCOUGRJ5f9Zm4D4BDZ1JnI6aUjU1TOKwPX5iU3zVF4nthj7imOQ/SjN1bf0WH8eb
	 w1Bc3e0nbvx4OuXROvXTtTpe4Plfe+c5YJrp9wGFa4iMvBVtpnceE/95bCu5DraT1d
	 iKW32pkBmcpMKyGDXsPOdDVPIQJy4M4/j/tu4mcgpr13IBTRvdE0rOHr2azVKrGR7m
	 WkLppSgbB02hQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 905EB80F89;
	Tue,  1 Dec 2026 02:42:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 96188325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:42:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8712960794
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:42:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6MuroiLeYtaj for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:42:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9003D60787
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c36; helo=mail-oo1-xc36.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=rhJn7aVc
Received: from mail-oo1-xc36.google.com (mail-oo1-xc36.google.com
 [IPv6:2607:f8b0:4864:20::c36])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9003D60787
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:42:28 +0000 (UTC)
Received: by mail-oo1-xc36.google.com with SMTP id
 006d021491bc7-71ae5389c00so7112994eaf.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796092947; x=1796697747; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gRJJ/6Orp9Ftfr+EfbXDQKpHIJz7Q6IPz+47AV/cIjE=;
 b=rhJn7aVcJqoZ2q9I3HVZwhqKJh6S5S7WjLC+GgK8b1yGNDI5PlPh4cULHdDN5BTL3z
 YoIWQdh9iAIiHvyYiRLdtQbNZyexd2ILwhxbqpjWK/I1cTgswzpCdsWvyLbi8Xp4bLli
 lS+/DZty2L6JVYkOEhlRASKaqDFlD/UZc2q4/sNm4evlEcCApaNf3Lla1SYtbbf6cK1y
 Z98mp7MI7E9u5qIjn8VpQ2rDd9px9a++FcDOQ0KxTAy5QlsY6gS2+qq9Im/810PZvHde
 hdaL3jm2sVIaAoYXUaBJfwlkdQKTOpPH9/9f5QrvfoeKRdEX+QE9Pg7KJGwK/amTHuTr
 o8Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796092947; x=1796697747;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gRJJ/6Orp9Ftfr+EfbXDQKpHIJz7Q6IPz+47AV/cIjE=;
 b=V96BbVKo6Vu8Bj+VmpVGbFMANUxwEJ3yqyG06eM1J8gRdxUb/QGKnvU1th/Cxe+xrv
 HPWQkVwJCvLV/4Mq98M2BTq9BjqX7rOLtZu7eRbKdsM/xLtUkTcHBzlWkBgjfwZbOjHw
 DAaEzYtQ09t2HfeEOHWilfly4SBxWq8kC4hSFlH7NBhpRUErYyBsxI0yH/ZJyXNRCTFC
 X5f6/Ruh1CsVUY+vzw+XCYMQfqENM62thisOF3L+hoQHgaFLPeTL40p3B+9OA0l+YEQ7
 Ez50nrvGl+0FKW6UBaVkEZFfJBwHa56JsMeBPWGemPlqxryDJ3+0eaCa+wkGd9v3fc4w
 EzvQ==
X-Gm-Message-State: APuU4Z/7/kBjD2+Ac6apVDMBtA4vpDvbZ8RHUO4XdZa9uBJUqjoscojq
 +ZxAHbPm1imxESvovNwjD5RuhbkrchOlOvzwcXTxSNcleou+Ib1K3U4DejRcMab//nc=
X-Gm-Gg: AZFdTZdF6c4fl7N+DzVyP5l70qv2NEgDv3/9y+ZJFrwo5cG7x640T3p9ZnJqo8YV2kJ
 mhmtpfcEAA4XokhKvSBqblaTm0GXS30Zv/UeSMxlHoxO+xSLdqmo9X2S9oVWTCNzGWDO7QS1Fl6
 8L5aqPn6SRLE7o+mWmxEpmiKp1lAP5ybSOl2xwHIT77tSyarfoSPSNW5hsinwm+MxOJmTiPuTHf
 F6jRFMMhSCMhOredP9ZaTxp24H4aGddAsyoCICKCX04Yf8Fs7rjUHGzuThnoT2zXLP05Y1SHSMc
 j3AIX4s82fMFDBSnvjJH2wWDY2mL77QV3nzhtBru/sJBy8BIoYxg7QolvNYDu+zmWM15EoZpsU8
 1LC7M+5zjoJ2kGh/mGVDtVI6Q5zAZg8nBZeLAbpg0lKRPFMNNTkKqQ97Yzc8v30/xnGNkQ6ieXD
 335RNVQK7h/DNbct/MzKoD6+7pYogCqC1WdnP5BfsSxvBkdgF3IeuAcK2NdnAaly33G4fl1qTDc
 Bpfh5dyqMAYDlFfl0f9VJbo4sal5svd/b9Eou7TpQlGa6aISEHvAXcV28940YbUrHhBZn3gyKo0
 HvWsW2JAr5KEuIeyqsGAVhpzVH6uU9miqpLP/pAsaMRqpEIfttYV4smDxTpABileicvDJh1sX/Y
 maHEAB7ve4t17fz3XwTN9jHeGdaCCqHotAuJ4GcDj1GkCmBOOEQr2r4dIgDcCy6p3rRzqvFSmxA
 Ci+DZOi2Hd17e3REYaVYmH19TRVSkUfl6WHyMeNyDxbnbPEufgO7mfvjAwEHuJ80b5qjPQvpsog
 MU=
X-Received: by 2002:a05:6820:f034:b0:71b:3fec:38a6 with SMTP id
 006d021491bc7-71b3fec4b36mr28563215eaf.12.1796092947299; 
 Mon, 30 Nov 2026 18:42:27 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b37ea818bsm24914023eaf.1.2026.11.30.18.42.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:42:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:42:18 -0700
Message-ID: <20261201024222.1876061-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/5] package/python-packageurl-python: new host
 package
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
 Fiona Klute <fiona.klute@gmx.de>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,PDS_BTC_ID,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Needed by host-python-sbom to generate package URLs.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 .../python-packageurl-python.hash                  |  5 +++++
 .../python-packageurl-python.mk                    | 14 ++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 package/python-packageurl-python/python-packageurl-python.hash
 create mode 100644 package/python-packageurl-python/python-packageurl-python.mk

diff --git a/package/python-packageurl-python/python-packageurl-python.hash b/package/python-packageurl-python/python-packageurl-python.hash
new file mode 100644
index 0000000000..9d08e47e9a
--- /dev/null
+++ b/package/python-packageurl-python/python-packageurl-python.hash
@@ -0,0 +1,5 @@
+# md5, sha256 from https://pypi.org/pypi/packageurl-python/json
+md5  17b4e2291bacd545758f1c466f3db7b3  packageurl_python-0.17.6.tar.gz
+sha256  1252ce3a102372ca6f86eb968e16f9014c4ba511c5c37d95a7f023e2ca6e5c25  packageurl_python-0.17.6.tar.gz
+# Locally computed sha256 checksums
+sha256  8e442c79545ac0c0a1a2cf0cf213312a45826acd6cdc6af223447dd5f708ee5d  mit.LICENSE
diff --git a/package/python-packageurl-python/python-packageurl-python.mk b/package/python-packageurl-python/python-packageurl-python.mk
new file mode 100644
index 0000000000..dcc38f0cb7
--- /dev/null
+++ b/package/python-packageurl-python/python-packageurl-python.mk
@@ -0,0 +1,14 @@
+################################################################################
+#
+# python-packageurl-python
+#
+################################################################################
+
+PYTHON_PACKAGEURL_PYTHON_VERSION = 0.17.6
+PYTHON_PACKAGEURL_PYTHON_SOURCE = packageurl_python-$(PYTHON_PACKAGEURL_PYTHON_VERSION).tar.gz
+PYTHON_PACKAGEURL_PYTHON_SITE = https://files.pythonhosted.org/packages/f5/d6/3b5a4e3cfaef7a53869a26ceb034d1ff5e5c27c814ce77260a96d50ab7bb
+PYTHON_PACKAGEURL_PYTHON_SETUP_TYPE = setuptools
+PYTHON_PACKAGEURL_PYTHON_LICENSE = MIT
+PYTHON_PACKAGEURL_PYTHON_LICENSE_FILES = mit.LICENSE
+
+$(eval $(host-python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
