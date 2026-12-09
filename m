Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 823E3606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 20:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ixc26o2R
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D9EED40C98;
	Wed,  9 Dec 2026 20:55:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id beCS973aOIx6; Wed,  9 Dec 2026 20:55:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F1A2D40C74
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796849722;
	b=UFma4dbVelObUcVMz1xdxvnyb8hIzjjxismbzJCpcdi3VmG+0qkGCuKSnxcK0iHBABej
	 Nc0sDxxkCUOnDOV61hji2HRuyNKexhWq7kztsGtvufhHWngh9jgJuHB0e6FmiOqpOH+hS
	 pb9zQrR2TrUIia5s0d59DihGrMTilwbIGWX1iNKoiwgC4uR/75/jBo/qZwW6R6FeYDcrl
	 OwzQtDjb4ZU+gbjKHRNdtjoGA8mBq9ZlL53DsspyCtxruj7WkfcVBj6F04qLdgxEEHhd7
	 VgtqJo86vDoIebaDKbzGQvqCfsQGE57HlzV/ha6MKXlUd5ICngNj7StBWfOTIPTbhZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796849722;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Eu280DOixSdfPbH4F1/nMQloPaCQp2nwB1e4FXgr3yg=;
	b=Prpo3WC9U88YYhrsn8mToG9phKIeYo/9jmijIMLafQPlIX8jhFUlqdB8Zs6mBSjhMuiA
	 Rn+gbNkMH+kjbL3DVyssh1+puB7NV+SYcDiXLAsR4yl9QMLLsU3WK1b/QW/6BaeJMviVL
	 mu2Q/8RFWBWg5xZZTARwAOcsZGoXjEXNbk6Lv/+LJzztGTXV5TSqmxI1eKt1HmV/SXy16
	 HORqYU/4OCZhVkExywccj70qVscV7gRfSJLfWCmXqLmLqSzhtAMWmnB2NJQn+chSPxhHP
	 BYTBjgVgtvbA3l9M+dOJlFJksyFBvePoC6xQ2wB7AkKdM94ST+e1qd99aczXP5wirFA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796849722;
	bh=Eu280DOixSdfPbH4F1/nMQloPaCQp2nwB1e4FXgr3yg=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=Ixc26o2RAe29YygYpz/9Tza8mK8F3rs4iIyRjf0tVNJth/+P8AsUCUSUkkmU2efSZ
	 tJqqcp8KszM6gGhCIh4d2ut/QVP22zfn6ncrl4RxxsQH7hBPWmQewInwAFrU9lJnav
	 gGPIL/4LBtIyYtfe2mQAaQKPrJs9A+0/+G1lWOPfdfZbY1YhneozahH63zQb3qmH3U
	 vt9uH+Lr0JhaOf2AAQQEcAosC38oxOGgcwB3Nkl3NRxoUWSn4DD5hjiS3mPiPdC91V
	 dIIOCo+irQ0uc3Kyjj67kFAjkYKmhk/orfSofiz7CmlDYuQhP3xJ84g1oUypdjfaH9
	 iz8CD4yQ6If8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F1A2D40C74;
	Wed,  9 Dec 2026 20:55:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A0F1A372
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 20:55:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 92AB860B34
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 20:55:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vuQC2-O2-ESt for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 20:55:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1060460A5B
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::635; helo=mail-ej1-x635.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x635.google.com (mail-ej1-x635.google.com
 [IPv6:2a00:1450:4864:20::635])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1060460A5B
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 20:55:18 +0000 (UTC)
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c521de65d01so215315966b.1
 for <buildroot@buildroot.org>; Wed, 09 Dec 2026 12:55:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796849717; x=1797454517;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CNBmjq5NN86c983JAEh1uPhQvlS2wOu2zT+Up4m6Z3U=;
 b=AJknwNp8r4erYelXcehVR7AHiGMdjA+HQUSB4yLO2kDjTSX3Yo3kaant8prEKTCv79
 m5xa6Rimjz3JVXqXQj2QwgWZtYm0ceG6077Lmxeg3Z2lXrwE33yW8sMUw2NdPyduchUC
 Wa7nfBI+Fqs9o1hMmw4SgoJJ3wknhEZ9Yla5Q/cge1N98Jpj+P39JPiJqmTE80vw8bHd
 3X3OHXxVIIuFvhEnUdjcwZAz+KJ0tEhV91CuFulweMUof6Oc9N8JmEEkw70rw7JDTKDT
 kI6W/zzmtzywt3IKaDwCd+SHzU6KWwQkq0ViC6QeksxUdJ2UVBmBieTB+bCzMzv/DAhi
 jhhA==
X-Gm-Message-State: AB4q+uEyaU2dunyLW7ZTnphjAK+i1sUurY1uNCXpI6f/cKAudRt8Lks6
 yM+B7komYL2HA6V8fnoN+PAMikPQ2hi6R2aCumnhysIZFnTCDrdOAB0x56oUsA==
X-Gm-Gg: AZFdTZfx5R26BZ+PBr1Dx1b18g5bBNw8MmAsFcSt5uLM6w1XhdJ6iVJNVKvxMtCG/ER
 qPh64EvNDbGM6bxVZEGXhqHy8/8TfBMIiSuJ+oFAVoOTjPXbCCKWPnpEoHoNzpoo/+k2hwLEIz1
 7YaC1tiz6JmTM7cOvU1jSxJF2Z7CkyeYaEL6/3nbhEe9MFHeqoPtx5ZsKDW4BLjl+mdMKeb6B1n
 u9YdwnF8hUUMAIReIll/+/BaNwg5WE9ypgcht5veZE5VicseMQ5/89C6BpcVYtDDfYEz0TkzSnA
 6Vph/nT4cS1fauF6gjN9Te+UxIZ2525K4nQGJBMqBtqGJQ2TSE17i0KuaEgAwvTUMUmHbYVt0Iz
 /MkcjAaKTrMI7x08qcQgrs0XCVnPy5JShwVfAv15+lXUFbenj4rEx/+h+whee/s3KZuKaO4y4D6
 TQQ1KOMOa990ziQJSPWF3aBik0UC245nS0q9h+j1mzH+xJlZXOfpOmaXpy4tbmtagyvn1cndzeq
 +14J8jrRv159TOGaMUlXh9oJJn01jjBsTA/vUtgZHwqG0fUoDJWaIhtcxCkocy+Ha62TvMrIZnF
 dcoT/0y3/7FP1SM39slfvNgrDo72RvLLjP5ZpSATgPN29XU92MeEl5id191ULJvlYQNjzQgw6/o
 7xVSdAVTXoKJay9Rx0WVIlu4vR4Gt8A==
X-Received: by 2002:a17:906:3914:b0:c55:731f:c5ff with SMTP id
 a640c23a62f3a-c55961a82dfmr213510366b.1.1796849716719; 
 Wed, 09 Dec 2026 12:55:16 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597bf8172sm110875166b.41.2026.12.09.12.55.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:55:16 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed,  9 Dec 2026 21:55:15 +0100
Message-Id: <20261209205515.3025811-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/libffi: fix linking with glibc < 2.34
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
Cc: Peter Seiderer <ps.report@gmx.net>, Fiona Klute <fiona.klute@gmx.de>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since libffi 3.8.3, closures.c calls pthread_atfork(). Before glibc
2.34, this function is only provided by libpthread_nonshared.a, which
is pulled in by -lpthread. libffi isn't linked with it, so libffi.so
ends up with an undefined reference, and every program linking
against it fails, e.g. libglib2:

  [...]/sysroot/usr/lib64/libffi.so.8: undefined reference to `pthread_atfork'
  collect2: error: ld returned 1 exit status

Add a patch, submitted upstream, that searches for pthread_atfork()
in configure and adds -lpthread when libc doesn't provide it.
LIBFFI_AUTORECONF is already set.

This issue has been present since commit 07c0bc3755d7 ("package/libffi:
security bump version to 3.8.3"), which brought in the upstream
pthread_atfork() change. It only affects master, but should be
backported along with that commit.

Fixes: 07c0bc3755d7468380262401c2602ab65579355b ("package/libffi: security bump version to 3.8.3")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...ith-lpthread-when-needed-for-pthread.patch | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 package/libffi/0002-configure-link-with-lpthread-when-needed-for-pthread.patch

diff --git a/package/libffi/0002-configure-link-with-lpthread-when-needed-for-pthread.patch b/package/libffi/0002-configure-link-with-lpthread-when-needed-for-pthread.patch
new file mode 100644
index 0000000000..0f04843593
--- /dev/null
+++ b/package/libffi/0002-configure-link-with-lpthread-when-needed-for-pthread.patch
@@ -0,0 +1,41 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Wed, 9 Dec 2026 19:16:55 +0100
+Subject: [PATCH] configure: link with -lpthread when needed for
+ pthread_atfork()
+
+Since aa9acfb6 ("closures: give a forked child a private copy of the
+dual-mapped heap"), closures.c calls pthread_atfork(). Before glibc
+2.34, it is only provided by libpthread_nonshared.a, which comes with
+-lpthread. libffi isn't linked with it, so libffi.so has an undefined
+reference, and programs linking against it fail:
+
+  libffi.so.8: undefined reference to `pthread_atfork'
+
+Search for pthread_atfork() and add -lpthread if libc doesn't have
+it. With glibc 2.34 and later, musl and uClibc-ng nothing changes.
+
+Upstream: https://github.com/libffi/libffi/pull/1204
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+Assisted-by: Claude:claude-opus-5-5
+---
+ configure.ac | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/configure.ac b/configure.ac
+index 5a2a16a4..9ed2d35a 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -86,6 +86,9 @@ AM_MAINTAINER_MODE
+ AC_CHECK_HEADERS(sys/memfd.h)
+ AC_CHECK_FUNCS([memfd_create mkostemp])
+ 
++dnl Before glibc 2.34, pthread_atfork() is only available with -lpthread.
++AC_SEARCH_LIBS([pthread_atfork], [pthread])
++
+ dnl The -no-testsuite modules omit the test subdir.
+ AM_CONDITIONAL(TESTSUBDIR, test -d $srcdir/testsuite)
+ 
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
