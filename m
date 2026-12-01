Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDB8606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZZkF0Oxh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QwQOit9T
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A94E260DA4;
	Tue,  1 Dec 2026 02:02:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NfEgn6ppA9jN; Tue,  1 Dec 2026 02:02:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B9C2E60D9B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090549;
	b=h4TP8FYLiSrMjhKw6UHuEfdt/X/idr68Kye1tRn7WorIET+7+10H2/OPmgxFFQ7Ti1Tu
	 CDWKTfEi9mIpQqqRrkZwEopW3TlMJEK3HMv3Y0K33AD+tr/tqeM+14FbtBJ/q5aPvfhN0
	 8cjtunX5AShzM6SLkV+yIzmEFZalbzcXx5C/6sy74QYtyO7vuTHu07qUulvyta6TychUq
	 ri8+1dlMZDH03zXoRQAAmQ+rANnH48G1rY5ygl9QaSaNArzuO9l7P6BRxlkC5YukUwk5U
	 i3r/KJA3oM2d7XLVHHe3pTgmBJ3oBkN5bd5wv4FEl0/jWUrHWBoeh27vlxFGDbSnGHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090549;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=DcdOayi3S6zMtOoPcf2lByDkiQZpPLyNyvVbEXDbhds=;
	b=rjwm6NKew3VZgYMowJHsiqAm8qSW/lQ4Al3zgCJvHXWwo0H01Zv3gZV/grRytHE8tP24
	 7zeZ7Qm7pwNRIrmvUunW2bMrJ67OEeXrL0V/Dh8oBkpSo8KH+jH5XfqorkESkQdHI4MXU
	 kl7PhMWkB/uBM0qYfwOvN2pj0EJBK8DRqrscWVu+NvmdcARW0nMvamcZEUWxCp+nLXOsb
	 lsELp74AAsysgJPmJTgQOhd6a7yik2Snp+djeGl8hhv4hEk7cuYVZcTVUyiygH61NcjeV
	 oHtd+S565pNHUaAki/5y+QkZp9C+xpXPyRNacaIWAcemi/fUhQpB9AqUgokvAiUZX/Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QwQOit9T;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090549;
	bh=DcdOayi3S6zMtOoPcf2lByDkiQZpPLyNyvVbEXDbhds=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=ZZkF0OxhF6gaiUhnSTAYWOrCf7OxfHVyH2GDBzka671w0KTHxV+OiDCGbOUHBvWiQ
	 4Ce3vVeF0a0kUA7upkDxli8K/fC2uBeOdkMIOJlNUq3peDef89Q2+ZCOJul/oX9XNK
	 6ZaKPj4/x8kN7p40F6UxDch/Zr47VcrdGLvp0bM1CcR3jnVkSbp/2Sd7x9w+mCpEFn
	 tNMvwMMhR2oQxV7qaiGAPFE0+Vxd0l36+fcHJ7RObHgKCNcWHozE3HaKCWWFLwU7U5
	 PTm9LBzBGH3U6oiVkctMyPkgBaRhP3ueMAqe+TGMKLAxHcaxzmQAttHuL8ye4cQHgl
	 EXPS1gK01Fzdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B9C2E60D9B;
	Tue,  1 Dec 2026 02:02:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BE679285B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AA65F60D8A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r3MfoGloUY4t for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 78DF960858
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c30; helo=mail-oo1-xc30.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=QwQOit9T
Received: from mail-oo1-xc30.google.com (mail-oo1-xc30.google.com
 [IPv6:2607:f8b0:4864:20::c30])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 78DF960858
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:21 +0000 (UTC)
Received: by mail-oo1-xc30.google.com with SMTP id
 006d021491bc7-71b30ed75a1so6350116eaf.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090541; x=1796695341; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=o15Zjqm3t53jxgOFYkt0aqw1baPzjP5BcvqMZsLu1vk=;
 b=QwQOit9TCQ/ApsHdlHLFY5sQkstrcKSNyUqanaJwFtSjCCuikDWqFJVIW/+s8cvn44
 ZvSRNBi8QdDhvG2U/0vHXvfq+Ij6cA116Ppx658Xc3+SMT8mpcWlQPEzq9yLj9m3JO4D
 B5P2+euc5TDH3ZDjt7uJH+Qw7n+Z8nki+3MeIsR9zCU0qk9yLkaTDkUHDs/oth0P6l7t
 72gQxwHwrAlqyPe2t88wrc1W8rJfTFG+H6LjZCfY1JW7jVGYYgqWSww+gdjyD8P5jzbw
 LELRcnBozVv32Yc7JyHA8rGaVrvZAXG/cuEIDsDdCKvKLKdbq+hxAYS+fel+JFqbEnXn
 QYwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090541; x=1796695341;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o15Zjqm3t53jxgOFYkt0aqw1baPzjP5BcvqMZsLu1vk=;
 b=e1cKzTcZJva3GKeus4hCic1hxOF+X7M4aaBKLjP9fXmW4Acn98tOMjFKjcX8J6Cjf8
 Ny1OfkPEe6xODjwNOcNRJ+nGGIPDPnKXNSdCLOvB9SfoIOy/hR9SgXfGpRLMnhIhfMSN
 Ql80VNb3Su4rAj9xDCmiRc3LjyIvcKAQAkStMQsLruZz0NdJByXfBigRgPxODr4jaGVV
 N+vt7qpk+0aXLdyoP2cYxPi7OCnjddooZqB8cDwmsZ1sDWu4ghOmKmDOdAmIQOXrXAP+
 huuaFqU1welKpMdtrNxxtkwRSZXkCytsMcKI3LNk1WTYGkMVlssxnKE07h6LpekCk++F
 2S1Q==
X-Gm-Message-State: APuU4Z8sUlSp310wbzk+zwtdRyqmjkvdwLxUmZqdo2DgoeupM77RovmI
 616IISgjy84/0MGsxx84xrJUQsXLFWJR0KSGgY2syAjYqqt0sj1MmXif9+yGgA/gTDs=
X-Gm-Gg: AZFdTZcy007wQUDWSaUAaaklTmpgbK8ZFNhXBx1V2hvGuXPH8SrXPXIHF2FBEnPvCie
 1YCouqJjZiv+m9BvNU2AdPyS8Qv0s6aHCMjKypB/mw7Op7/XiaDpx7KpN9EGY5NuTjeErMKdXbS
 YoNfi6qYrkPAXKC2yKwemg0ZKunUQGUtCAeZEMrel1G6lh45cjDCXWE4p2MPjAH6ghQrmE7Qo5V
 t/wBFEFhKuQBTKnG6aVZ/iPWlWCJtENcCg9qu/f6+0qX9r9OvpqjmDS3B7ixvRzoRJEoXZ3cyl5
 4oyumIQhcs6bxeLteKgA2J9RZL1Pb080ESxZDhNEKJ6rleE2AGS7I3SjNPVZQ4TqjGwmqvlKxig
 mNL2X8MvrHG4wu1ZlTqbFJMWG1DVMfP02+8ttTXYbOaZGhqlY7WamopdfnJs0uy9ZCw0dYgJnYo
 s5tQjU1Vs85AhH2Vfc69uNRU+3GbNBT7xabKJ0rvU+DEmqfXe3IJ7UU/qKehwronWkPoUGeMi7a
 enYl6MfPiUfNQbhoIGBRXaVz6x0I6Fabp6xspR00ob0jFnk926DvEpnTKrt49hWFwOPPSa8BGo8
 euLIevf2+GCMVjy6JXGdQGU5gmPi3v2W17opXGDjhu9J5w/Odqc9cHzS2t2gSC2O1OB472AwZvI
 veGPKtL2lYz/HCHIbYmDqs/bWermg35+FmGjguy0iMf+L/NQV9lIHf/2XKaxm3if4muDyoakQmG
 x+C9NRoezEPT8psBo1WwtJQmWtSUbMxq9lMn6O5pPCmOa3rAtH6K/jkK3SdabgXlhAC35dJ22CF
 fS1
X-Received: by 2002:a05:6820:3406:20b0:6cd:3ffc:ad01 with SMTP id
 006d021491bc7-71b3958acafmr21346700eaf.81.1796090540811; 
 Mon, 30 Nov 2026 18:02:20 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:04 -0700
Message-ID: <20261201020116.1873731-39-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-pysnmp: bump to version 7.1.34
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
 package/python-pysnmp/python-pysnmp.hash | 4 ++--
 package/python-pysnmp/python-pysnmp.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-pysnmp/python-pysnmp.hash b/package/python-pysnmp/python-pysnmp.hash
index 2e215c7f99..d9adf57b37 100644
--- a/package/python-pysnmp/python-pysnmp.hash
+++ b/package/python-pysnmp/python-pysnmp.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/pysnmp/json
-md5  ba51c0ef0a1a1df294554a56a4d5b599  pysnmp-7.1.31.tar.gz
-sha256  97ae3e8dbf05937fa7fc69b85c03c0b2cc020a15d16b66e54d5743d895109597  pysnmp-7.1.31.tar.gz
+md5  d655bd4fbb19c466cd0cf59fc5bc57ef  pysnmp-7.1.34.tar.gz
+sha256  611396f52c4f38aa13597da57195078a6a09dfd1d86ca776d1fa0ef65c1475a5  pysnmp-7.1.34.tar.gz
 # Locally computed sha256 checksums
 sha256  aadf5d3f4d90a949f05e2c185b783b877efbf625874992c361f70a536bed83ee  LICENSE.rst
diff --git a/package/python-pysnmp/python-pysnmp.mk b/package/python-pysnmp/python-pysnmp.mk
index 1b31966a62..8b7f347c79 100644
--- a/package/python-pysnmp/python-pysnmp.mk
+++ b/package/python-pysnmp/python-pysnmp.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_PYSNMP_VERSION = 7.1.31
+PYTHON_PYSNMP_VERSION = 7.1.34
 PYTHON_PYSNMP_SOURCE = pysnmp-$(PYTHON_PYSNMP_VERSION).tar.gz
-PYTHON_PYSNMP_SITE = https://files.pythonhosted.org/packages/8c/da/1fc15bc8255dbe8cb3effe46896e92a52db76c1ef53ab37c4e8ae9f09320
+PYTHON_PYSNMP_SITE = https://files.pythonhosted.org/packages/42/03/d9ae0f66fb66080557cd3e49319000c09740c4933bc793f70eed93b4d082
 PYTHON_PYSNMP_SETUP_TYPE = flit
 PYTHON_PYSNMP_LICENSE = BSD-2-Clause
 PYTHON_PYSNMP_LICENSE_FILES = LICENSE.rst
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
