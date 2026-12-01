Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189D1606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KtZZvVjN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZvoT4wUa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E0D3F607F3;
	Tue,  1 Dec 2026 02:01:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4tBEVFfVJEPa; Tue,  1 Dec 2026 02:01:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0DD8260822
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090517;
	b=LU4urLW8kkO3A05SHlNqFjbtwmKdrzUbCGdgI1oIhjRVGGkgRVXEBfyybbcizuzPqjqG
	 ao9MQMIox04lonI5cLYllGvZ/j+AWG1+2uT5CGrde87AYkq/Vwo2zLXoSrsi0YO5oAMts
	 GnTeCDWHvfeawc+2OY5uKUZ/ocke7jsAEEKIHjeqrCOEeZNPDNbrDk2ClyTp6coG1iNKU
	 JHzgV0S4zQBbG7xCfmevxrpkYn9qoUd2os4HXiwBvRALzT1UXJal5Rcyt/us8JRwkqhjF
	 Zki8PMnWINFvEAIS8VWKDAR+EqayuCwIba4nbedLy8Q9DqMgVWnAfEUaMIpals7kdFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090517;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=fXYuHF54GO6cISxSk1s3M0W8Wrh4o8tRZrm8yIw70gw=;
	b=ZBADe49qgc4JiIKtSUB5JgCwk/GPpAcHdhaL5bZ07PWZU36Y+u0TPgjX/Ys8d+FdKsle
	 1jkAybi7wYI0Wl4pe4iV6WYTDyjjkDu/WuudSkGNbk/4/4+sdljMxQDaijSMeeMlJH4IQ
	 qyC0p5epTwFw2UVOwjczLVLHWsvqJkk/e8BjAcbmyQFEcNxl64Ik9tpBnXislut6poXzj
	 RJgKe4kZdaIkvKWiV6l5pZeNvUFCF3un6+/y6vTh+L8jLZnCgLt6NLJ3s/5A0njZSWZRM
	 3lSke2kJJ5X7XmTwBfUj7DLMDBG1f4JYGGaB5DV9eTdWUsRxss0BAnCcxaalkkqiBfQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090517;
	bh=fXYuHF54GO6cISxSk1s3M0W8Wrh4o8tRZrm8yIw70gw=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=KtZZvVjN+GfVEn+WICVGLpYgW3zlbjbkmIaWDr7IYeCUf4HUNfCKXD1HMeD0AAnBV
	 YI1PTVMEYm+XiY8nNDtbblt+zbEB1YCuq+KsdhaU6gKT8CkNyK2ar85jILfaIwG0yI
	 85cfHUejuSPDv900MScSOj5vzhiWApNOIN1I2LHeA7xo2yAWILXoYvfRiA+U4EUnsb
	 sz88wE/rmM9l9eUA+jlJyzKVEFS7gQ0WuGI0lxxfRSe9aTHEmCkaJLprRA13ghx9qV
	 2P/vbCrs+QLkXGo4a7+ksusuxjP2p53DlEOm/z3lYMRndrtEyeOrkY97roGGNfYgFr
	 EVvqb0milTEbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0DD8260822;
	Tue,  1 Dec 2026 02:01:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C0EF0D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B2C7F4074F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SBbetV2dbDOM for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D72844074C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2b; helo=mail-oa1-x2b.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ZvoT4wUa
Received: from mail-oa1-x2b.google.com (mail-oa1-x2b.google.com
 [IPv6:2001:4860:4864:20::2b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D72844074C
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:52 +0000 (UTC)
Received: by mail-oa1-x2b.google.com with SMTP id
 586e51a60fabf-43bf9548df4so10620085fac.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090512; x=1796695312; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JQb3/jbttta4bgwAK2/JDP/DAthqYthkbEeLkD4c6aw=;
 b=ZvoT4wUaEc4lyqaQyKVAhotC+VKUM0GAgEVV0jtGthxpONM+JIi+8M/fy3lbOBGEcV
 IYynmdChpvZnkh6wkDpigzqEofabseAMcoTLkETcJk3yuvHghZwnYM7P8/is0oce76Lk
 mmzxPv2/SOP3EpJkx1NGmPbmbT5KtlpVyST6YY0MSrC4RnqHbZ6Uu/g30SF/3YnyrI/B
 EipUHUQdnDXuRjNZJcXmwdpPEsAUj9tiGXkPzLDK1JxI+gsDqvfn3mACe5bHdY+S1mWj
 tDEBv1Oq6OMxouAPIVWCCcniWVjLj6KUb65IqNRFacaIasazMqJo0scWVcnzoHIpxIL8
 U2mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090512; x=1796695312;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JQb3/jbttta4bgwAK2/JDP/DAthqYthkbEeLkD4c6aw=;
 b=qZmpZS7t+8089RHhwX7ZIo6DwLpKpK8Sc9z9lzucGRPDgn6AktTFZuPSIc3hjoq+3x
 XVukHkmq5QjPBzWgGfcyf5qTKM3vY80v4l4Lf0esMzkHk1IWeB89mcmAtZ7Lv3Or6HId
 hSmtUF/oE/tFuz2h+q+D1YJIzLdweu5Xb82d+xmdSmN9rp+DXpcr5ZjPWK44Zh2qvuNP
 6+cTmSdiqlz8v95Yn2FmUdM5UeWQC5/6v2QMO+rT4bLKXDCDPyZ1ZkTARxd6QlBQHJkc
 DnBrTqf0y6DKYB9Rmrnq9vz0kIonysXmMmKRLP6ZmxCpzzI3DtKo/XYMO6Wr4Bbn3OtP
 /fiA==
X-Gm-Message-State: APuU4Z+UCYMyTGoO+O70FUULsOmq8IBjd9wmcPiEJ0dD+ND3OuS3f7qQ
 QBn6C3gH5nSbuY2eG5KC3Jd2wu+J/c6UGkUhGc3cTvdADZgnj/jjJoZIzMbyjlUq
X-Gm-Gg: AZFdTZepWPwfLMRqqW4yitsvqE9HStNzydbWymzoX7+LVbjKdj+rWMQf1J6LELa6tDf
 174fe1akyAZgnThApHBoXg3yxMPqOPzvWvXhIMMMMmNgsiQo3zO7tU8EUw3hq/C7trgh0x9bGS9
 Ne7SgPkzDuB7OAt4qq/aTAiF439HvWa2tp61IQU/lPWGDcpw3f+79qIxkAwBsxw40+YNn1Oj0+y
 ld7IiPydyU0wirSpLMXmo3aiIm5T1PR0lsHcAJVo0N1MYmK2sIglWmXRRgeCsnOi3JyxBWuJU1S
 knY/wIBND3Up/eQNHybvMV+aN410RrqohZw6hXI0IREQnaV8jy8MhDBV3LYrGMEShH2BVWMFmaS
 nh7ir8vvLeZdfrmy6WpcvxCnaBGpeF5f4brSBOWGI1F+rNN01H0PRhjavSfyBpJRkgwY+qEWZ9G
 76wTYQuounr5Dmqfwz/S06E/FHlWHPltz+xTsnh9qmJyVu/Z7zvExW9qyshlcMOJkrDRGypWy3Q
 k5s0hRU8BTIzNQtYAqCw2R/5u0D9X3Qeu8SaM0fOvpCndnlihUPoXC1ieqq62Ke7VC2/yhmWdY1
 Mhix1+jjWNUbbhqQRFVqvER9eOMIyhwk8eupn7c4KuEWVCflWlPKkWahzkCMrba3YuiDMInP2Au
 mMnNmYOqYUm2lNc0/y0V+9FOPbi23T4r8oxShbOsDh3IodXmFmdKfUrrO0cAB7ga+7ciQRw3Dek
 Hnzio0zbyoVjKUFrT4tYMsaUpmYBWlL9hUVmB79MAf1RnyupmPFiG9+x1qYqKpobVfBJIXVEyar
 hcn
X-Received: by 2002:a05:687c:4191:10b0:4bd:8a9d:603e with SMTP id
 586e51a60fabf-4bd8a9d6b60mr22190043fac.56.1796090511452; 
 Mon, 30 Nov 2026 18:01:51 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:46 -0700
Message-ID: <20261201020116.1873731-21-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-gunicorn: bump to version 27.0.1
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
 Lionel Flandrin <lionel@svkt.org>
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
 package/python-gunicorn/python-gunicorn.hash | 4 ++--
 package/python-gunicorn/python-gunicorn.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-gunicorn/python-gunicorn.hash b/package/python-gunicorn/python-gunicorn.hash
index 7e78324243..da268922eb 100644
--- a/package/python-gunicorn/python-gunicorn.hash
+++ b/package/python-gunicorn/python-gunicorn.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/gunicorn/json
-md5  c7a1a922dbf9bf8bc4fe6df851cb8272  gunicorn-26.2.0.tar.gz
-sha256  62b864895d9ebff0b2f9867ba04fe811c93121596540830c9c916d0769668447  gunicorn-26.2.0.tar.gz
+md5  7a819085721a3ba35782ed004082fb3d  gunicorn-27.0.1.tar.gz
+sha256  b1514965361c8b7e8107a80aa2a92636878df1ccfac6dd204a676426e04d9e3e  gunicorn-27.0.1.tar.gz
 # Locally computed sha256 checksums
 sha256  1457e30a8f71334f34f241b9f267e7f5556544937bc2c1751bc58b52250c0543  LICENSE
diff --git a/package/python-gunicorn/python-gunicorn.mk b/package/python-gunicorn/python-gunicorn.mk
index 909806c087..2df7447514 100644
--- a/package/python-gunicorn/python-gunicorn.mk
+++ b/package/python-gunicorn/python-gunicorn.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_GUNICORN_VERSION = 26.2.0
+PYTHON_GUNICORN_VERSION = 27.0.1
 PYTHON_GUNICORN_SOURCE = gunicorn-$(PYTHON_GUNICORN_VERSION).tar.gz
-PYTHON_GUNICORN_SITE = https://files.pythonhosted.org/packages/d9/8a/e4ef6ee11701b6cd64702848415ffb69eeff85cb388a3c6c7fe86f22f3f8
+PYTHON_GUNICORN_SITE = https://files.pythonhosted.org/packages/0e/fc/7fd4bbebc1d17394a5c98f0ef565da3341dbb664748d1bebedefead356ee
 PYTHON_GUNICORN_SETUP_TYPE = setuptools
 PYTHON_GUNICORN_LICENSE = MIT
 PYTHON_GUNICORN_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
