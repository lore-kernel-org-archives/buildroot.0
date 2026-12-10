Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A65606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=l1tAgS1L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpPr4rIV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9BD0740BD4;
	Thu, 10 Dec 2026 22:39:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v7FSSCIbwXvt; Thu, 10 Dec 2026 22:39:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 944F040E49
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942389;
	b=akOs1yXlKJTvSk6Gvs0JeEyr9PhIHsRBkg4vCMg3w/C2IflHuFSaTDXSBM28+UruyoSp
	 AnERQMI9UI4KHVjrPkK3T8fnrZQNQwN+xEyPN2G38/mE/ZYgAuIL+oOotxzWTtfxkSVGI
	 E/alAg1GMrjt6x9K2LnoEwTEhG0XbCT5gZUaU/9A66+0C4qugDy1vk4xlTdXwKKKK1pmG
	 1BU7LktkHV5+w2rzlq3M4CPgFri5wAtjm1vwkXJLCFcT1g5BhNn3dQXJFZSb+hHJzTnG5
	 t4Fx7OmNTxRTcchiBUT5QQJUYDp+sYu+hr5ON92pfyB8hDo5FcGFwu2EhP+syBLdJ7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942389;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=CGr4e+WgAnbJ+6+FXfkfhAMGbboRR8swn7hWZmzhV9E=;
	b=lQyI9N+diZI3uPyIv+wE6PLuE7KUR4oyyrdFNOBVfDCibnPNdWo7vlYhBLjwErv3/cbY
	 gEoKydb0h+kD7N+NH0qx4CshJvvnZMMmZyYginGGOAL880Yzb8n2Nt3Wqc/3EsZ+CMJfX
	 7Ld2GzNlwCcfAE4RJEOtwlf2IO1l9fiLVfwUDQYQ4qqFh5S7yFh11ckdtLZPiLoS7c7Wn
	 j9v9Qotar5E5cO2iqQXx9Zme8DL2eF9pHQ6k1Sp8zIgXR+vEi7OlktIxnH7aHzv7n+lu2
	 C94GaUaSdHxiecNaNzVHGB60+tvvvCLdfljPWcnbDR28X/EzE2ufDSf3dXmYSqnaJMQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpPr4rIV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942389;
	bh=CGr4e+WgAnbJ+6+FXfkfhAMGbboRR8swn7hWZmzhV9E=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=l1tAgS1LpYmOFNo9k9CduqWvWi4xpZjJ66mfPVSVumbGzUjmFTB5M4IFoMoNHOwiD
	 aUJ1sUYgttYNl0q7RLaeweELSWr2BE+9N095zijzJAmtjBTv7gyvHc/PBUQElS2Z6j
	 wSySgMxp9fyuov4aFDwcEKor0ZM/vJ5AH6cPEFtOUjtdjcm03Ik759veWVUPaK4cV2
	 +MjB3nNLskdp0R0A1kDXeX28GFiJq7kb5UxqRbh3B8jhRQJZQtaSd0Ag5XajwV8ON+
	 08bNODoJ5fB2wgEUk/28PKCoBbx0Ql67sZZYP6Udq3d79PD0DEqYh0A02MkuFLIh1i
	 mvWNEnVudrdag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 944F040E49;
	Thu, 10 Dec 2026 22:39:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3DCB0364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2E2B140DC4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kDigRU02J34R for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 46A1D40E33
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::333; helo=mail-ot1-x333.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=wpPr4rIV
Received: from mail-ot1-x333.google.com (mail-ot1-x333.google.com
 [IPv6:2607:f8b0:4864:20::333])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 46A1D40E33
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:38 +0000 (UTC)
Received: by mail-ot1-x333.google.com with SMTP id
 46e09a7af769-862b3a39d0dso215122a34.3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942378; x=1797547178; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nM/1agIQZTAFmXLHQ9bfVtRcdBrSfIWGeuIRbLsP4TQ=;
 b=wpPr4rIVGJ3dcDCJtl4SQU1xFuSLteHDql9cUldaa+NtwjNqMFEOFvB29KTByJBDvh
 oYU50L9yR1shVJCJKnokcJjWQK8so5B1xW18+wYudVrY1pHr91q/aSYPMlSNLNGhTaan
 XmsD5O2lS5MBtmukyQFgKH64rBWyz1hw+0jqdJj1ADzqP5N73vlVjZ54daMaNwbaR8bf
 bd6fa8PWn6fVKY+6FbqqxCt80/XwcH7BN9cDoMtLHi070322I9Vtx6t0yIeIwEeqj+eg
 VZ7ed+L/OgnyyS89dywTfemymOLzsZWLQld/bpDJRldqsQqlrzI59/yer+hyswdfum7L
 +X+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942378; x=1797547178;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nM/1agIQZTAFmXLHQ9bfVtRcdBrSfIWGeuIRbLsP4TQ=;
 b=Q4EEUAYPzjv1EBQc4AjltkgnGnjnKDf8US8YyhXSfPfSaQI/S5npn/UiH0vS9L+aO/
 heFcEK64rq7EvBFbXlqEClsS73oPOe5aG3XyD44cDOCCDe8Xib++tJMQb5PViIFJ5vuj
 EAziFwdqdRj2fLluOp/63YTQ8K/WrxqDr5Plfgn+uo83oFGFGQg/DFpfdZEet2rAyT5Z
 dCznsKP3wrgRBnXqGDeaQ+bwXHa1OMzaAhRjlGkXB2ntKdzEiGxm2dEGQMoCJsj7RJps
 f88mzIdMYZxdDQ7Bg/9XLYlg/YArrZCoqNQsWgSW3Qe48bQERBLV9zHwYX1EcNPNt8W9
 QAjQ==
X-Gm-Message-State: APuU4Z+nRJkMQZsxjIuD8Wv6x2HNnJgAscGEivk/kuNArhgD/7J8JW/O
 WiNZCVgV9Lb08M7tXyWdHPQPg/AkvbefST7e5Slt4ochEWW0EQhO7TBapkChLvELs0Q=
X-Gm-Gg: AZFdTZd97ZDCAkKn5CcdKBHS4vEjLsKX2f+DEQfNqVlLfbxxCBZdt0CtohgRVPicNWn
 9qlu1U2vJ0A8FiIRhhSAs4TgdMRXdj/jqYW2JGTcSd/uxL2xa2YV/8mQMctMMiNiVrn9S8Eghsz
 +cwTMXfmgD5m//ShD0LRQ8VpKpZJWlrXKeOctmCX8oZ7t6Y6RRQWbHtHa3vhNX6aSanJIBJ3WXa
 g8MtAK7d/+rTLyNJpDMNuwdM2ZyAuAJt2flOPjlHEwGDOEbCiPzbzhNwS2UOUiVRcUvggDQRr3v
 Bd/ZYDhSfZ+VJvAK0YWN1GNvL3VFDFZspiPe4ouzjCfctdvWyaCAVE/qo//3Xt6DoXL+0ppSGGZ
 Mq9QinBzZoaU7W9zWgZLtDgx7Q7V6tGSTqyvr8mXl5q5Q/uzTwNb+E9J0jJyYpdxewjLu/ff/42
 5ERNIBVrzJurZoNlslqEpP1nnRtnbu3UOnxTAoKZhSWsZdS4trvxzBLKr97YPXjDF9po+wQbKEK
 wSQbkJMdE4J8iG6HGjcncLniHTq0qZ23AR5pqpZ4K6uTik6cfCYL0Q6ve4koUojZFJhR+GIGyGN
 bN5E8bdgXwaE5cpgpGCUTVAgFr0PZhCB67IjwNNJ11rUNJfHa82fnnEJMraexxojAoYgWC7jgNN
 8lFwto1akGhlpNLbZs5lDcbUDsKxv8TDBkRmWaj/YOYDMkmBCKZhP0yI5VcOf3hB33QkisY1ipn
 YuMazW2QDf6wySrUtaCmNJ6iEzL3AGVz0MPr6DAr9WUphRl1VIFfsSkjmHBSa5xEFmVvVyYfyu3
 LYV6N6wPuXgBWTl7DJlGECK
X-Received: by 2002:a05:6830:2b2c:b0:862:b085:cc2e with SMTP id
 46e09a7af769-8645bf8b69fmr1120205a34.25.1796942377983; 
 Thu, 10 Dec 2026 14:39:37 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:51 -0700
Message-ID: <20261210223840.3536640-37-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-tornado: bump to version 6.6.2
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-tornado/python-tornado.hash | 4 ++--
 package/python-tornado/python-tornado.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-tornado/python-tornado.hash b/package/python-tornado/python-tornado.hash
index de99507111..83ec40eb79 100644
--- a/package/python-tornado/python-tornado.hash
+++ b/package/python-tornado/python-tornado.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/tornado/json
-md5  850fe7cdf146289e986315f5daec9be2  tornado-6.6.1.tar.gz
-sha256  28e6311402af59c8b02e3fa0f5e7d8eb465b25081381803b127d97e6a4395d5a  tornado-6.6.1.tar.gz
+md5  b8053c557ed057910a2570b01b654c42  tornado-6.6.2.tar.gz
+sha256  1e33a35c0c4add27f741305ba03a8730db5d15d2198c7bb85101843822bd1595  tornado-6.6.2.tar.gz
 # Locally computed sha256 checksums
 sha256  cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30  LICENSE
diff --git a/package/python-tornado/python-tornado.mk b/package/python-tornado/python-tornado.mk
index e0b030d4f3..97f2817e40 100644
--- a/package/python-tornado/python-tornado.mk
+++ b/package/python-tornado/python-tornado.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_TORNADO_VERSION = 6.6.1
+PYTHON_TORNADO_VERSION = 6.6.2
 PYTHON_TORNADO_SOURCE = tornado-$(PYTHON_TORNADO_VERSION).tar.gz
-PYTHON_TORNADO_SITE = https://files.pythonhosted.org/packages/64/2b/8ff2b41620cbba0eeb0862fed21dcaa5a2ad36c6dd9bb465f9ff7a147be2
+PYTHON_TORNADO_SITE = https://files.pythonhosted.org/packages/d9/6b/2d39e2981c79955ae24297126a381653932c737d67fb9344759798a1fe50
 PYTHON_TORNADO_LICENSE = Apache-2.0
 PYTHON_TORNADO_LICENSE_FILES = LICENSE
 PYTHON_TORNADO_CPE_ID_VENDOR = tornadoweb
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
