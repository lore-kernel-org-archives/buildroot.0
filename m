Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AFB606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZE4w8Rpl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNFWU+CY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6FE1E60856;
	Tue,  1 Dec 2026 02:01:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vr-7SIqAAPd7; Tue,  1 Dec 2026 02:01:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 379576084B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090503;
	b=kyz5/c4DDqMiGVACSMRo3ibE/eLMfeTIx6Xr91sBuZf0cOKHP+3K8YVDiqocPTo1/kBR
	 dMxmxPpUEdAhLn0TZqQfenliihMTE84gZLal5KQotn/OBedIl7tOuI+zUkCp7OoVDYNAV
	 sHG3+GxYeTNBkHawVYGF0FI6+OSXEtzmhCRA8RzJ0pCdKcmjTNax0E+bZBFR2lSPlwhGS
	 q0YwwEBTHHanpSGBei038IrIoa2M6Kiep6eCGoetpdjppPAuzU85NGFxyrrbm4DSKrVlM
	 Eqq1JrhFka8uGzrHTYnkmFiupVzNZ3DKY7hp7aOLZbpOzNlIaxLf5kHM7ge2oaHRlIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090503;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=/BfkMme9wSvK8EB9S9k0ceLkFh2jMxtIEs7nLolCXRw=;
	b=Yvi6zmhameS182NSUpaWE558MPt5Az9ijjXN7tgP+O8SUKHrrcrFZ7Bsia0qvpLQDQsJ
	 dobcJd0/JgExTUpqTZdNRWfMnuyZyn8y7FDR/A6MfbMBSEuvlS9VeOwGfsn/0D4B71o4W
	 E3e0L3ZAmEzZlKrjHhV3RldPB65/Y69YxFyvbiROjBvoPqigW2yPNQ0frci9pgOO1SZbr
	 nNjWklgN3URF9NEtS10tVrhYbkVjX2H8YmEXsIRoJ9aypgdtyPaG3fjmJWsFGzsCxCOB8
	 ccKdzY2oBOJW91z47Kqz0glcCsXmMRv1xpyzg6YvkkUdlZVVZpH4cldzU2rkYWw5lpA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090503;
	bh=/BfkMme9wSvK8EB9S9k0ceLkFh2jMxtIEs7nLolCXRw=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=ZE4w8RplLVh5Qz04mjlwxREueIsStgLFGUOXY3dLj4QHn5m/MIjuL9Bn/le3yB4ro
	 9VbRCvlxMw72DmflRzOAoqxNQiFhgFuoG4HPg4+kfwY0GUxMXw4CIsMSbgcjQMmMTE
	 ULNYlMQ6aOG/X4kcqFQEoNi4Td+BvkJWy2trQqWGNVoLNXiHtXGYt4xIZfBU05AkgB
	 1XXf5r2TiRjnMA2y4isGdAt+AT1FVbVXmnZq/ISAh+bJi1/Yn5mk+vCQEv92gmm8s0
	 olnCnIfvjZhEOUaR2r2tJxUpMy79pk+2bV/cutYQ8EXAPRrrnawUQPaGzltExIxyzj
	 b+zIQqM1F5sFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 379576084B;
	Tue,  1 Dec 2026 02:01:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 145F4D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 06AC040122
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hwqU3bMqeqJ3 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2822C40024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2b; helo=mail-oa1-x2b.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=DNFWU+CY
Received: from mail-oa1-x2b.google.com (mail-oa1-x2b.google.com
 [IPv6:2001:4860:4864:20::2b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2822C40024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:38 +0000 (UTC)
Received: by mail-oa1-x2b.google.com with SMTP id
 586e51a60fabf-48e9476e26aso3923173fac.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090498; x=1796695298; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3HBCO1gEG+iMj2tostTuWx9Bmz4xj3PhdQ/DnfddK/A=;
 b=DNFWU+CYXp1HhGtKxOeI5UzUMrnjaTgjHO+m3QKSXSXUHn52vxHSJu1H5TNehD1EM8
 cPlsfpUvwUzYZmvlEipL7B2RVjeQqx6eWaDwdlpGwkN5J6SHPTuDN+Y1bB+20GderD66
 OcMwTiruxKRKg1lsXtgWMKG9y/ibKwDy7zfI3fEMJSi2coxhI6nY6xkylOiHlT0pT7+1
 2iqA6sAAa/IVNNr2ynsvLzuEeAuMADgKDuSFQ9GcVHuK2jns4ftdPB3+B3gGLGYXVCI+
 uMqff7SicYrmUY2KjzSa8YeXt5HYTpWTawtAOe6L0pXDgXHf5p1vrNz//mUnc6e5y/R8
 iVqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090498; x=1796695298;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3HBCO1gEG+iMj2tostTuWx9Bmz4xj3PhdQ/DnfddK/A=;
 b=bB5r5VcOa4Ke6CDztRhYvZfbHKTBENrsS+MoqGqODBjbzu83yxA9ANMLaxhsC64LPf
 iUShLBqyctBwIxec427ceUpZnO+OEFvm9RQNDdfRdVevxq3EMVStlrhFFnzyQIP6eio1
 enAt+wbJrbrfHRoYuegPuWvDX8yCPTmoI85Nf6DlUYPSFUvOoYHmBiyGrkkLVDy53Aog
 TWujFaFsYqSQzumYeiYLy7TjmSYnDFIkMbmvI89+y1Hrz3/eNK4pV7g2nbXqncHHbS3u
 L703qvFFHCdbKWdJJq8fNKADByEHtY/V40pEYuvB6r+toSHgGSyIxm4nWz/B+KNFOSa1
 Rn4Q==
X-Gm-Message-State: APuU4Z9rKt7G5LUXaKCRvFgF/FBN2gSNwD7b9kGFSOmLjLvFk39pTgEt
 e7qiwc/79aXkor8Z0fMHo8rFMDd8kPj1apIIcgfYPsY1Hwz1EVk4eMn4jruHdDrM
X-Gm-Gg: AZFdTZcuBFJMdYdUgvBMF972ZQaGNPrRrCNI+qHgelpSxAdaGAfXz757MW04R4NE4FR
 nkqC55v69/OceH6862sfehVU9SXSu4+at3Q3WrkCOP3d0sP2oiSPCHNHq9ku0TH6VfU0M3kjnH4
 c+xTyyh+0jtm1eufOQ30jdXPhKmnKrpPvOIvihAMXMNz5CdvkuZVQ5qTP53zYIeNMNN6e2SZJ7W
 PPa9vnWoL2ZS7nqItMoRUTRBe4CgSOmj1cBDKswC6wUN+/YnUU1tjvdk+tgPoUGygVWlvFDrNw5
 UVAXguTpT1WOLBzx5b0ktHg9QM6x3f173Fo+2xLTJ8DMx6Fhy9Bhood+qTCTasyn1oQKX1YPo2a
 x1cHdHA9UVPMEXPR5ibIWEQ9tby/JLqFKAz7w5r9CgL5tiPx6Xh0+PgG2Y8FgTcucCpSwvdWBNq
 oMomOevR5aFg3fMVVzrAR2Jm4krXYYBeURIKAStU4/dsk98uMXIf0jXar1+JwHM4euIsP3kByd8
 dljLI2X8lOK9e5B0XVITjeBhbRRA5aq1F4+ySOdlrXC1pSD3yooNMHHRFepr5ZbMe6bbo8be+Sr
 Mkz6gbSe8sqR1DmTUmJ+LxEfpv1UPlW4rlgTvADL3FtFjoAeIL+147ND8K/puMRhBEbd+/bvM3/
 5e8xw21Cc6FsxbwSY8v9BeJTBnMjlYMcIrPMx7kCh77WkCMjKDpY92AtLKioTyMXzCHw/j7l4Yy
 fqM/OOCI6F1aLl54VyJTq5t5xh4Ooh3Xd3ei+8U7NDAkcieZvr5/zpZSl5cmGOgFWEHAogj+6wM
 sa25aOh5qQLXQHJZyWbLPuMOg==
X-Received: by 2002:a05:6870:1f05:b0:494:7af4:954b with SMTP id
 586e51a60fabf-4bc82195120mr34258556fac.19.1796090497915; 
 Mon, 30 Nov 2026 18:01:37 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:38 -0700
Message-ID: <20261201020116.1873731-13-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-cloudpickle: bump to version
 3.1.3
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
 Xukai Wang <kingxukai@zohomail.com>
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
 package/python-cloudpickle/python-cloudpickle.hash | 4 ++--
 package/python-cloudpickle/python-cloudpickle.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-cloudpickle/python-cloudpickle.hash b/package/python-cloudpickle/python-cloudpickle.hash
index 078002eb4a..7b4895019f 100644
--- a/package/python-cloudpickle/python-cloudpickle.hash
+++ b/package/python-cloudpickle/python-cloudpickle.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/cloudpickle/json
-md5  75330dc4ce5fcd4dee785c62c96f9012  cloudpickle-3.1.2.tar.gz
-sha256  7fda9eb655c9c230dab534f1983763de5835249750e85fbcef43aaa30a9a2414  cloudpickle-3.1.2.tar.gz
+md5  4020622300bda6cef651619a011689a7  cloudpickle-3.1.3.tar.gz
+sha256  cbe9fde14429a5db009ea05ce94e5182cf998c97b96918d50c10f73f9c2f4f33  cloudpickle-3.1.3.tar.gz
 # Locally computed sha256 checksums
 sha256  3029ea34173e9fdc233ad315dc6b100bd1ea71f529b1c1af97664a272fdc55f5  LICENSE
diff --git a/package/python-cloudpickle/python-cloudpickle.mk b/package/python-cloudpickle/python-cloudpickle.mk
index 9f74783667..73583d7cd2 100644
--- a/package/python-cloudpickle/python-cloudpickle.mk
+++ b/package/python-cloudpickle/python-cloudpickle.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_CLOUDPICKLE_VERSION = 3.1.2
+PYTHON_CLOUDPICKLE_VERSION = 3.1.3
 PYTHON_CLOUDPICKLE_SOURCE = cloudpickle-$(PYTHON_CLOUDPICKLE_VERSION).tar.gz
-PYTHON_CLOUDPICKLE_SITE = https://files.pythonhosted.org/packages/27/fb/576f067976d320f5f0114a8d9fa1215425441bb35627b1993e5afd8111e5
+PYTHON_CLOUDPICKLE_SITE = https://files.pythonhosted.org/packages/59/df/0bf7ef6c2534c140bb4c3d787e1557542e50a96b393659efaa4f39f9a45a
 PYTHON_CLOUDPICKLE_SETUP_TYPE = flit
 PYTHON_CLOUDPICKLE_LICENSE = BSD-3-Clause
 PYTHON_CLOUDPICKLE_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
