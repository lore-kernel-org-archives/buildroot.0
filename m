Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6DE606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XhOB0Wey;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WP+BfGp+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BE3E7607D4;
	Tue,  1 Dec 2026 00:54:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P_0xSLhSC5zz; Tue,  1 Dec 2026 00:54:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BA92A607E7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796086470;
	b=EA3SIFW+0au2ukrSAQqmpPWVcy75ivJZ0c1HFoF0eJ0HeicMR6z4mHinqXGdTa3oJfzs
	 jLvKX6vr4l7HDncj7QiKkINsUIncr7hPmLF7v6UTAw7KIQBlrJbRP2wezemiaYk58x2Al
	 xxVVFLJr6lTHFQZQX42g4+itew6pRT7KtcfxGO8W/twbo/5PnCha/ZEQ+GjU7T6Wrie2C
	 KLwA/3/mM7otxiltS2vxyk7EPs9QmjMOh/NoM+Zxfd2f3vqxmYJbCNryBCE3+p8v0rvid
	 q4jhQNg4ty/ICn1mUpYiQxoekd6xwU7hZN/xPjDKybaygjg/Q/B+EXHZMjGZGOETtsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796086470;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=h2IPBL9z3hX0aUggaKV3GnsKeY8+ApFRxnKAP1B7lX0=;
	b=gGm4BDMHVXymUqVF0eKTxYItloVISVYLgiInOjS+Cd4SI+yNU/jA/6WO/GrpIUqJ4Ise
	 lK71RaCBMwzgAwGOxPh0UTI0LrwywV4/Mhj4lZnjMzBVnXl9zpOq4Fc3r74xtmwTf5y9i
	 gpfHfId7hwzkPqE8Y+xf2S3CcXZ9esJuQrl7w212UNlA95f1/kTAeR01uQw3S6gm8RQ9K
	 05Y001L26HpCsEU8bSqCRhMdC83JfV3dKzzTeLT8aq1qLe8ybTrXT+BhGscaqvAs2T5rC
	 AcxVN9O6izBiqeyw3zb6TaogS6BKPkfDmcOBz1gsrQQ03T95CSl1Fn5CzInx1ZUK3LA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796086470;
	bh=h2IPBL9z3hX0aUggaKV3GnsKeY8+ApFRxnKAP1B7lX0=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=XhOB0WeyktL7Of9UGSwqGXCc9aO6ztIKaijPFTheHo46fj8dsBH0zwHXZhp7AGfDd
	 4Ai1lvd1KqzH7tDiXJHvTyYZ+dqK9rOLLuGJRxUpeHGaGas1684xm/XfqdU7lVRv98
	 BH9pgUbtnA1dKhwisxY9L3MFzHYkI2HMVO8xgd07a3OFmCOxuDMr29EAiqJ7hY5V8l
	 8rJsz6DA/08WiSAwitHFi6hdryxJiop1d9zafN/kkYiP1lXlqomoaG+GWTsl7kHSfS
	 w19/1jPnZM5nDbQx5EMDqsHPVOjmv7FdflA0BN7paA1W3VbpLU7X/o0w7rwzP6PzIS
	 WLssJUOvAID3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BA92A607E7;
	Tue,  1 Dec 2026 00:54:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3CC7A26D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:54:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2E4FF80EDC
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:54:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vXyxD92h_-fe for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:54:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 10E8F80E4C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32a; helo=mail-ot1-x32a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=WP+BfGp+
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 10E8F80E4C
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:54:27 +0000 (UTC)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-862b9c2e78aso6046947a34.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796086467; x=1796691267; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YQS6qAfiWluT1KGUPA8oErJs0b0v8yKNk8Apm1ZaOhE=;
 b=WP+BfGp+6OaBl/MRLvaB46UM1+PJmsvok0ZeDZXRwseXpDfWfE0SGp5eGSxWOMCRpC
 x/m6bq+tC/UMq4fu+oKtB1/k9bL4FFvI0Fl55Zg9u57rYU3BkCSMa03PTcFlEZ347HxX
 9Smv1iSa14yCF7wjxpc03T+a4djDMRSVkiwNU5GHJ9SqdDi2O0GmQL322RAkYMLPdHhw
 moZiEKJjBya+Z5dL2t8bXiBvPD6igbYgvm+mLLPvU1Y39Mr/4RVvCZ0siYwwJLwlXDGt
 LaWq7wSqPr7dQqRGl3dB/6+r+Ws3cjZ0reAXe3I+0nh48RJLmbnZsAdMLAYBr7R9uds/
 mdyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796086467; x=1796691267;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YQS6qAfiWluT1KGUPA8oErJs0b0v8yKNk8Apm1ZaOhE=;
 b=tfvzsFHu4BBsKCZYiBdPjvEyFOfvU2oVvxb/Sm5ZJrFh02Z9VLEaXvPxqgk06zyETQ
 2ce6pWhKRD7qhNEYuZkoSlehyDprx3Ly7NiEHdnkpqBDazdY0qiqVItgolGk17bpJlHD
 ZxevBT60FYml1mhN94x+m/IXUVM3dgrS4pqn5sT1G9pvWYf17tXiTYRZVE7V4BK+wn/A
 MSDH4JqNsCepb+g8NFot1iGfqlhstEK4sUoqT0UtzqKDnbfCYhr/fX//luc/mW1cpqxC
 1477cf6kzq0bPBTj59wFEleMPxICnCLMCscmXrz3PdlcML0aO3B/quLA4ndGFuL/21OO
 WI5Q==
X-Gm-Message-State: APuU4Z87EtSNeNrxtwKNlzdZy3vTvbGoooGavBcTv7tp6z2Pz/+0IvBN
 HYugtkK88P144ewlIA2ycgHNSHmcZjRLLrYBpJUXnGLZX2Cx4NLKi+T9+qnNPErP
X-Gm-Gg: AZFdTZflVNkW+ETzsuzju40QfluuPVU0VAQ5yIEdm3yNFz2KTOxqLshwGPNTTRhjFT8
 5YeL+DNySeNMX8rt6nacisx+fZoSVxBrgt19eK7bpT0QpjdhEe4GuhXfExV58DBJ4mok/kY9gmd
 04TEgBR4Vj32JWaxPxNeuRtYZaF8xDzSKBPb+toKWhVny9dxPs+OufTgzRYdcqXndwnHg5tvlSQ
 UpnZmEd9CPaRJRpnZasi06Tx/UMCXmyOZzYeo3NCpB+Iqq3AX/1hRSHtbW9jacTebPRrGEteRG7
 EmMfs6TWW9rDPUt2uZDikAycI6aSA/52GOwlhMiBAjpGXcSpr1AoQzF/gGs5Ja7T/amrJ1r2MB2
 YPWw0rqmfcnAF/9EeLW3BFymfP69SrphK/a4e+XvWx/iVFFNegC1jxLExWc0C98fHyJC5c5yJQt
 e1+1zCwqgXy24UN4UQYdVlXHDb7zu8gYTtH6xuHrb6bNoq/Ie1DKLnY75z/4FRwNckikXeS2i5k
 u+3CIi2yDDTk6N+thToVFjAQhQvGDiozEEKQnA/egJ+kDy40oJTLkw18aSCRArTcyD4f/ZBUUhE
 msBS2AkATo7pttT0wQU5oAxtgOsvit0O09DZKPpDTB5WGENu0rF019LtGYRqMK/ke3cEbLLVl0Z
 UGFU8s3Z9A2uIszklD++Ma2BqaNg+XaN9yEZ8qidrsG8ik93fJ6v9fAFUjoZ1ykvgT+hg3VhDjS
 BxQHHnAlrM79MPiZgeJOsXbP+X6BKvfCBp/dtlro0Jl0hp4WjunNJmuDhOY8gxxLePm71tBpDR6
 NMQ
X-Received: by 2002:a05:6830:6814:b0:862:e9e6:6297 with SMTP id
 46e09a7af769-86315985934mr39853669a34.18.1796086466680; 
 Mon, 30 Nov 2026 16:54:26 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863168bdc75sm27044360a34.8.2026.11.30.16.54.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:54:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:54:13 -0700
Message-ID: <20261201005425.1554017-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-charset-normalizer: bump to
 version 3.5.3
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The relaxed setuptools upper bound now includes the version in
Buildroot, so the build dependency check no longer needs to be
disabled.

Select unicodedata, which the detector imports at runtime.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-charset-normalizer/Config.in                 | 1 +
 .../python-charset-normalizer.hash                          | 4 ++--
 .../python-charset-normalizer/python-charset-normalizer.mk  | 6 ++----
 3 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/package/python-charset-normalizer/Config.in b/package/python-charset-normalizer/Config.in
index 3b01357167..52d3897745 100644
--- a/package/python-charset-normalizer/Config.in
+++ b/package/python-charset-normalizer/Config.in
@@ -1,5 +1,6 @@
 config BR2_PACKAGE_PYTHON_CHARSET_NORMALIZER
 	bool "python-charset-normalizer"
+	select BR2_PACKAGE_PYTHON3_UNICODEDATA
 	help
 	  The Real First Universal Charset Detector. Open, modern and
 	  actively maintained alternative to Chardet.
diff --git a/package/python-charset-normalizer/python-charset-normalizer.hash b/package/python-charset-normalizer/python-charset-normalizer.hash
index 1257de8cfb..89c16b906c 100644
--- a/package/python-charset-normalizer/python-charset-normalizer.hash
+++ b/package/python-charset-normalizer/python-charset-normalizer.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/charset-normalizer/json
-md5  0fd59692f546c0f8318af1728a12627f  charset_normalizer-3.5.2.tar.gz
-sha256  39de2a259fc954455c57274dc94c79d5842774e1247a016aff30bc0efed0f4ef  charset_normalizer-3.5.2.tar.gz
+md5  26b8d1659b28517350f0ca692d5e32d2  charset_normalizer-3.5.3.tar.gz
+sha256  a250888753faa289e2997962fbb17c4960cbdb58575533ca6fceee68c224bdff  charset_normalizer-3.5.3.tar.gz
 # Locally computed sha256 checksums
 sha256  6d0d41bfe170ac6c7dc248c9a63e254d0fb45a60d50a8257d0af92c6e249b887  LICENSE
diff --git a/package/python-charset-normalizer/python-charset-normalizer.mk b/package/python-charset-normalizer/python-charset-normalizer.mk
index 630db33043..2b327d5516 100644
--- a/package/python-charset-normalizer/python-charset-normalizer.mk
+++ b/package/python-charset-normalizer/python-charset-normalizer.mk
@@ -4,16 +4,14 @@
 #
 ################################################################################
 
-PYTHON_CHARSET_NORMALIZER_VERSION = 3.5.2
+PYTHON_CHARSET_NORMALIZER_VERSION = 3.5.3
 PYTHON_CHARSET_NORMALIZER_SOURCE = charset_normalizer-$(PYTHON_CHARSET_NORMALIZER_VERSION).tar.gz
-PYTHON_CHARSET_NORMALIZER_SITE = https://files.pythonhosted.org/packages/33/1c/f41d4e74c28ab327ff3acd36053f7ea506c55872d7a90b0fa71aa3ab0c89
+PYTHON_CHARSET_NORMALIZER_SITE = https://files.pythonhosted.org/packages/c2/c3/cae6d3bdefd96a941ffc247c714ac4babc488a69012e11c058f6c17c6c47
 PYTHON_CHARSET_NORMALIZER_SETUP_TYPE = setuptools
 PYTHON_CHARSET_NORMALIZER_LICENSE = MIT
 PYTHON_CHARSET_NORMALIZER_LICENSE_FILES = LICENSE
 PYTHON_CHARSET_NORMALIZER_DEPENDENCIES = host-python-cython
 PYTHON_CHARSET_NORMALIZER_ENV = CHARSET_NORMALIZER_USE_CYTHON=1
-# as of 3.5.2 pyproject.toml bans setuptools >=84.1
-PYTHON_CHARSET_NORMALIZER_BUILD_OPTS = --skip-dependency-check
 
 $(eval $(python-package))
 $(eval $(host-python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
