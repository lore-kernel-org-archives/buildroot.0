Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A48C606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bHPf4OSb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7EmLGs9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2081360B59;
	Thu, 24 Dec 2026 00:02:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A4vRv4VuVWdW; Thu, 24 Dec 2026 00:02:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A3AF160AB0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070549;
	b=lMY0DwM9rFJd9bdC2aNyYYu/iy3RtTXsg3Q9Y8MHBdW01XxveQBAcz0JmQvcRfFlgNga
	 SguWpjekJg+xcq9rgp9k+DzKg1Zl1sS5Ss2aForBYSwbYc7HzWKubMHiV3T737vcoJmzv
	 m6XCsRjo19F4nzIm/iPhnL8SRYvctKAGzaqHmnHExK4xqWEZ+vvVyySWwCBMR2kplKUIo
	 Ze5cpz0qLQuutPpE/fhq8Qvpeuasp4Uj20rcxA4qUYx2LJ3hJ0zQZGC9DOmZjDhUaPmMm
	 vwvh6gjtOWO3W/f+js5U011kznBdZa1FynZ/iJ1KUpT6GaTw5rsxzqmpxFNBx6XLqnQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070549;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Message-ID:MIME-Version:
	 Content-Disposition:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1xZFyxflA+cxICK9Mo7aDtkFujbfHUv1XRb09t2OVHs=;
	b=r92wT2OD39uE8kARww0E5mIy5wqjefs8uHeHEf4vQWW/Ufpp9j8f5+ilh5pyOLkcR1aK
	 LCGhMl8oI05I4Htg2VYivCxFviDLNZgWj/NkFHFR5xo/l0qwfWw0hKPyVjR/ml0QSlT00
	 Z1WRh4grYN5X3OpM0zmlcEp0gRcaVSarYLPAW86EU+vt6HI3h6+yuFdHldaf9k9wjKi6W
	 bSp0OcsDu2bdZ5iA6DQchXZkXV3Q01fmieDzD6Pc4gSOlwxyb+MyYCbFhOKQ8D8WQa4yx
	 fyV+YKpWIn5r9+sf0ByreSMc2L0JvgaMc6A8+BMACn8C6fCSkcYOwbV1yb0jVeVKEUQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070549;
	bh=1xZFyxflA+cxICK9Mo7aDtkFujbfHUv1XRb09t2OVHs=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=bHPf4OSbgM6W2ae/jBpasHqRdoH70Nve9WwAMiLnGcwgU94QNf2DB9++UEtnur4ir
	 TZdnodh2rfNwqrFO36BUWjuxOcy6MQbkTkeb6fzxR2AJJoDx2dDgK2VTbmsCwXd+yJ
	 uzCWVqyRQsI1+sB6aSdA/hNksEjaRxuoBmvG+I3xnuHI1Ir5RkxxDy8UkC4ZzbWUNP
	 qcNJy8J6MpZQhffobP6WK5oH3l/vLlH5yIW3Z0Y3VdJGCk38YwRd7sf/1ffhh2SzaL
	 MRwZjsNKILE9LiVsx+bCOst4wyDghKsSG7WXsp2XuxXZSowrOqVSmNfoXVIz4JN+at
	 2V8WbsyN3QK7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A3AF160AB0;
	Thu, 24 Dec 2026 00:02:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A2F2F2A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:02:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 949C280F36
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:02:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Et6aubO3Xmri for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:02:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org F078080F2F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::534"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::534; helo=mail-pg1-x534.google.com;
 envelope-from=jeffy12354@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=W7EmLGs9
Received: from mail-pg1-x534.google.com (mail-pg1-x534.google.com
 [IPv6:2607:f8b0:4864:20::534])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F078080F2F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:02:27 +0000 (UTC)
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-ce3ef8368d2so1452458a12.0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 16:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798070547; x=1798675347; darn=buildroot.org;
 h=content-disposition:content-type:mime-version:message-id:subject:to
 :from:date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/XpmuoPokiPX0Lt7RaQButq174kftWrk131Vr71uXiw=;
 b=W7EmLGs9uXB4iIDKxww9GnX8cr4H2tsIzM2lrm3RlCm4l/cI3E9h2vIvUUvGSwsjgC
 Sg6W2kZwHL4CVmsYjCvogP9mVq+xJZiQ2ndoI4NzrkCOJ112KHF0Lmzc+t+54jrybZ0q
 Hy4VdxhrxnyTS+vBB/lqDlCGWmle5trl20ruhu3vcMVnvnqYv8mnnMs/ajDQWv0IAJEn
 YIrhrdB2evIoYf7KgxXMvm4BSCkBj0ipRwjZoEYbqKjYlZNNHF4g9IutB5uWUQLyOMBh
 Zp2ijHfnoO4FqTZff7F+lyvTVS3pd/r/9CNmesfepbxGBSnuBCLIngfwiLPKmeMBIHFo
 r6rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798070547; x=1798675347;
 h=content-disposition:content-type:mime-version:message-id:subject:to
 :from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/XpmuoPokiPX0Lt7RaQButq174kftWrk131Vr71uXiw=;
 b=rld9rsQjfHZVvo6mTiB2VydptGqFYxmwNlIbnX1VvOlc0jl2cWCXKMmQ7AkpP9/yrF
 GiDFmRtyoiDFEqOotFKQR5eaII520jh6Et9UwrM9r79uYTRYSQ7rwdMK/osdUfJtdPip
 L7JU0oWpJwAWJax+OompH+jwcjQoK3VuzXKMdQElV4W0sqCld44zZ7m6O2XIZaJhGfh9
 9kxFLTUX84abFbcUfSLRtzXCQf69X4RA2kSNTMROxrxsoo8JNbeGIG88iBO/Q1tI1WHq
 iavOwfekcSvkEImF92YGuk4zeUhGW7h/B3inDhREXOqGF5dFMOpj/diNDiXJ2v7duu7y
 g81A==
X-Gm-Message-State: AB4q+uHX5VzL9j05IKZRihjMOeutXB2fPrHBuNNvQmDg9VBjHD6GT2hE
 UD8c0/xJ0slyvrHmsvSTIl8Tfvotowow+m6NgmcSYQDkoMocN3Ypj/k0SSu7mo7uHPQ=
X-Gm-Gg: AZFdTZd+tu3VwoS4Cckg7giDfPal7BWLITf6Zr6esWh8hZDcNMfjGK3qpEP2xvzfW1V
 xc/+9SRMx7XWnX9e3Mu+SNozeY5zTDn9Ou36vZEDQcPmczBK9Kcv5V5FqTH/+B8vrjJJmW3vXMV
 Padr04dAf4Ee1MK8mnFIXymzsi0ZUCJ8NtObG6laNnggrzo7JgVJOQSAelefNohcLKkkBBGKug4
 M+smp0ZWw2zV3slcVfVrz2jVpzVqvXmlCqhGLnMrUPqKHCNgioF8nip3j6gbSBrhWU1rMwuWKN8
 lsEUhwqC7jYCntL3QeKobKTuRdVhqu8zRyZCGZ63wJjEysI8btX4ZD36Np8sX7Rm5D+44pOECU/
 VyEDg2bBgxP/puyPtlp3zyIp8dCbqYLJlaIUNuYBlekPtM2RAg+toRpkqxTHLklDjZ0ifF1mBQU
 wpWSi4VOX+Y06D+vYVyFJ6iLn6D9xeCylnSU2UdqsyDgoBR4CcKqSPPSQhLOBVLm34iLeQuPlz6
 ZZTjftVqkcILsU7zWalTPogL6EJC15Axa7NJJtG6ANVzIGCHyUuHGHEnYcUgplB2dehTbCS0iVB
 a9tDmSGK4pU3s5I+Z5FU+G0FFUVXyA9zzZ958j3vfLUeYQ637b0=
X-Received: by 2002:a17:90b:3f87:b0:3bb:8751:43db with SMTP id
 98e67ed59e1d1-3bbbaead3bdmr4250877a91.2.1798070546864; 
 Wed, 23 Dec 2026 16:02:26 -0800 (PST)
Received: from example.org ([103.197.30.140]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7c841951sm19251480a91.14.2026.12.23.16.02.24
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 16:02:26 -0800 (PST)
Date: Thu, 24 Dec 2026 08:02:22 +0800
From: Jeffy Chen <jeffy12354@gmail.com>
To: buildroot@buildroot.org
Message-ID: <ayxhDiItPBy79I-S@example.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
Subject: [Buildroot] [PATCH] package/python3: disable host-python3 pyc build
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Target python3 already passes --disable-pyc-build, whereas
host-python3 still runs compileall.py (-o 0 -o 1 -o 2 -j0) during
make install. Pre-compiling all three optimization levels for the
entire host standard library wastes build time, and compileall -j0
spawns ProcessPoolExecutor workers that can deadlock on pipes on
high-core-count hosts (e.g. CPython gh-105829, gh-158570).

Pass --disable-pyc-build for host-python3 as well. Host Python tools
compile imported stdlib modules lazily on demand (matching
host-python-* packages installed via support/scripts/pyinstaller.py),
and target bytecode generation uses support/scripts/pycompile.py.

Signed-off-by: Cody Xie <cody.xie@rock-chips.com>
Signed-off-by: Genkai Zhu <genkai.zhu@rock-chips.com>
Signed-off-by: Jeffy Chen <jeffy.chen@rock-chips.com>
---
 package/python3/python3.mk | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/package/python3/python3.mk b/package/python3/python3.mk
index 350db652..871acac1 100644
--- a/package/python3/python3.mk
+++ b/package/python3/python3.mk
@@ -23,7 +23,8 @@ HOST_PYTHON3_CONF_OPTS += \
 	--disable-tk \
 	--with-expat=system \
 	--disable-test-modules \
-	--disable-idle3
+	--disable-idle3 \
+	--disable-pyc-build
 
 # Make sure that LD_LIBRARY_PATH overrides -rpath.
 # This is needed because libpython may be installed at the same time that
-- 
2.39.5

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
