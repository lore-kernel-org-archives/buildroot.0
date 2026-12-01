Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B49606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hQtg5fbC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T0ch35hQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CFBD560A9C;
	Tue,  1 Dec 2026 02:02:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Np-lQS2vDkjd; Tue,  1 Dec 2026 02:02:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 83C4760881
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090535;
	b=H6lR6YLvZm2APFsdTP8c+yFgax7MTtTj7U+rfnyDnNnyCjO5ZqkObBEpSwt0EigLWcnN
	 1Yg+/P02FrNQt1VwkKy1Ifp7RVCh7toCwyqRyrJPvOTvttTGbi4VDKt9UBX7DumfA5pBV
	 KeTEMsroKIZpeF66USmOxrbxVp1403fx6RuKvVJsa+iyvf1mTAzlIOeYbpbLog82LYyeT
	 2eh2CMQhTmn2qOFu1Mc8ksbA/df+Ei8Qo3aN7KzeOmXli5GQF0D1uPxGTv5Y6LvUdyR/G
	 OMPtdlNTKXYr8BHoAxyO7v1eAzl2uc+yi0apTnj8b2N4vxeBPWVa5olUdXhD5b0/k4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090535;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=eg7zArQftCix8XsxIdl1+rgdUtJdM1ou0uiQhgR6CSQ=;
	b=Gn5zdMaWFCTnM0xnqaOzstRoRx3FQfAhbmBg+vHECJrbuMvp1laiPsYoY/3oZI0WRm6z
	 fZNmwDe8hJlE3+v8R5SYekv8fZOk3CPC4UriJ70r996tUwyE+1Fm5O2BpNW8srFehOstB
	 OGpxJsjghLFO6+oV2Nv1gZMq6ixXT8k6L8vm+E9d/H/rBIqvQyeapwqboVQn9JwVZ8aVz
	 fM2m18E5ueMF82QRt9Nq1bg6ZRMtkQLdniJra86yHrumqztfsFpEGdDqWyKSwVwLnZUvZ
	 VCri66zA78AI1fFKkjoy83SpHBOSTW9TOiw8vTnP5CqiFFP+avAx1ebt97LY9Gbm1ww==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T0ch35hQ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090535;
	bh=eg7zArQftCix8XsxIdl1+rgdUtJdM1ou0uiQhgR6CSQ=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=hQtg5fbCYFDNR4no9qaoh+lzeHhb0DuSAHYxtj9SUYGo12oO35yTx++uc2Ts8U+j0
	 ecVYIKpCNrO1846y3FxBIvKfUGe4ekUGqZSjkAZTpxgg5mZYACC2PLAZqGcvA83kPh
	 Ky8G+9WBTZESVvz0VxpzRdnNGd4DhqsFrOg6flzsY0OJNaiMZt0PF2cfDyXQc9xPpd
	 LFdO9RPVtiHhZuDoyQaFAL7I+4RQYNYBwcD3qUmQFjJYEBrUNq8y+Tetzjws/kz4XL
	 eqVd6g6Ju30mnEKwLbxK2JUsaJNw1mHgUcIg87ESirSiaudopBs8fNkaXUMhpFJzAR
	 88zzAUofH1vqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 83C4760881;
	Tue,  1 Dec 2026 02:02:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id AA1B1D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A77EE6088C
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ivVAcElhQgiX for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 33FED608C1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::32; helo=mail-oa1-x32.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=T0ch35hQ
Received: from mail-oa1-x32.google.com (mail-oa1-x32.google.com
 [IPv6:2001:4860:4864:20::32])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 33FED608C1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:08 +0000 (UTC)
Received: by mail-oa1-x32.google.com with SMTP id
 586e51a60fabf-4d37b7b345cso1466709fac.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090528; x=1796695328; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6FJfoeZ18Vnx/LeroB32JNX2V2aDWNitb5fwYn2Gc50=;
 b=T0ch35hQ8IrBIVeuGXEn1gtQvcHM1aKdW5IrgZ/78HbC0eu7FXAwEbWyphB5v0JE99
 ARToF+rZCjWF0wSeOG9wfq7jQHGNuHiB5Ugf7T4EhceusBJp8fn7Kn6iAZfxo0cm9NUS
 3YrKVGKHpLY5vjdNavV6PZfCcACu83E0Dq44s0U3a0hbaGCoPT3u3dyFxNCptkgsOoGT
 vSJWNoWyHhAfjt8CBOrqUFhLjMCMGOBBT9qqqsoKq5vkgzuLs+kio5R/HKxoyH930Mzm
 6i0/O7I7MoFQ9z6YYz+OM+7UbbM0SHkpAa4DBKegFq+8hQtHmSvP4yxTNTPwbUz172QO
 PJtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090528; x=1796695328;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6FJfoeZ18Vnx/LeroB32JNX2V2aDWNitb5fwYn2Gc50=;
 b=lWCBejzbxKk8GBLNKswCzLrAnqPuZhBHZnicqTSDW6gG8XWRzq1DgbX6UV0IP5DMsg
 +Pst6aWHeubdXQadLZPKbbIQw26tDwsS3vBf+EP2CM9VzGPXoidDbETztyZF9Cvz37kv
 ynyW8vrHrE0f+aSaWxO0EUygkYXoElqPAhQ3iEM3sQ2WYLx1X8J5j+uypG5IDvcq7Yiq
 AWLY6GoVAIpT7hjYVQjl75WDTSJqg6KbVzf2iyzmrDmKW3f3jFkp1Xm1PLgpgGI8c9rK
 WNk4/1NXyHslYhpw9bfAYDeg7lmys8jZ4uoH4egiI8hEkOoIlnYm1F5ttyKxqSQMIsTt
 EOSg==
X-Gm-Message-State: APuU4Z8SvTv92UWO1/+6cyrlCkmXTRiIaRe65Y4Z/Ygay6f4Yzny0FKv
 nR190aIgrCsq5GHmEgQPagDVGt0vnaHNKKdOHrr+NWGbE2Ct7kkVNfZl0Jch0akmgYw=
X-Gm-Gg: AZFdTZeQXoFHPGYhLU4Yz29IBpPR8AZZnMcAgwJClWNn3/0YEo3jS/v/9sBbIZKK5Is
 2tDqFJ0gyX9aaJ/YgfhWiYwHKAM/XTW9EtwyO+nJ19Jx9tWGts1Ey/EzyA6lGsJ0EfzDtlErqA8
 s3OoueA1zB8C6oXDZIsZ4EmQxIy61L63aCUANtad3eCzQXoUpjnZi3eYOb/o2LIFsBaPUrnHBb2
 bt1799ERnGGcm9KwoMHLtJ8RMBZopeNBO8wLY1LNiugqCSZbHIXZsYxp+N9zpTyCPEmoMP6WsqY
 yio4RrMDAuIGCaZaP8Sem9BBA2bYcwEXkWO6TQDjNJyM74jJnbJQK9UcxzSr4I2MVoi0AzSUUK0
 3CG3UejlO76ahGe8uBoVfKPovxhx9lHF/eT/tsnWgiqZTbV3f+eb8BRw97zCWpIC4L5RiZJ7IKQ
 4jkNj2Fpyq27ASbLBkhcJmQ1MZKe7NNhHnyva7J9YtKSoH0e5vVMXYNQWqTsoqRtepQBm1vJJKL
 zLALjfJavhBwphpXRh3fAb2uQSeJmMKCeky5v0gEODXgj07qExQaGVSxCk47zdLU25zIb2S4VQe
 ca8wwzmZtA2gM/60ger8TXW68m5x/o1dfA/Nh/YYD26pIUUE7IecIFQ7dwcMunh18mt0e5Ec+h8
 uR7w30Rv5OqZ8I6SIrcBvCRTOCEXNgTK25iLvsyCzbLBMEXHfp2PnS5JbuwZH3zQxF6rJDo/IUL
 zTiny9lp5pK8BUjRL3mexk7peWtCoV3u/rmUoaGOPEAY814ZG9y51bnU41OXYYuMWm2A9sDd78g
 rYN
X-Received: by 2002:a05:687c:41db:10b0:4cd:bcc8:97af with SMTP id
 586e51a60fabf-4cdbcc8981emr11052784fac.7.1796090527811; 
 Mon, 30 Nov 2026 18:02:07 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:56 -0700
Message-ID: <20261201020116.1873731-31-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-mdit-py-plugins: security bump
 to version 0.7.0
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix regular expression denial of service in the texmath and admon
plugins.

https://github.com/executablebooks/mdit-py-plugins/pull/148

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-mdit-py-plugins/python-mdit-py-plugins.hash | 4 ++--
 package/python-mdit-py-plugins/python-mdit-py-plugins.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-mdit-py-plugins/python-mdit-py-plugins.hash b/package/python-mdit-py-plugins/python-mdit-py-plugins.hash
index bb29e571e4..b223d856d1 100644
--- a/package/python-mdit-py-plugins/python-mdit-py-plugins.hash
+++ b/package/python-mdit-py-plugins/python-mdit-py-plugins.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/mdit-py-plugins/json
-md5  78fcde535f69c580e9bdc4393ef2a8bd  mdit_py_plugins-0.6.1.tar.gz
-sha256  a2bca0f039f39dbd35fb74ae1b5f998608c437463371f0ff7f49a19a17a114d0  mdit_py_plugins-0.6.1.tar.gz
+md5  4d32350a68f56a538fd191e44362973b  mdit_py_plugins-0.7.0.tar.gz
+sha256  26d2179227aaf4d1dc7acffe7a738cbd15cade6b5a61cff0a2cbf9fed93efede  mdit_py_plugins-0.7.0.tar.gz
 # Locally computed sha256 checksums
 sha256  4a2260d6e2cd0f5a151a1e86dbfe7d3ed552b1e2beabf9941c1ba5c49cbce484  LICENSE
diff --git a/package/python-mdit-py-plugins/python-mdit-py-plugins.mk b/package/python-mdit-py-plugins/python-mdit-py-plugins.mk
index c324f1badf..fc36f62007 100644
--- a/package/python-mdit-py-plugins/python-mdit-py-plugins.mk
+++ b/package/python-mdit-py-plugins/python-mdit-py-plugins.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_MDIT_PY_PLUGINS_VERSION = 0.6.1
+PYTHON_MDIT_PY_PLUGINS_VERSION = 0.7.0
 PYTHON_MDIT_PY_PLUGINS_SOURCE = mdit_py_plugins-$(PYTHON_MDIT_PY_PLUGINS_VERSION).tar.gz
-PYTHON_MDIT_PY_PLUGINS_SITE = https://files.pythonhosted.org/packages/59/fc/f8d0863f8862f25602c0404d75568e89fb6b4109804645e5cdfb1be5cf56
+PYTHON_MDIT_PY_PLUGINS_SITE = https://files.pythonhosted.org/packages/ad/a4/77a4e1be19fd9b08993c76d5e54979ac836b327754f1f5fecfed1b56cc67
 PYTHON_MDIT_PY_PLUGINS_SETUP_TYPE = flit
 PYTHON_MDIT_PY_PLUGINS_LICENSE = MIT
 PYTHON_MDIT_PY_PLUGINS_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
