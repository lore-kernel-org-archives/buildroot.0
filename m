Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC8B606A334
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 10:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ivdjZZdR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UlNwKjT9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 72F8B605DA;
	Wed, 23 Dec 2026 10:00:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lJSBYRie4BfJ; Wed, 23 Dec 2026 10:00:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 534C160708
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798020045;
	b=FRcBkcOgA3wS9rO871lNgoFyUMnV1ciYNhVpYeKxWrO/UVCo/uJ4MvzH/uDQ5HxMSLMF
	 WWDc9h2I02m/tOWzesSLJBw8Y2eQ8bKJDVtARd4AB1M7WJXlkj2hmVpWWLSguHJq98Qe3
	 uwuObnb8MUTrZJpxGoUnQ2uIbbAtDg+Yq5PNXFwUNshjjBkpqtBmy2kdkXpOyMGL9wtds
	 sOM9MYqgSmYj0SFHp4tTvrsjA2PW15FzlsfsoLfGw6iVlueunPt0oCqikk9RRrdoGKl5b
	 e0/XLx1zNFouVdEocJNOpihk+jbC+9TFFSzYvV66YOKON14jlJexe02rvanVI4hesXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798020045;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=3kOv+S9aTN2GW4L6fqBet6r1lmdJiy2xMA+Ryi0plwo=;
	b=XQNfaVrExr9QSgQkAzs6RI+mTl56IHKfne97o9MkCSIVe8O55Vq81Ch36j/mZ4XELneJ
	 bMQsrp7t4faHBD1wu77w7vMciSE+3OFuyaEOs/QVOfdMLRNpBSrVrzQXXPzCNmuAbtWDN
	 BwJj6/leVjKUGVDL8OgCB5EMiH8NaqYOeSE+vX7K0kNyPoElXKZn+uv+K94U8j9WjHdyN
	 F3qSdc69HUR0V25B0fIl5X2yyuRNSQMmAdCPZriW9B/sX+FK/KlKyISuvVfz1/Dz8DeZG
	 KjgZw57Z+TPNVXlB/CwUIcUKEpkHVt55NH1X/21Y2jXXnI9IjjXWhnhy1q7CUdRGjOg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798020045;
	bh=3kOv+S9aTN2GW4L6fqBet6r1lmdJiy2xMA+Ryi0plwo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ivdjZZdRKhN6K9eh0AQ2e0wgtdkrlGHFbARwTSHwOHwxjVru2YbKau/q4TWUYY5YV
	 +pIK0S8YO4WyHwZVe22jGK5i/KgIX0Ij2Q74rOFYxtroFleHMLKD7+lNoM0i02dKEk
	 NtuReq9pg9BvX8gYKxx7KR99RX+WRp96egnJZSl4f9yrW2OdtGY7o7hEeul002DSvR
	 IHT8ONtbkyT9GhXwzU8smpHi1F1vNqZ7FiGZt282DqMVj1hCYoTF1too6TjlOQrs3B
	 GmPp9NV5Uw4/hbIh+ViV12TreYH+O4GcWEZbetKhVF/e8AWK1+JBtq+wN9krZaRqlB
	 X8Jv+mqvfz/Iw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 534C160708;
	Wed, 23 Dec 2026 10:00:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B20F235E
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:00:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 900FA80E67
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:00:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ypm2hLQlNxY3 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 10:00:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9E7D880E5F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com;
 envelope-from=chakrabortyshubham66@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=UlNwKjT9
Received: from mail-pl1-x62e.google.com (mail-pl1-x62e.google.com
 [IPv6:2607:f8b0:4864:20::62e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9E7D880E5F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:00:41 +0000 (UTC)
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f720af013eso11638345ad.2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 02:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798020040; x=1798624840; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/hrQsun/JzwgCrWhQqzyKuJkkzrQg7djjarypybrKjI=;
 b=UlNwKjT9/UVF4nBbMRMmByKXR1GRg1dbmtwkOvwhjdvK3hKE/R+2kbswwqeJpg2EBT
 ivYcpVIRR0Z+YOBQ716VS4s9MIUpuDGyTLYsL0S4FdUtyfuPhMnDEKqc0TKyVqmbtBj9
 pD2KmUGX6Nz2jZY0QyjGf7rkLALD+YWSI7vdCpKxk23u2LQa/+oHHOZx3LJbWk4Jmy+D
 Fouy+qWDJLUp65Y3FKSSmCz2lr4PmgJWt3hFJ21bDCzYndkF6aqZIhiAOcE8memiajbB
 Ow2Is37mrLyDtsQ66CBtndECaAylRuCB7p01kE+C79KzsKlsoH/7Oq/wQrKnSKqfeA9K
 W7gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798020040; x=1798624840;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/hrQsun/JzwgCrWhQqzyKuJkkzrQg7djjarypybrKjI=;
 b=jWOhdVejKy3WbxBdzEbk7tqnGvEiGFAj2jTBxpj682ugaZCP9kP8s6vysdYykefKiv
 DGa6dhxmCrHG2Jl7vDPhLiEToPg0mUTpj8ajT8lZxaEeNCCnzeDLLj6Qz92Azpq1Uds+
 g61jzz+YJhGRWl3MewfQ8M60URoZUSZyM0saALm5351twTSjj2dyKk6Ul6wf3TKKYceZ
 WxFmrXySV3idTs+QJMUtHfeKnhm6r0stWinUnN78J9hS2RFC/i3Tj6wa+CFMnN8rSNYu
 CLuTzdw1tx5Yb3s/2bQbirWvxhoe8li9S3Tmstvei98uvRUBm2iYM390uQZkP6eRXpva
 je6g==
X-Gm-Message-State: AB4q+uF0OjvCsuCpcyZsgmxll43KAc+UhzxDAGmJq7gKkXI7Me+6pW1g
 yiIpTRwGLSr/aBLmvjBEAEgj1eZPZ8cf+9dW9FariAEsZiSSJE5Z3gq6e/RLGQ==
X-Gm-Gg: AZFdTZcsyHCYofeNMsMi37PGDPyG2FakZJUnBk8Xh2hoCqxJmTfEma43+jXjXM8M+bT
 hoa9S2LxUsdY9ByQnWC0NXif9S/mzrSJPsM39TUkMwaXbjXn/dGyAzh/Z0HgqK8p/B11mQg6m4/
 /qRrHFpTBocOdgRkFxQOys3/YGQeWf/MmUimaUJ1EAx029HrFiQnyPgRB/RgY+Nm2h8EPhhohX9
 FWcnO2w8TzUUXqX2ZXnz1nWIqCuWHHCzSBkoLplhSf0c+fNaxmGYkIZWhqdRrMW2GHpkRhzFHfz
 uCxbFYKp+s/U/KqVfHVkYj2ZoT1Qwnfyr32VpliyVvQ1/GbYSJJBhOpghHvzMJTJR8xw1uLrLg5
 UZlnAeL7floH2v+azU1Z6HfyiMCt8dEYpcj/GwqnsBJlxM9tjns6WWbmOIvtRLAZbgyee1zpd15
 2rsi+5/jHoTrG+uyq2EuYYNanHg8h1lkZdOg2M/o0qAgLku6b51YyXD+7kRGMKov99ogWQAbd3h
 AdrDArc/qSnd5WbcZJ6PnvP/aespa6nVVz8SKXpuVMvRVzVmykrkyA7vVHASlEKSL5ZKVtISjBm
 5Xrk7/YsQQYg0uGZ4NenbBAriEQZqfD/poeecixfGLhaGcav/clBvpMANEGOAMi9CWsEu3qs/l3
 VOs0tH9nT
X-Received: by 2002:a17:902:e545:b0:2f7:4a19:f48e with SMTP id
 d9443c01a7336-2f77215fcd0mr41900085ad.56.1798020040175; 
 Wed, 23 Dec 2026 02:00:40 -0800 (PST)
Received: from fedora.taildae27b.ts.net
 ([2409:40e4:1a:75ce:6823:84c8:16d0:5938])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f741f30a02sm60969605ad.63.2026.12.23.02.00.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 02:00:39 -0800 (PST)
From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Date: Wed, 23 Dec 2026 15:30:29 +0530
Message-ID: <20261223100035.2310429-1-chakrabortyshubham66@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260530170343.19119-2-chakrabortyshubham66@gmail.com>
References: <20260530170343.19119-2-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] package/libzlib: fix build failure with musl
 on s390x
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On musl libc, HWCAP_S390_VX is not defined in <sys/auxv.h>, causing
a compilation failure in contrib/crc32vx/crc32_vx.c when
cross-compiling for s390x.

Added a patch to alias HWCAP_S390_VX to HWCAP_S390_VXRS when
HWCAP_S390_VX is not defined and HWCAP_S390_VXRS is available,
instead of hard-coding (1UL << 11).

Upstream: https://github.com/madler/zlib/pull/1253
Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
---
Changes v1 -> v2:
  - Resent on its own as a single patch (dropped patch 2/2, since
    gzguts.h already includes <errno.h> before the NO_STRERROR guard
    in zlib 1.4).
  - Updated the patch and upstream PR to alias HWCAP_S390_VX to
    HWCAP_S390_VXRS instead of hard-coding (1UL << 11), per upstream
    review feedback.
  - Dropped Reviewed-by and Tested-by tags since the patch changed.
---
 ...fix-build-failure-with-musl-on-s390x.patch | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 package/libzlib/0001-crc32_vx-fix-build-failure-with-musl-on-s390x.patch

diff --git a/package/libzlib/0001-crc32_vx-fix-build-failure-with-musl-on-s390x.patch b/package/libzlib/0001-crc32_vx-fix-build-failure-with-musl-on-s390x.patch
new file mode 100644
index 0000000000..e90f13218c
--- /dev/null
+++ b/package/libzlib/0001-crc32_vx-fix-build-failure-with-musl-on-s390x.patch
@@ -0,0 +1,41 @@
+From 08927cfd0310da0244aa33d7f04669d5e4d49e7d Mon Sep 17 00:00:00 2001
+From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
+Date: Sat, 30 May 2026 21:40:46 +0530
+Subject: [PATCH] crc32_vx: fix build failure with musl on s390x
+
+On musl libc, HWCAP_S390_VX is not defined in <sys/auxv.h>, whereas
+HWCAP_S390_VXRS is provided (defined as 2048). This leads to a
+compilation failure when cross-compiling for s390x with musl:
+
+  contrib/crc32vx/crc32_vx.c: In function 's390_crc32_setup':
+  crc32_vx.c:242:17: error: 'HWCAP_S390_VX' undeclared (first use
+  in this function); did you mean 'HWCAP_S390_VXRS'?
+
+Alias HWCAP_S390_VX to HWCAP_S390_VXRS when HWCAP_S390_VX is not
+defined and HWCAP_S390_VXRS is available, instead of hard-coding
+(1UL << 11).
+
+Upstream: https://github.com/madler/zlib/pull/1253
+Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
+---
+ contrib/crc32vx/crc32_vx.c | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/contrib/crc32vx/crc32_vx.c b/contrib/crc32vx/crc32_vx.c
+index e718e34..d749c79 100644
+--- a/contrib/crc32vx/crc32_vx.c
++++ b/contrib/crc32vx/crc32_vx.c
+@@ -20,6 +20,10 @@
+ #include <vecintrin.h>
+ #include <sys/auxv.h>
+ 
++#if !defined(HWCAP_S390_VX) && defined(HWCAP_S390_VXRS)
++#  define HWCAP_S390_VX HWCAP_S390_VXRS
++#endif
++
+ #ifdef __clang__
+ #  if ((__clang_major__ == 18) || (__clang_major__ == 19 && (__clang_minor__ < 1 || (__clang_minor__ == 1 && __clang_patchlevel__ < 2))))
+ # error crc32_vx optimizations are broken due to compiler bug in Clang versions: 18.0.0 <= clang_version < 19.1.2. \
+-- 
+2.56.1
+
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
