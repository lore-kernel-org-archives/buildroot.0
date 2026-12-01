Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B2FC606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=G7GMgJhK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAjagjk0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 09B7F80FA1;
	Tue,  1 Dec 2026 02:01:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7NnBxQ1LdG-N; Tue,  1 Dec 2026 02:01:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3755480F81
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090500;
	b=Vc4VdYFTP2GLlb1Xf67SoLkQkgdi3GFRJ2Rd5CngMJi0Za6ikclSOTPlUc2kS7OxJLxR
	 dJ8C8t4TavrDAiNYyPELufWrqtWMgbChkAlH2Ud4prQjFC3WmCM1SUacjVbDDFBYWZWrk
	 QrT09dQYCY4ak3BVADHwagvH8RG8350jDijnET6diDn3e1S7OtknBIggR8BPHY9HXW3VN
	 P34lpNYFvk77+ExrF/jy4lU6bj+5I1ffTEKXOCkLZI0mklYsaDiP7JXfUodfju+eg5oBJ
	 jAR0XeJQzNsZMTz4rOMa51dkdGXzA43tMucSOPtV/kgiP8aH/hcXIS2J9beibhGHM4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090500;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=IC2hSQMFHNprCR7SBrFnpiRqiuAodNFnpbHvtyrXXJA=;
	b=S4GrPsLq0Po+tx65qhQTuZkNVcupHhzl90mXAPRZb9v1YnANUbNdk3L4ZuGmTckx6QWm
	 1nphmyF19S11xAVasVszvFSpj+SD3BtBKA4slBX09dy0Mx8mWAL8LZgZwpd15UZyHijqe
	 ZILrukpIlGWyoP6SqvaXd+hgoxAsuOyVHyb1UchRgWJFIlsu0Nal8SFbbl7hN/HnUDVcZ
	 gzCFH1QwQ2Sv50fUVPqGdxDdKeLQzEPBHvAT38obIqF/ZrK4lYxpFALeZZCVlGchxJ0/P
	 cS84tLusjtAaPF1pRCEHDHdSi8Vq3sXmPlor0GEmaJGVJ9SkKPrAQE8o/gbtA1w47Cg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090500;
	bh=IC2hSQMFHNprCR7SBrFnpiRqiuAodNFnpbHvtyrXXJA=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=G7GMgJhK6ouzA9UFpu74tJTF1dQz4ccDC/IUds5AYqDU1cGNB9tA9n9rYUIdUgJrF
	 ooBow/b0Y4awtZhQiZ3P2WnNsUFSASTdEB1xLA5WItyi8C1KZoU3NbFejHFAuJSXUr
	 gd6JXlDm+9YDXd0FUjgWCuQ0pphyoWXr1cON82to5dy/64iTx+J774uzlya2nmS8cH
	 MPmF5KE+50+4aYUdZHEX3kR2J5CSnJhsCswSkcX4ZMsYzVrheiXImGGk2W6s+WZxib
	 3HLnmXU9u9GBMJEnzGAxx9d0/3o/VC9vTpDFsMG2qGEKuD+qxiznAs6iEKdwqQbt15
	 LL4O4d3mP2MKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3755480F81;
	Tue,  1 Dec 2026 02:01:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0AB7ED1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E317D6080E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8Br-CglXN399 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D0D83607F3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=bAjagjk0
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com
 [IPv6:2607:f8b0:4864:20::c2d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D0D83607F3
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:35 +0000 (UTC)
Received: by mail-oo1-xc2d.google.com with SMTP id
 006d021491bc7-70b875f6f1fso8964914eaf.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090495; x=1796695295; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4434qn5Og//36I5c3/lXF9/2hfk9pWxptg7SFgCyMdE=;
 b=bAjagjk0UF/VRqS1THa7uVaQw6Sb19A8WWS8ttaoUIWCtK7gQ2ScVB0QjhUu0xKRrx
 uiOj6fqlvja2KyrY9yywSGZIv3ycaGf1sGoRn/4E+U0np7NYgcG5yP15V/KIc6jGjf9q
 shYyc/r1INLcixB+hC5v0MbxYWeiEVaRXQhxr4aSqdtnAxw07EFGwpeQY8S2F0aD31OJ
 7jtBEOdjDRt7rc3sGOQs0INvjdXXK1o63WFN9iP5lSxnp69+hBw/dW7h2ux5Z9jR56f4
 cb4y6SCViFXASiqHTcy1v1uk2NCoAkvnBMMHJpWt8+PcAaGL2MK9faJU36nhavT7EKVj
 o+PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090495; x=1796695295;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4434qn5Og//36I5c3/lXF9/2hfk9pWxptg7SFgCyMdE=;
 b=Vpv9aXoSuUKMnQ6XGSCeDVPLQ8ihSDSoGpz9NzMmIl673iC32bkmVbMQIo+2a1FRwI
 /uxWHlqH7OwY7OmbqXu4mNyzol9qFB0FWn3LvPrgU6Vh/yPWXXXvMbonYZlprr2pndyV
 2ZHeNBUGN8MpDOxp+kZCbda4thoQ/wcLXkETcfFepNLE1tpIbRjFepzJAUJdXGQFPQUR
 yNA/aIdcS/7XqHEo9jjTWV0GSAJJ1NshrtzwpCGpAe4FCm/GBPW9tsXxMQ8ni9+HpuPi
 TTxuz7ZkNOlHjrU6du6lAmBCPV55LSHRL3MFX13XOVkPu2PFfhsgPl1x91Dl0CBnFIvr
 Uqug==
X-Gm-Message-State: APuU4Z+MAYhGeIOnPW2X4d4HSaDrUn/HjhThBtX1HOPRsx3eerHaJFmK
 qfc2AhXg2tXHLB3bep/easIzo/YuAHWQulIX0w9V9l4ufXwwXlXOjL+JUOjQD6Md
X-Gm-Gg: AZFdTZeOpFumyOVt/5yPOlJgY3NWxAK75kiCJ++Bl6+ceqChhGO1AgDwd5m7K/J5rTg
 G1XuZ+zZQkQ9xrax64BcFdpDizrcR4r9TgX1eKmYBm3kJf+Dxt2+cRcqI6i77H1LiXPazTcUb2G
 50QMfmm8CqPnOWS49qYGI12mck8Tvb4aHIP39UYWGePE3PqUbUqqZyHYyH3PU54sg7yUX4DQRJ9
 J1s+lqG5QGumxvbpj/1Z3o6+BvUIjl0cXmLu3irAsrsnQNnKdbEgLKZ6GSlvvL85iyHSfucGj+L
 H+MMfGfJHfrVOIobAAYkR3u5ka7AFZaxGWGp4rq5jZvxc3/ZrhDnPF95fRrTznLMK1fypOH7b9E
 uTjtBuz6WWRjCcAr5JjzqiGGolgsduba8HjOeJnhwgO53OJqxvZCoGE7Q6MeAOBOcpVJD30jdRx
 B/AQp8iJSUKIoUsLulNV6mHIggGhv0oyz7iwEPB/vK9P0SuoWgXiPqnzFtgMFnAEu8UPSfQIVfr
 893CqhUSnoB0SHe9pECJ6jLTDGZOMgSyHpcOosVAr5pupyShgUw71WSdO0c8wC3Zbp65jeTBy4s
 pAfPBhIz0mI6FJ1L4rN2vBYc0hLdo5ZKRUqvbA5VVKviTvhbzfaYQgK80iw3e9WY7BnaX9+Za4p
 1UcofVzkpSzBk24TA0W5TWSOn75JJ+b+E1vr685REu139QwkmTAZXnaxEMjHV4RDLHzcObbc98Z
 GJPPuPdd3+KwprPvIHmePQHDWqVVxooGuygzX+LOyKJN/AqI1PhOAUUj+PPBiQiuTN/uIzbMOHF
 u7t
X-Received: by 2002:a05:6809:707:20b0:57e:581f:f2df with SMTP id
 5614622812f47-57e581ff321mr14098379b6e.3.1796090494389; 
 Mon, 30 Nov 2026 18:01:34 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:36 -0700
Message-ID: <20261201020116.1873731-11-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-cchardet: bump to version 2.4.1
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-cchardet/python-cchardet.hash | 4 ++--
 package/python-cchardet/python-cchardet.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-cchardet/python-cchardet.hash b/package/python-cchardet/python-cchardet.hash
index 63ab2a276e..9be8768087 100644
--- a/package/python-cchardet/python-cchardet.hash
+++ b/package/python-cchardet/python-cchardet.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/cchardet/json
-md5  112deebf0ead57d5627038c06b289aee  cchardet-2.4.0.tar.gz
-sha256  7b062e7e92e5ab1a00aaf5c164d5f056daae648ba1f144082baf5b4c229b794e  cchardet-2.4.0.tar.gz
+md5  aa367d1341f2d23eaa90a07dd8c4dac9  cchardet-2.4.1.tar.gz
+sha256  3e3b0b9f11f24b66dc34997035e4d9c570594277e59c878ef004f666b3f45124  cchardet-2.4.1.tar.gz
 # Locally computed sha256 checksums
 sha256  107a29ccdd2d778aa2df5462f85dddfa099059abd22e064e07ec2cc9bafc37cd  COPYING
diff --git a/package/python-cchardet/python-cchardet.mk b/package/python-cchardet/python-cchardet.mk
index e9102af82c..20aa8bb429 100644
--- a/package/python-cchardet/python-cchardet.mk
+++ b/package/python-cchardet/python-cchardet.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_CCHARDET_VERSION = 2.4.0
+PYTHON_CCHARDET_VERSION = 2.4.1
 PYTHON_CCHARDET_SOURCE = cchardet-$(PYTHON_CCHARDET_VERSION).tar.gz
-PYTHON_CCHARDET_SITE = https://files.pythonhosted.org/packages/ae/f2/4db3f22a942ab99fbf4860bfc8594ac753ff0601e84d82b20f670e55280e
+PYTHON_CCHARDET_SITE = https://files.pythonhosted.org/packages/69/af/453e244252f54f0202149aa3835a19358ad38fd42d2b7942939f4d95ac73
 PYTHON_CCHARDET_SETUP_TYPE = setuptools
 PYTHON_CCHARDET_LICENSE = MPL-1.1
 PYTHON_CCHARDET_LICENSE_FILES = COPYING
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
