Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28358606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 09:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QTdU5fBZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E4D848083A;
	Wed, 30 Dec 2026 09:23:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K8zCa3cO_qIo; Wed, 30 Dec 2026 09:23:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 180A78083D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798622580;
	b=azb6GHsM9EZxnvEvRD28efUjZyXgjqr7Sw/cOpF33Olz0AUAo2BDzjA8XrcB57pMJUkO
	 nD6G3Xh7UqYwxvJaFs138oHVZF1tLjOeRHfle/jZMluzTdb89FwtU1CImRaXY0zjqZZpy
	 zdKQpBdG3ko4faXLzZyWuP8mB3w/KWe8G6iVcjwaLk0YO+vcZv8Ed5fSbqlNt/eqGh55m
	 zNYfx9GWFbk+4jiqmM9xfo6egNCNTDGQHyUClMgistBdSAjOs3bS/INn6khlpydOPtBP6
	 qrs+LPc4n6Aj1bGol2LlVV2jEWGPEH99gg9qd+u5kEr++3Sa0RZYOCYDCc310AIm3pQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798622580;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=DiB7SbMRbgAvHoaVEroqBjo7T4vB/b8jFtFpVJZXE+Y=;
	b=SixgmN5cANYkxlSE0Gpt+7kqafWvxiFhPjcTLjtBZKaOuyADNfv+rZPEROUGPsa2a1N4
	 gHLYU0EhE+utFqcxrjNI8rP8NPGRyxSBX18Np3/xUl8ORXEn8FPmm1lWUuVftBzNg2lPv
	 x5UTwhJqELZrdRdGut7SP7fhLLw68V2+ltha6Dm8kNyBCTF4Umswm8XybAmjtbVPtMD9L
	 MW1rfACSXSPDB62f5mdzITxs6t46IqOjvrohV/akpEJ6C4OZ5gw/IM+SGl83Xm3I+yrEV
	 YsMLQZHbcfV3gbSMHpC8ZmMIucij2Uh1by5dKIQFDgrB95ETZvgqM7oEpx+sVwRokNg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798622580;
	bh=DiB7SbMRbgAvHoaVEroqBjo7T4vB/b8jFtFpVJZXE+Y=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=QTdU5fBZ6Gu+ZoiD+VJjIoQchXrLCfq6uiy/hqoQuK3R8lnZDRtUGqyzDFPxVHLBK
	 DKh4zBNUouG/FLAeVwEInUEn0acLITTvwbE+FuR89qoJd7TJxYE7h+Xy5zGW6JywHp
	 kPSvtmOcpU7+UxXk8qjjZtHSOIu2PENUm7PSW8o3Nm19xYEzPDFk1vgkCQmNAswU4J
	 CdyFtFA/rg5Ar3pG2VsDSs1xb/m61UTZycbq6QL7Kum7ERzZBMgXElYmz9ZDxfFjU2
	 d1Al7vP1Be9bsdvhLEVCtFdsClCK/vwURbbL/xlaUDmwVUWX1btDevzoaqTD37s27t
	 jXHEvbBBqPL7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 180A78083D;
	Wed, 30 Dec 2026 09:23:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A600CD32
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:22:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 970E860687
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:22:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qmFtFGSMfB-D for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 09:22:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 685E760678
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com
 [IPv6:2a00:1450:4864:20::631])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 685E760678
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:22:56 +0000 (UTC)
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c599178442fso1025969066b.2
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 01:22:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798622575; x=1799227375;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kvaorC8MtQkVm0vUYXpXg892/hDQsfut4jxjQwyZHo8=;
 b=H9P9vgSGWTcJAoxc2yQq6AzbwlT11z4B0KkbVXHJ692Ssmh4M9KWrGgNkQCXXiT9Wh
 cXi06BnDMPHHd3FyY6nVYH2OUkm53ODSc52mVUirOg3HLpQvBwJcoWKGSkiAl7slpBCe
 zf6Uh0yUnaXX+ubYRfnwK7c2uLVFYolpAXldAVen/9srLaKWA1+FoFXw80f+3M/82GPx
 qrvrYl9+dXrm2Wb0rTkLPhmh7IU/W73gDwLrZiTwIR6IBKX3Sh7cG3CMtnCnlI7t8+WV
 nE3taCeF/ul8zV1K0CpyLx0CtdZEoJtxT00YkS+kRb+Uy1Ctq2W+py/fHCxzVTu3Cv17
 vdiA==
X-Gm-Message-State: AB4q+uGQdIqAcBKu3T0nEOG8m0vRvS2Ex/lABx/+jeM2tuA8woWkodPn
 kcGMydQT31Z1ctsrHaOL8F6HGUgFQ6L38oFDV/fRE9xLMd+THYUv5JvDkYMsAQ==
X-Gm-Gg: AZFdTZcrr863rC3hgZIS4KHqCu+A9nafGyPfHyhHUY2Wd03Z2+0pFZzCynN2UGNUeSE
 /ZgGDcZWbBdC3yzyPYtLQyVITS1yaql4O/bxpyNsDjvOw5+NKwuqX38Tra0sBx0G+6piSjRhRSI
 uewBes+OMuMBk3eZzYPnUlW/4kAqXJLQix+AqzEiKB7lGVGP1mfqbx6R+5dHrohKamqfWad9ioW
 LcA+OKZsAKkGLBlZ90TAmxzOtovJ+zTEOSiPO6LsMEEEcj91ahwUN/63psyciESf14Un0SPkxYU
 9PLVLxbUEquJrVvXARQSzaTBTjQweLJ5FFjEhLO4zSInMKfB9UpAFHTZtMuBtnKLzJa8bCtyz9X
 zV5YIwsU9fTDiF0y1iVXb/wynK//6JNph6/qP/ZszQad8YZOgmSRaDRtn3xvoSQxE7xjY5O7DdB
 CBWVW9dUJYMFULdUivFnlJDcEA847XX3SmTBwgHC2uvu8qxa6Hphijyv9fOAdw62xtOn9ZPHQz0
 x6IYkttkaaQpaRIzK79AQEH6uetx9eHfbGfroIrTjljCrVlnC9Cu20s41xME+1d3cBtr3q6i6cM
 4nt3IkHQU9kwhYqgimqG1kJet9e0RmQaxVvLTgbj/bHqaAqxKQeMx0oeobW+dVoGszseenHjWZ/
 /1/vS+KavXypd2Bg0+qdQ/D8UAzK8iw==
X-Received: by 2002:a17:907:94d1:b0:c59:8903:41e6 with SMTP id
 a640c23a62f3a-c59ea949ec3mr1471575066b.41.1798622574720; 
 Wed, 30 Dec 2026 01:22:54 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a440385sm969205466b.11.2026.12.30.01.22.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 01:22:54 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 10:22:52 +0100
Message-Id: <20261230092253.2340277-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] package/python-pyroute2: security bump to
 version 0.9.8
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/svinota/pyroute2/blob/0.9.8/CHANGELOG.rst

Fixes a remote code execution in the plan9 server:
https://github.com/svinota/pyroute2/pull/1512

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/python-pyroute2/python-pyroute2.hash | 4 ++--
 package/python-pyroute2/python-pyroute2.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-pyroute2/python-pyroute2.hash b/package/python-pyroute2/python-pyroute2.hash
index 8dc11452da..63464a8828 100644
--- a/package/python-pyroute2/python-pyroute2.hash
+++ b/package/python-pyroute2/python-pyroute2.hash
@@ -1,6 +1,6 @@
 # md5, sha256 from https://pypi.org/pypi/pyroute2/json
-md5  6d2b1eedc7f400d4bb411cce82cc15d0  pyroute2-0.9.7.tar.gz
-sha256  a678b098478c46ec51d6bf9a03c3cd2ac0172dffa590e9e8c1eeab633d0c17c6  pyroute2-0.9.7.tar.gz
+md5  388919fd9de19203b5b750338508714e  pyroute2-0.9.8.tar.gz
+sha256  ceaf4a5920a9fa8052195a714013c5920ba7644c43c99c5be665891837c8ce2c  pyroute2-0.9.8.tar.gz
 # Locally computed sha256 checksums
 sha256  4739b32a2478e9c204bf010bad5d565d188e59ff905e3c8f71fe3398098b7093  LICENSE.Apache-2.0
 sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  LICENSE.GPL-2.0-or-later
diff --git a/package/python-pyroute2/python-pyroute2.mk b/package/python-pyroute2/python-pyroute2.mk
index 6a2748fbd4..4cf7996ab1 100644
--- a/package/python-pyroute2/python-pyroute2.mk
+++ b/package/python-pyroute2/python-pyroute2.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_PYROUTE2_VERSION = 0.9.7
+PYTHON_PYROUTE2_VERSION = 0.9.8
 PYTHON_PYROUTE2_SOURCE = pyroute2-$(PYTHON_PYROUTE2_VERSION).tar.gz
-PYTHON_PYROUTE2_SITE = https://files.pythonhosted.org/packages/1b/2a/d295013eb67b5bb3a0ebff7c6ae3f635a8f55929b3f5367889ddadd7f4dd
+PYTHON_PYROUTE2_SITE = https://files.pythonhosted.org/packages/ea/c4/b0371b2f08a8ce1275e3118486658c6dabd59292ddb5f6a8594ed1e18881
 PYTHON_PYROUTE2_LICENSE = Apache-2.0 or GPL-2.0+
 PYTHON_PYROUTE2_LICENSE_FILES = LICENSE.Apache-2.0 LICENSE.GPL-2.0-or-later README.license.rst
 PYTHON_PYROUTE2_SETUP_TYPE = setuptools
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
