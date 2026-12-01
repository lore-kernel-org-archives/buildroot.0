Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2C2606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bKOvSM7W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkWrxwfR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C51CC608A1;
	Tue,  1 Dec 2026 02:02:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zVZy3CGYBN_D; Tue,  1 Dec 2026 02:02:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E5AF3608A6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090529;
	b=e565aIlwAvg2sEsIejL9wEQWQqOEhx2+81SZalKj8hxmzvNlhSpoRvMEWT0wQStG2IpG
	 fkNsgTcDOjMznmeC0mDSLKJQG0UqWaQp0uJPwPqtdyUKB0evm4WNI9qEHEqZOLteB4+X/
	 qYRFb+zXrpAD6p8ZjKz2gGrO6Czmn7JUqAmr0PbByPRtoPdvYW0yMVjbWQm49q9RI5wMQ
	 atX+9YGOJgVn58gmYNUfNu5hQO4FBsEy4xNC3LLd1b5q6Pwru6aVwzoYRX7LpegJqo/ym
	 A6fKUXprRzcoXsZupB8RLtlfXp1pIQc+A4W1zwfkkzvE6vJcIFHwthFmpr8g6hJebsQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090529;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=fKnTMjXajw3VWxdi/AaANEQI7MtyD6kiRcV548eHQ1w=;
	b=aVGIQkgCQcsEEocDXiDxCxief3G+EkC+01Iux4wY8DR9VXXvEcPGpqovSaeUVYdGKag0
	 ATWU5wgSRehBzJQa4cq85j5qaEf+rRWI38s6lKmyG6qe2ERuOaS4IYrNU7Xj8gcFdBWiR
	 N1HgTw/2TT5g/FoL3xe+cOk7vVDAnlWKlunTSmnE/CBDBTwDFkrOc22BdZtmLKYswsISZ
	 BQz0p8WUYGyhETL8mHqpEQvGjG8nIvIddND3JivojdzH9O+1D/LKrcY0FFyk3t9aIVBKz
	 v3A9h3yR3OdbHe1I62Mf1+2HWgEnsbyzm7+2jtEfHo27/QqD3MmBDRVKTlHp9C1n0OQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090529;
	bh=fKnTMjXajw3VWxdi/AaANEQI7MtyD6kiRcV548eHQ1w=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=bKOvSM7WfYopZdHkZfl8viZFj+dNrKpbOnZFoVhZnT3tbTb+U2+kgQDoEtel4vx2u
	 xRLdcNrkrOx/vCKqdlTQwaSDPeoo+uHoK/uDvxSsAKHYSs1kdeY6PjB4CSzJ6ZWPky
	 /y9NmIRVdILeppjdZjvxkfIxr5Wre/d/6IajPhGIGhM1oSkdYX2X1z5XP+LRckdk1i
	 0QcQDi5/Lrdf4uoBbAdIcmWf2Uo968GxRgI7Tragf+LuhJCqRlPC8sRjw05LMxHmDm
	 7G8gR6rb2gW30mHJ0dVFWE1ZmSoW/VPiD5v0zb8hIXw3vbCwG3iGp794PjCa0sb0H1
	 brM/6ZqmBKQkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E5AF3608A6;
	Tue,  1 Dec 2026 02:02:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id AC7A6D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9E42F40079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gh853YKpGMIs for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C679040024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::35; helo=mail-oa1-x35.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=LkWrxwfR
Received: from mail-oa1-x35.google.com (mail-oa1-x35.google.com
 [IPv6:2001:4860:4864:20::35])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C679040024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:02 +0000 (UTC)
Received: by mail-oa1-x35.google.com with SMTP id
 586e51a60fabf-483c607ccb4so5684780fac.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090521; x=1796695321; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9aZiqtt02iepNtAlBop8DdXPqhmvv5QbaD6/MNUdyTQ=;
 b=LkWrxwfRGSs3anWqME0JmpI5HEt/L0VBHPXZPnxGuF78jvUV4+13xmrb6uz647C38P
 lJo1sxSYkuFBE1ByPajZtqVD9cahh9l+WvHd3YY0DEmm9Ysm5UJX9ObBsxP1hwG6yCb8
 +gRHyu7byY0y+fWY0iFvxmLtAeokks31qyuAg987qDSeVbw5Lg0/FSkL7KCFXM41t3Tm
 c2FTPmhoyOJQduVFdQzhbFo8QJGtvAMA3huyJIDDEUWd75Bayf2VWgHmiN7yJr4CKZhB
 OA79pvXcYEYmf8pdhKeBJ1jII8adbAaSZ/S3UW4zwNMSf/5xPYS6vGtvmz/vKwiYtGjk
 6yHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090521; x=1796695321;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9aZiqtt02iepNtAlBop8DdXPqhmvv5QbaD6/MNUdyTQ=;
 b=IYGPbF+FbomqaSyse5fAoBCDzpl6f/joqCg4QAsjib9PGHVsKRA1CFBhHZIf59NmWD
 DQsGCDg2PWUqBaOm44sHwMzGf+1VOaPLIbnBk8VLBgW+14f62c42CVgo89K+eWWEWXn8
 6rfDvz5hVFI4WQ1qLRNPQUDa8NANIQqHkyc2NHHYkGPM7xk2PVRSlyUIKCkKw77KGsJk
 n+OxTIL3nsDs77+gLVMAqOVU9Y2VRUPvp1AF+NZOF1EoxhFbA8dZ7+taGFEBxmbL8RwG
 5k55nrqe5+P3BrvTJx2/WpRo8/yrvvVKuYTTAvyUODd6eBoYb5Q0D1A1LN+ffDiWXhpE
 Bfxw==
X-Gm-Message-State: APuU4Z/0H3f6fp1sk6KCiJdzaMi24IIKr7PRQ2W/Zwf3jc3yVvKa6JMI
 DzH4SrDFAask1qhjBftcZGt1JPwaUZotbaZeae+C2ZwvNrdc8Ef7pBm/PqbsDXax
X-Gm-Gg: AZFdTZes6XaDmY2xIIWUO4d3ZYnRkApaNuxi5fXxUfjJSK8QvNxte+daWrmXHDrNLT6
 AHE268DVGZc3pywynYcwj0mhtcpTmKxY0y+/8AgQUvIDCQCoonLac8qjWUX2+SFgwYTOjh+0zwT
 ADzxmbKgLPqbwD+lu+68q6lTQ41lyF0hlddueO2+bZtzUiVChnjYcOhueoIyr+OkD2RfU1zGCZ/
 IEVmWxJu+DW28NDhWPuT9xIyhzEjdt438LBY+wnJvNrnwJ7V/N6MqMoXVS3c+oRBbGgv+2G8Skf
 aeMBpIXo1liSw3Fr/+fcNwztaHfiM296c59Pn4Dhe9tAYY1zly1isI5ayVMLV1tiZAHKVU/Ol0l
 O/+PbptF6Ve29353je7t/AyuQoCjeiNQADeOnqbUGJqur8jcJ74n9rBCcMMTCz2niqwTXXHrY76
 wIZyl6k/t1qJmPud+7jFiEj9+s1klu6e2TBTJ1vlcD3jQwZ3pGaMP70nrOO3hCE7aiCvzOuL/6A
 uUI8f1eed/gsDw0hIv2hlBy7UkKgeqRDZs3ALPEOG/YbFgjat6KOQHPRdJ79RJVDd6MHPJW8TEa
 iTyXsw9mNhKveMuQRT0zxXoqQWmffIkypt/U+kGD3tjwMvV7m95dXaGjdI3lMOZAXBRN0gFUOSz
 De87UgnH9Fj0YzgV7fOmucOmB0a9W/nWULF8KWRySYxdUTDH389FYvKgs4NfJkcGkljHnQCfFbp
 y+yjDD0gCWoqvIkAT9CynE1DbKE09rgg5712q8hH+z2nRj7DwzG47iLNU/T1ESZvVyushJfemzf
 MCA
X-Received: by 2002:a05:6870:d149:b0:494:7af4:9551 with SMTP id
 586e51a60fabf-4bc863f2d71mr31847534fac.47.1796090521463; 
 Mon, 30 Nov 2026 18:02:01 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:52 -0700
Message-ID: <20261201020116.1873731-27-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-librt: bump to version 0.17.0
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

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-librt/python-librt.hash | 4 ++--
 package/python-librt/python-librt.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-librt/python-librt.hash b/package/python-librt/python-librt.hash
index 850d8cc3a5..1e5ee33390 100644
--- a/package/python-librt/python-librt.hash
+++ b/package/python-librt/python-librt.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/librt/json
-md5  d5f38ab06cf4e27cc33a94ba86553d57  librt-0.16.0.tar.gz
-sha256  ac38d6d8d66bf3d744148dbbc0b8e193e195a51e364ed55e224631f5721891fc  librt-0.16.0.tar.gz
+md5  0ac4e5f0bae11f5d67b049f669f53c32  librt-0.17.0.tar.gz
+sha256  fd18d1f708f78577556a7d76505048b9e3ad6ff61b8d9c91616a5a3f1e6c770b  librt-0.17.0.tar.gz
 # Locally computed sha256 checksums
 sha256  88f9e379c684580053c58e75e296ca2eb243b6edcc6e5357f247310e96eeef8a  LICENSE
diff --git a/package/python-librt/python-librt.mk b/package/python-librt/python-librt.mk
index 09b7c32697..4fda687bff 100644
--- a/package/python-librt/python-librt.mk
+++ b/package/python-librt/python-librt.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_LIBRT_VERSION = 0.16.0
+PYTHON_LIBRT_VERSION = 0.17.0
 PYTHON_LIBRT_SOURCE = librt-$(PYTHON_LIBRT_VERSION).tar.gz
-PYTHON_LIBRT_SITE = https://files.pythonhosted.org/packages/04/f5/9dc696772d241814bacac7880bac32f2930b5a6ebc1f85317b83161a011c
+PYTHON_LIBRT_SITE = https://files.pythonhosted.org/packages/ed/82/9b31a8cd0fe33fde43132f43d2dab766976afc0d3d0763ea6082c4385b22
 PYTHON_LIBRT_SETUP_TYPE = setuptools
 PYTHON_LIBRT_LICENSE = MIT
 PYTHON_LIBRT_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
