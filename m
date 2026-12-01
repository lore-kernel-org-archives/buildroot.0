Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EFC606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pt1NBayd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOiAyWk0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C37D280F72;
	Tue,  1 Dec 2026 02:36:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9bU483pUmnKq; Tue,  1 Dec 2026 02:36:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EBA2F80EBE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796092618;
	b=Al+1zsEKLNINTwe/dmrpopXaR6xNfP44/RD1VxeCZXVyNEu7fLDYbxLDfb63KxvgvDMB
	 lviE3DxMKJUioawZreyHyDc7PoMfYuXn+7nSW7HNJjfGomzQDU7ic/4y/6KbEIMQGcloD
	 mXrqt8lPoBQ4A8FZLnZ3qz3kk3S+WC7H5acC07G0L7MgHKPcjBqiCGMnUNy01O5smsN3F
	 L7WXU8aOzJ+hHv42xOhSG2zdj8TIVWeFOHWnqVwNXr4pO/5eRGpHOtGnnjmspMiM57Rnc
	 F7lvw/ssnAfBgvvJKXC17D7G6MKtZ8ck3OkTxd7J4TrUiRBFwdwH5wtWRpLjmLaKs9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796092618;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=oE+OUaJyrSFUC7csrVYmmFHuQQwIBiRPXylBXB2VQCY=;
	b=DHV1zYGcB7wr3wcYxDArZeNO3fldFoy+jfH00IF4QM4m93Qhbg4FovCeHd9dLtJRlTdF
	 fLFf0u8dspauRhMlYHGmW9Mi0ZlbRQCACPaCu1RR0xE96sKkAwJAkqxn6z0rpiNFVpHBO
	 C81UiHd0L1OUu9uQCeGIWZWw7jzYgH2dA9W7HnMegkHHFKu7IJ4e4Ehc/SutU29KI8LKZ
	 0KPMdDRvEaAuxZJ+cTwdbM9TO7JYjL5A2hwZj8Y8y13cAOhiBuQ5udpBs1XNZJvyfVRSC
	 PVzwdadwZTzquNfYXwvIrOyTK+FJK/UV5hPep5/bqJTXIRmog2FD5kFNImmvIY9TvyQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796092618;
	bh=oE+OUaJyrSFUC7csrVYmmFHuQQwIBiRPXylBXB2VQCY=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=pt1NBaydEJw33DO1LqCJtX9h/L56FsuERRsiBWPOz40qsmL70BYLT16LbNRVwws9G
	 kez8PE2KgopD24EZ1csKxks+/QX8VdY6ximrobJ1FIfHcXjMGY4/aBARqj1j4MXXLI
	 IWQaT7uiyiIkR+Yg+QOe9/fB6X6D6V367hfe5lltVT6/5silQddEu8NZSVGGijJQYk
	 VqkVnfp/dpDvitSPd0gxHvFUBhOU6dCDjZilwq3Gg6gfB7GoRKXSTHleOEl591cO4A
	 7Pj55vALWbI5sI7+aTmzHtiWoh9kXSSfKKGahaTPH1E3ALoy4u5WMgCH0Z4UmHRhVW
	 EMY8IIYUMw48g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EBA2F80EBE;
	Tue,  1 Dec 2026 02:36:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 179AB158
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:36:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 08DBF4071D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:36:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v8JD_zIZuO2o for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:36:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 172624070F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2c; helo=mail-oa1-x2c.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=vOiAyWk0
Received: from mail-oa1-x2c.google.com (mail-oa1-x2c.google.com
 [IPv6:2001:4860:4864:20::2c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 172624070F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:36:55 +0000 (UTC)
Received: by mail-oa1-x2c.google.com with SMTP id
 586e51a60fabf-4b563403c7eso2701701fac.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796092614; x=1796697414; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=CHp55sZh7iLCYJBQu5AJsbPWPLqGdDABvXamC1GluZE=;
 b=vOiAyWk0y247+8IgRbyxGbU1rG1jhyedkPxClGWpljFAfyNNaWnPaCFFdDE9cPCIRO
 PuhLWUmb7BaVG8jVGQO4Dc5SlHpnhi0CBNMxHZF8EvMnc8CX9JGdM1wGfw8LEFxZ1aRI
 TctGdJfKYi2tKTe4ugf30aKN3HDTusRs8zLKOiwRckZ77TYUbYQFztgMcHpNRwNZf0pd
 s/GFL8PlqM/yij1grVGmLBkRkAkQ0F4li4HoLRxFFtiro8qY09KfHBlzQTuQcmOhS0qs
 hMUesYCX/t91suBEzCORTr/+g78GIS3RZWjcQDDjIilAz6+UHQ1XhWqWIuYhd1aWz5LI
 VYNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796092614; x=1796697414;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CHp55sZh7iLCYJBQu5AJsbPWPLqGdDABvXamC1GluZE=;
 b=UKzprLjozzECYGVQLOIKGLCA8QS/bRGkWJZvSv5j/MiqFamO790mW4+bFLwAlfSMPJ
 aQNkMntEYLlmE2s5coy4xBRS51NHWtX11sZnxbOavMGVEoUvbvWSqxFnfWB43Ha72upr
 dLDeCl+d1wDj92fnMh2kmG81fVg7FmgTz5L55xW0q2BPAl4Bf3umvehVmgWPsWVr525d
 Kf/TnH86RuSleOoeO6gVcKyyQs09oVHGJDiTY7RhK6HK/2mHeByM3g6KqdfccXSqDCDv
 nBcDU4qh1b8NVr159SgKJbgiQZTvzIBRde5rQr98VW8pDMQzyLeZ2bR5H6rR3wucCVuF
 rsgQ==
X-Gm-Message-State: APuU4Z/YonIBAgJlOQayuSp/W7PaXaS1aUJsxwkceJuMrjuKye0RHTSL
 egeqkCN2DfWlThLzJLrlpMao/bhEwlWZ8SwmgzRV0az5eNH9lflbbXSKuw1idtsGdic=
X-Gm-Gg: AZFdTZeND871KVjCYxTT1pTCjEimw8EoZRMxDCNcV5VNg9P+w2mFfKOER3PNY3Iwvbg
 9yL9VHFtQPTKS2IpccHdkagx4XgyA3tnPASKlxotuakA+UmRFy5eV9zwj+niqcOYpI8tXuIKDou
 Re1dw+0sY9z/KF6N1nRLmZvt7oN1Kj1rpz5QylpEyPzJBKAEkJxMVfQW/sxks6Jl2QTAyIgnow9
 S9YJWx8Hk1Ue5A+6Zdz66FbYo928zz6X1AqTSte/GXBi3gTnXNqJFQ1efY/tqC6pvv42qlKsRXM
 Bk2ZmhOizuW67eIw2yVRbRO/ymFPSns6X06c+wHNUhEN74Zy4/BcL9K0y42f9b8dLZsAf6KTFrw
 mk/GzUrWxX08GXOkPC+Gy/KFevXAYExLy2FvLwW2miiiuYuhJ/ovXCvnLE80+fFPIdodEm+SCj5
 G75DS/ODPfVDW2oQZfNqepIPYlv/Dt6LbDYsnOuRLLnBgpERb53+Sre5326Wj+J5k8u5xTLzFLc
 XLOxouS7+XQF+gORcwcqQmmSgDUc/0KTKRiN+YctWSm52HvnlBIOQtHHKetqKZtx3O6sHIWIZzT
 9jNSfPtZfaftkgR+N8eOnMkT40MX5c/P7Rq4UDiZkJcvB00HTdh/pF/EqYGwsTwY+bvummp200j
 7VvLr09cA/oSkPUA7F42zkmonO+PiNLfwm04jEkcdWNTyW53U5d/pe1XeVK9/yzIvCiTumAvQhB
 DkKAE5IPKEMsaLtItNe1FtOmxhCHen5u6Doo64F1PQZ0ckixGdJrJRaOISII9rz3n8oe1BJJNls
 S5wICX5jmSXtG3cUW+pB7sXbw==
X-Received: by 2002:a05:6870:7098:b0:490:35f6:2b8e with SMTP id
 586e51a60fabf-4bc81ca2563mr33560557fac.13.1796092614634; 
 Mon, 30 Nov 2026 18:36:54 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc6108104esm29983958fac.14.2026.11.30.18.36.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:36:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:36:51 -0700
Message-ID: <20261201023652.1875454-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] package/python-grpcio: bump to version
 1.86.0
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
 package/python-grpcio/python-grpcio.hash | 4 ++--
 package/python-grpcio/python-grpcio.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-grpcio/python-grpcio.hash b/package/python-grpcio/python-grpcio.hash
index dc3c9edf65..ac61491c09 100644
--- a/package/python-grpcio/python-grpcio.hash
+++ b/package/python-grpcio/python-grpcio.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/grpcio/json
-md5  377e93eb40a0f013f7a892f18a319710  grpcio-1.85.1.tar.gz
-sha256  5f530287d5de5f7f66089ead81de44f6787162944dab3922efa65dfdff108a1d  grpcio-1.85.1.tar.gz
+md5  0d29c1db296e98dbde239a26f47958df  grpcio-1.86.0.tar.gz
+sha256  2abff0d9fc4ddf18b9cc5ad9c6464065eadd8166dbf752ca8321f69932173975  grpcio-1.86.0.tar.gz
 # Locally computed sha256 checksums
 sha256  58c86a3f2b5cca0ebdf9ed3e7f4e6dc38e3b38796d8c3dc92064c62a4e39d0dd  LICENSE
diff --git a/package/python-grpcio/python-grpcio.mk b/package/python-grpcio/python-grpcio.mk
index 9a2e1a2103..8a5e9c2230 100644
--- a/package/python-grpcio/python-grpcio.mk
+++ b/package/python-grpcio/python-grpcio.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_GRPCIO_VERSION = 1.85.1
+PYTHON_GRPCIO_VERSION = 1.86.0
 PYTHON_GRPCIO_SOURCE = grpcio-$(PYTHON_GRPCIO_VERSION).tar.gz
-PYTHON_GRPCIO_SITE = https://files.pythonhosted.org/packages/f0/03/f9e805772d4d01da2a1754a5f63c58601eacaf8f1e878729217188de7d16
+PYTHON_GRPCIO_SITE = https://files.pythonhosted.org/packages/77/64/2214f0af4d25a57e73a65cc98d6a0148a784aef0c6697030a7ac9f609ac6
 PYTHON_GRPCIO_SETUP_TYPE = setuptools
 PYTHON_GRPCIO_LICENSE = Apache-2.0
 PYTHON_GRPCIO_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
