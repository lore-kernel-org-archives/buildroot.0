Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEF7606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mAorS+PO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suBHsq7y
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 86D2E80F72;
	Tue,  1 Dec 2026 02:03:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 10IjIUkV_X63; Tue,  1 Dec 2026 02:03:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9972880FA4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090581;
	b=gIggrXsqe4agi0wCmCUVHVTGziOQpYE6rNWLGrTVf1xsXJ0otuGpdHTeV7yYthEdZotX
	 P+rWSzI95GA9wPJcdxlg9ba9FHMAQFhBzOQcSYe4Gn1G4EW74U9hf06nPQLkqbZYv6ZlM
	 /rsr/HBrQA+ciNr0d9jdzZFTJgB27/3qvOp72UHZ1axqz21j/Ju8VKIvLig4iplL9RUVz
	 hN1yYjVjAd4neF9otnbfz+1i226II3M7yydVD7caytWd6izaD3GPfZuIwIV3iAe5iMp0w
	 QYYjn1ERjbgGZauN8rL5+MUMh1Os6CkkRxwPVhh8NaCIOsF4uTQMEISm6MWij4dkVWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090581;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=/HabFyw/BA0mnmcNFLek5GNkf+r35VVoHV8Tzv0FJNQ=;
	b=qe9Dex4WZBs79M/f0BFcBZGCnxBDoy2mLh6BDyl+iwEIG/nVMfBWnOCoOBwpSj7gHqGy
	 icXh/ZM54RcQsywzgVoR70J+GD0zpBJOrpt0bhwL3Pk24rp1cxUgh1qVvz4drULLfPvjh
	 LYfdJ7PeWzEYiudpeT6uW+qmPayMuebvTg3+1GFSOz+YvPtcsnrLlmaaGnfm5NMP4Dtpo
	 /mo4owyAQwqf4aqN52/fkO9QYzb56kPF220F1asBCszULUDwcf1qyfm1lbpb+b6tP5VR2
	 9+HtC/7mdSiYy9QBdWHJcRjTvxn8bUueeqPOwzJqJzFXWEozWHfx9vzhYj/eialRx8w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090581;
	bh=/HabFyw/BA0mnmcNFLek5GNkf+r35VVoHV8Tzv0FJNQ=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=mAorS+PONfszohFg77uNvSKOd/aRAPw3gKzjQaMR77ObPRjZhJMpU3cpPHD10P2zu
	 12fht970GCz7EHQ/oWeei+Gm3hx2I8d1oI1q56hcgF60hDai7ZNnRbFD6oP4ro21kI
	 DDYiwPL5syzugizzBZ9yZFeN3vEb1EXcVEOuojOI15uAZPD3zffT8xcEBbzrINz93s
	 MaVKPTT+zxz6ncKCO1L17CWpNSOf7aetr5ZqZwjEoTCR7KNp7cbBeZaIFDrRBpnuSg
	 zjv8EcYtrHWmlN2MSv6/fxJkqTsdsw9HTYiYSTixHbb0MJT96gXbPcmc9Cq5+7F+qP
	 Ul37ZF3PKVraQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9972880FA4;
	Tue,  1 Dec 2026 02:03:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 676C8D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4DBD940079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DVXgLrztus8T for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5D55F40024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::331; helo=mail-ot1-x331.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=suBHsq7y
Received: from mail-ot1-x331.google.com (mail-ot1-x331.google.com
 [IPv6:2607:f8b0:4864:20::331])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5D55F40024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:52 +0000 (UTC)
Received: by mail-ot1-x331.google.com with SMTP id
 46e09a7af769-862df509ccbso5645554a34.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090571; x=1796695371; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jfirI6/KAOQwTq7fdyuCud6zFP8InKf/j40BBwGhmo4=;
 b=suBHsq7y9AgrHQ4BolRwYCbsJj/Bmwj4EULM5OulY8b7i6kIixrP+3SEPHufFC183D
 ZOpyg4H/xszTP3Q1/8Cpa+pqXaN7AGXKOwb5Zlb47583Fgm9eqAto0lI5IN24/ZCNxiA
 LjklmenhgKbZtTAHUDNhUTbNJMH646cshS8qVCZPmHPeio9eX9O3HchrGZS9qmXpvi4P
 OcCGkpMbap63+pIQAlMpna6/caX7nf+68yTTGmdVQJjmyRorxBdCUvMFIOK5vd/urYXD
 8/PGroc5D4kWgFCNLg+JKozZC3vmfVoIi8AlWFnw6Qt9ATMgnyDKupVGqhivWT9fa7m3
 5ODA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090571; x=1796695371;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jfirI6/KAOQwTq7fdyuCud6zFP8InKf/j40BBwGhmo4=;
 b=PEBTkncYvKERrP+Ha1+fcTtj20jlKUPe7ffi+rh8+vo1sOrN0Cl+tydd5eNw7CYDxF
 0vgjvnb1gq0wQhF6DCOK4IUidt4ZZQBu9pb3gcIMrL8qWoynkaXSFhzHbrNn4QI6/2ql
 I+sEAcJ15RyjT8FqJP5q6SrRDTGZgF6FoJOAQ7EwBnLH6O+7CEjY+ppq2VwQ+LAuT46w
 Z2MGhv1QCM0fGlHM/6VZbC7TuO/XTvolynwHkCo/O936gxnc+7wM+Gwds9i002GJUR66
 +TZ3zuF186Mt0HRAPxJgsBZnZcGbxDiMqB+uww5H9BWs3BfkuRO5sHb9aQjh0/twSRkK
 NKFw==
X-Gm-Message-State: APuU4Z8LmXFr6XTeYjr0iiJHNAqq7mfR0xp4hJTaPG+Jwws3dg/wBKZ1
 80h57RnwArpfMSGp3YM7VTcrBDk+T9ox/BM9lpOVzpizWLNpzsYB7DLL/FBwFDIrhlM=
X-Gm-Gg: AZFdTZdkkcEZmGp4m6WESXUHSxS49TJD01MBMCJ/stxODAQL6PJx/QUsyACrBbql1+C
 +o8GWKtwQ0pbHRquzaQpDtFYYfRCrjDucb90gItHCnlfKJ0q6SGpLN9xHsX24Z4nee34qpiV3Jl
 7AoctaQmMAhF/wkX5GxEupzPbQJ8vCevXaADu6f/Z8Ft+LnuBLHAXcZaUdRS0sL4w3RFpjxhXcc
 NDTz6WhwFmRIEWP8KSj5FGsrOIDwlVim/MJFBO8apnPxPDrwH0jVk4+ixtsHONYIm+t588xexWF
 BAH9ZCYCzXi1WTKlysdAYqbvuizNokMA+sSIVDREA8ZjrfXPVIJ5FvT09mu2spFMeJ8pOGtM2Km
 FbTmlLczPweuRyqkvPNzt04uzkVWrOnLSmBPsyEVVEPvsi+GiV+zYoF80lyn4i+054FNImh6EUB
 sQqwu9Tx9uXS6D2Zy5o1MiyvasobcBxgfLw1CHSA9Fsr7alLhuZNtTxArzAlWbhvSW8Af/qzZD2
 y1fwcKBDQ2TYlW0I1n5fZKIRmL6HrttWoBGxmOZFKaiEQvwGrMc8ocD/zbKrWNIlJ4A+DpWwUIU
 H1h76WUs6w3m6YmqFtDBxqkI3ipmY+Uu8dtARazFhutd3qgEOLHwpikXxpWrkteYPGPe0OE7OZa
 ySLOpu6XLDt0E2o0vzV2A5BhTgsIHY9huNm/ssEl5anVdk3Oqa7cP+nfO+/8qcCb8eyxdM12UN2
 WGsnuRHwDmZLyQzf3xYYA8GqPZt2RuCBtpBYy9SWDvX1yNC0vSem3UjVWv2t/Wmpi6A9NGC3OYJ
 q2D
X-Received: by 2002:a05:6820:c304:b0:71b:51b:368 with SMTP id
 006d021491bc7-71b39495921mr25122095eaf.31.1796090570979; 
 Mon, 30 Nov 2026 18:02:50 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:22 -0700
Message-ID: <20261201020116.1873731-57-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-zc-lockfile: bump to version 4.1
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
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-zc-lockfile/python-zc-lockfile.hash | 4 ++--
 package/python-zc-lockfile/python-zc-lockfile.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-zc-lockfile/python-zc-lockfile.hash b/package/python-zc-lockfile/python-zc-lockfile.hash
index 4a7433cc62..dbb7a41e02 100644
--- a/package/python-zc-lockfile/python-zc-lockfile.hash
+++ b/package/python-zc-lockfile/python-zc-lockfile.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/zc.lockfile/json
-md5  fb4e4d2cc652aac97805e516ea287bf5  zc_lockfile-4.0.tar.gz
-sha256  d3ab0f53974296a806db3219b9191ba0e6d5cbbd1daa2e0d17208cb9b29d2102  zc_lockfile-4.0.tar.gz
+md5  86e63cc351f60e0d1b14cf2e226950dc  zc_lockfile-4.1.tar.gz
+sha256  498f37d33a36d1b1534ea31a0fbe3b5d371c862baeb8805f467a6d39948011ef  zc_lockfile-4.1.tar.gz
 # Locally computed sha256 checksums
 sha256  3e671db11df687516cc1db5b3d65e4aa383eaca3c20cea3faf53a0f7335d0a3c  LICENSE.txt
diff --git a/package/python-zc-lockfile/python-zc-lockfile.mk b/package/python-zc-lockfile/python-zc-lockfile.mk
index b060e537f4..d70a165665 100644
--- a/package/python-zc-lockfile/python-zc-lockfile.mk
+++ b/package/python-zc-lockfile/python-zc-lockfile.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_ZC_LOCKFILE_VERSION = 4.0
+PYTHON_ZC_LOCKFILE_VERSION = 4.1
 PYTHON_ZC_LOCKFILE_SOURCE = zc_lockfile-$(PYTHON_ZC_LOCKFILE_VERSION).tar.gz
-PYTHON_ZC_LOCKFILE_SITE = https://files.pythonhosted.org/packages/10/9a/2fef89272d98b799e4daa50201c5582ec76bdd4e92a1a7e3deb74c52b7fa
+PYTHON_ZC_LOCKFILE_SITE = https://files.pythonhosted.org/packages/f8/3f/9def84ea337e9ad911ac7b16c069d755f6b02961a297068c08f05f3c6700
 PYTHON_ZC_LOCKFILE_SETUP_TYPE = setuptools
 PYTHON_ZC_LOCKFILE_LICENSE = ZPL-2.1
 PYTHON_ZC_LOCKFILE_LICENSE_FILES = LICENSE.txt
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
