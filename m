Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBAB606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 10:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ObbM1QOB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XeEMLVzF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 06C0640A38;
	Wed, 23 Dec 2026 10:19:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hbApkauN94qC; Wed, 23 Dec 2026 10:19:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 13F9040B1E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798021157;
	b=mxrGMHaD8q4no46A42O3nQ9fVlo9Xa3c8Cmhf57D/K7N6dzcYywTZYbyjnVPA5y4UG/W
	 0z68UnRzcGy7kz1a92ywq0u2/lhKoeshgyYK+zoc4rjNAhtVfgi0AaNke5R/dCK3EXvxU
	 5VemJYudMmj5G+tzV6Q+1ohoq8ui2Kbvcv7EQypauyYggGoijVr7TsDQTWuGs0IVtcVjj
	 e8QmqNjJ+s55cChTgqLeuRjqpoLHu4FjIqfEP58PMmxLRQcMCJK+V61kiMeGRj07pPGVF
	 9yT6WpBVIfzkGY5E6cBfPiY6RGUH1u1Nwb6KunDjZ1Fb/VP/zShzdcj/9PGcaGx7gEg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798021157;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=eYJsvQIVR+DUjjrvheAIw4knYD5YOA7VcOFHSt+uKwE=;
	b=T0guukobu4lToR4/OdDwloSi8BHY+5Au3Q9D3lMAmC5ths8ae8gwkbQB61X9DKY63szV
	 j1KSokXwaA/aASt5ywMJ7odWwYBh4VdqJ7F/PFhZVVrKHdLVed6soG8P9ORdmpqe7yD58
	 O7yUrAj8OYta3VTXvZG8f7AoPO5+uG7CF+vBchpx/mXYHRvYYkmC+QofDA/lx9ZqrbKlm
	 4apk4kgRW+lFy5sV2h9rOUXZ1AeWXqNqNC5zp3Oq1lgpuWDND1A/JfvgUSnq/e54Zo4ID
	 SUklZC+xMNPKtl51mvtz8VDFBimQlW8gqvaNKZl8Tb5InFYnB4TdlxZnvTFXlCuwFZA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798021157;
	bh=eYJsvQIVR+DUjjrvheAIw4knYD5YOA7VcOFHSt+uKwE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ObbM1QOBjaI1I3ileSkLngHzgdc5Knmk69s3BEKaij/dodQqxoGOniqGfIbaYLCK7
	 S8iLDxy8UMIZh8+Y+/cp6TdELGJU9tJTRJUMIsC8yNOh4EgiVRYnBEIsm1KnwT1+lR
	 0cClFjP2Dk5SiCM0c/ZsJM+mKZF8H1OYRKP+xkx5EKr80iWuqggCbe7RbhkH1T82E+
	 nWrumRbZP5qzZVlvfW6M5WlMRMkPzYcHLhhuC7KDL/YgTzIftDnk3cUv7cC8rhhFzO
	 I5Kv9RRgrBDevkdRZhGzHUR+p+HC8lU4sFhDE6cxABceEG0MsNvCZdU5iA0jQMmi2I
	 QjH/TBvvZe/Ow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 13F9040B1E;
	Wed, 23 Dec 2026 10:19:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EAEA66C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:19:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DC8C1401B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:19:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oIz-3riE2T10 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 10:19:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0C6F740120
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=XeEMLVzF
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0C6F740120
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:19:12 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso16401995e9.3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 02:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798021151; x=1798625951; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZdN3Swv+kLqbO9X/m+lUlar1mb7olIyjGsQSuQMpOUs=;
 b=XeEMLVzFrALczXDKp4arbdJdJyKCRZlxUid3oVAyIkyNgii1WWH+O2yTPs49KOtPat
 FT+evmf4vhLTBJ/EhpVpSr5ar1IQ9FaZGgMy2dqrdnK9fG/HE3iY8IEKeAc5jM48VjyP
 3kvJQ381rHxf0jQ+VMT4UCOeC19BXchcq709NMwP9tsBqlagrotnatGZTa7cHl3Swjfy
 xarngV9AhigtauFChTuy2C57167tFwAM5ph6Hk0UUuaMuMW31YcpR5ZsvmEAFtIAwF8t
 Nxm0POdrxrseMbiRs9jIYm9W2PkmWRa+o7KZR+/cx1RmWLsQrOzzCrr7gwkAMPzzzuYZ
 LsqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798021151; x=1798625951;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZdN3Swv+kLqbO9X/m+lUlar1mb7olIyjGsQSuQMpOUs=;
 b=VgFU7DymAq64+Z+42Wj3S/01XVKa2PUEY2VI6bQjy07Gam+ojML6i7yIgQFi0HEHtq
 90Kz3uZ4ISGDhBvckWlbudStybxG73ZSo1y0hoQ2b/+OX/ucyAnQq+E23seQ0ZviRQwB
 Ujz/oMAlyFNygTkW5GCG0C2vXc0wz2NjJouW3/kan1WUGecKJC3SJIL/TYVxeORGYxcY
 JYNDLIPlw+UAkPbmSLLph/4WsTuQ0g/Fbc1jR5zZ6eetigReQUSAvXHygwEwz9H023Xp
 RjbLBizaqfpXIWFQlwIrUiMcp1Pr8/rS8QpUxkfL7JkutytJwOLsGZHXFD4oBzRhCPnF
 qZ+A==
X-Gm-Message-State: AB4q+uFoOIxfdUSeYVwopob6dIJQUJxQVLQ6+qlCVrYRdGcp5OnDIS/V
 thdY8S8DtG+NY4RtKlIEcjJtXlCu1mhYeMOR9H0l/afw4osZb7QOGmSSOlSZc61Z
X-Gm-Gg: AZFdTZeCNKTJZwWdkLNN+0euHQuRddWPEcEOM23NcWKmSbJgEFrDKk6j3gDKEzomVbZ
 fWfPTE9L39ZqTaUQA4kZTASqblQjvJUDLxKGYjdXDx1vyxFsZ7G+WzRfmC5yZjTEf2CPpnbcEbX
 ZWUBDjX7W50w8MD3ADNO9L8MAO/oQtgjFUfWppJlskGH7OGD5kj2LI1UoGJzlz3PCFSh0fJKtZe
 2AuMou0QWI3+QZhtr4UJYO2ZL2Fox0AKTAWdQxdiqzqLE5sZyC1sGcHQL+L2Aaqbe0j0Yof+RBB
 CjZQYz/PiCeZv/qTiB2kLVpIhJ9gliOfotZ36QEencia+BjXBg0tGRMu8T19o9fGSUQ+chLh4K7
 VCl1nEfERqFy6q6QwjQ39mul02BE0i9c5EcdWZsNuT9KA76ZfgBZWk2eNvx6XA5MEQTQY3ZnEYo
 HwMtf5hMNPK+pk3vZnNCi2gLHYXshq0y8cKb309D2/6IAykrvh+7KVFG1lFcPXWwBy3WnYAGt8y
 mWjdfOvriKatIs+AWUo2Vs6PTi1ZN229VdyeRVSeUGP96v1sg97PiO5Dl+Jp2pcOmQJ+grWIY/P
 DZIR4S0AFgIBG8O/w8KToO+snP/uJ4Vyfn/m4e7rMMe19aYMhsUNMWlFN2ajlZW1UH/kPbEy+1K
 uH4ufFzY4/Vj5gr986mDVhDGxkVJHKB/vWxZ4Wx5fPXq4LJw9OndMb6ehCeDDRiSiHjlmP9UrFN
 MFF+dKbCGCuBmYjtEwdMelY2zlm/udC3C9aTt2tkz32vslaaF2wEE1N9GJxoD59mhE0Pm+Glg9f
 jU3+CmFkU4I88ydpeXFx50v
X-Received: by 2002:a05:600c:34c3:b0:4bd:a4e3:a6bb with SMTP id
 5b1f17b1804b1-4bdcf8be5cemr91120615e9.10.1798021150560; 
 Wed, 23 Dec 2026 02:19:10 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-ad37-8274-580e-ae55.ipv6.o2.cz.
 [2a00:1028:8388:a84e:ad37:8274:580e:ae55])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f71f3sm359871375e9.12.2026.12.23.02.19.10
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 23 Dec 2026 02:19:10 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Wed, 23 Dec 2026 11:19:06 +0100
Message-ID: <20261223101351.7934-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223101351.7934-1-pepe.schlehofer@gmail.com>
References: <20261223101351.7934-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/3] package/gcc: fix double-precision math on
 PowerPC 8540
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The 8540 (e500v1) only has single-precision SPE instructions, but
--enable-e500_double makes gcc default to the 8548 (e500v2). libgcc then
expects double-precision instructions although Buildroot compiles it
with -mfloat-gprs=single. Its __adddf3() ends up calling itself, and
every program that adds two doubles overflows its stack and crashes.

Only pass the option for the 8548.

Tested in QEMU on an e500v1 CPU with uClibc-ng. C and C++ test programs
crashed before and give the right results now.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 package/gcc/gcc.mk | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/package/gcc/gcc.mk b/package/gcc/gcc.mk
index c183bf8848..2152b81f77 100644
--- a/package/gcc/gcc.mk
+++ b/package/gcc/gcc.mk
@@ -261,10 +261,14 @@ endif
 ifeq ($(BR2_POWERPC_CPU_HAS_SPE),y)
 HOST_GCC_COMMON_CONF_OPTS += \
 	--enable-obsolete \
-	--enable-e500_double \
 	--with-long-double-128
 endif
 
+# Only the 8548 (e500v2) has double-precision SPE instructions
+ifeq ($(BR2_powerpc_8548),y)
+HOST_GCC_COMMON_CONF_OPTS += --enable-e500_double
+endif
+
 # Set default to Secure-PLT to prevent run-time
 # generation of PLT stubs (supports RELRO and
 # SELinux non-exemem capabilities)
-- 
2.50.1 (Apple Git-155)

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
