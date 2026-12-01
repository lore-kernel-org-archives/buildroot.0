Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2746F606A33C
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 11:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gpci41Ha;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=CkQ6KDPX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F0818405E2;
	Tue,  1 Dec 2026 11:22:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LX1uF9H46vcv; Tue,  1 Dec 2026 11:22:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1638340621
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796124162;
	b=VnX8ThST4jgPt/JN2pZ1TYGgd0O0IHBebkCu7ElYd62KeWazNeXpFvgQRrhPXkT5JnQS
	 fJils06dRZB1QpqqzLq+grwNp4HHwd7tW/pY0rgxMMsCKCVBTQwISDXyKmXihnckwPg+5
	 0EPUX2arR6fRLfKig5PQnVM2onEghRtlOACL1ZU2Mpvne2HQfzUCzlKLWVtCyo0fJxOV1
	 Pq06WSBYhEjyRj4aepq0IF/+BvuypteDCAFUG1Fbu2+/gHXUU3uZSYF+lCe0Iwb+D+tWI
	 7+OXJ3PjMYf74ZuGbYgfJz1OQsaF9ZVRA8DdDguZkfLmum9Ik1xHNIj1WZbbTxJ8qEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796124162;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=/DdRBv98H5JgBRv4iNjeEQqd+PF0aeiLhJFkrqMjwWs=;
	b=MP9rS7lh7rGAXPu4Tw4bl7pzbuxSc0z+1uugmfsyCGwcCNumOIJNe9IJgwv0JmsMqEXL
	 6y4eOYjHNuC73LcgFDlGaGJXKgxCNBopg8Y7Qge2vau9jy302XmkSMvBFU6rIDyvuTWFb
	 m6ENBr40oACRCV+SQs88Nky5h2Qe0QcAJ74B3TolRWO5Pnu+UlC9fsh/DFVXGrDyFfi6n
	 2gZWkycIs8tszSpxlxixL0kHXX56jKNOzYZPFfwa/cJhQIDc7Cqf+5+5TT+GAlmxNaqT3
	 OxbBOVnjOecR4MkCSButFD0ffxTofXLDOoqaSJDX7EXxyYvXwfJGPWalT2hY3o57QkA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796124162;
	bh=/DdRBv98H5JgBRv4iNjeEQqd+PF0aeiLhJFkrqMjwWs=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=gpci41HasZQXyqd5036xYYGPQr90bJk1OHtqP+dBpQ3REmEJdyugrTppc2qTON+df
	 6kLl4lMyhDjbGMACGnS4CG7lSKFRUu8ei9SF/tAiLj5G6M3QRUyLoEqQiztYIg4VU9
	 10VCC9LBk4GEbzMGSnOB3ggUuPabOWJGtS8Hw2GiH3iqCDetJkIqnQpas0iRAzAjKV
	 U6XTxrng2IwAphPQ6FwkZwzmAwlgDUWKtJ2b12pF1D+94LzDgUFzbxWTM68vsN6ha4
	 BTdzIaIBfOvjaLIAZKZUShk/wbPJBa5aTzqT4Xo2auIStZvzWovG5GWS0sluJJsk6q
	 FTPw9vbIAco9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1638340621;
	Tue,  1 Dec 2026 11:22:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DED3F373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 11:22:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D06BB400B5
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 11:22:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WKJA_qX8t1eU for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 11:22:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AF7B240024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=CkQ6KDPX
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [IPv6:2a00:1450:4864:20::62b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AF7B240024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 11:22:39 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c4d28f75d62so1937218666b.0
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 03:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1796124157; x=1796728957; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PtffUypqyE/vK8DJbz2Lbyg+lQM7cB1ImtMDelxQGTw=;
 b=CkQ6KDPX8mxWsbaZGmWPMIuEL3DW2dSmarJBQ5Wh8k0Q/St8OwqmmPlyJNn0o9p5El
 bVROo75b4Xs/V0oHGBR//WgeyvnvERqcxf2nDCQDy83xAbcz2OPz/LhO1x/zxVbSOP84
 ynHjzcDO8VC184S9rpeDFuYtnaERA3dsHzgKLKS6JIHU/ppUr4hEhfTLhJi8mdX/xpXM
 xixliK+0h4O42Kn++RRjEGnMoGj+P0ErEdgdIjuM3Z6Z5nkQXXnTU/QGmz7TGsWD++jq
 YuascVVd1MnCBFYnGxUyf6yHAqn934VuKUe7FHnkrEXMSzI862pTvYyOp4TcXz5mjhAx
 g0yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796124157; x=1796728957;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PtffUypqyE/vK8DJbz2Lbyg+lQM7cB1ImtMDelxQGTw=;
 b=ZQ9cK55JOjMJ05r2GtU+ShUGmDVJrubkbTVYr/9XYSC5ys5JgojOSSwLfFQsAY4wnb
 zMx471j4yKm1rVivRUepbueT74ZmlS3+Y/i7h3QzAfHFB6mOmn9AMrYYYJ7naQf9Af7K
 cH7bm2tyWUrS99B3pfco9dBkkQQNk+c7eSb3EusMoyebFLrzcivfI+hA6ghfgO7U5j3L
 jB7Rxy6hajddD5kT9NAueKJpVlq0jRArBm3VVOLBzU+cX6UWW4w+qDN3O+CilMoywg+d
 mZM+kaN5QXeHXBhf8D/ab2pu86aubltvhKC4DHWlJposXZH6GPzS4YrJrgBeCvDimPUR
 bAyg==
X-Gm-Message-State: APuU4Z8K1KuPYtaZ88bFIcGZvrybYMSxzVABwJ83nLQaNp10Ef3HAclT
 vpye9Y3SqZng1wUmSE2ZBzp+N/pj0dw13RqhKH3uEB+dx6+thY1SRHvwVmD0tA==
X-Gm-Gg: AZFdTZeLmRkA5q/EaZjk0tPUoORu/06KOg3OmXKyAppkAr/8lEXurPdAApKFrJnMU0f
 JHekkxBYQwUHsFVwRGysizas82OOTayyhEBILie57StxhoNyxdlUMcEWX6yzCggtC1X0Ngahnu3
 OUBRF9pX/rvmziWxl0g0n3+S1zte0cr9rnDp9Q1rGld+4xcR+LG/hDmXXyL3Nn1Xry4TQcQAVTF
 9vuC9LrJFU7oLDVvz3CbI9wc/IhzutJSEhdwhjxcfyJRuIpOkPZdOrh4+9USfKsBVmT98G9wVG+
 5MluuHDBY5yug2zmH56f/TqAAYGFeRhWtYfQaz+L4zqlv2Z6yuTsddlRen6AeJ8UEAi0McFYh/Y
 o6BHCBCTpEUXBDE6H25NTsnPsBRCFzZzMxTjKbLMLwzZJEhufcEaYj3iFjRve2v7WRyxJB7ZVIQ
 VclPawFCSe4abWaI5QBg3uKvrt12ncXOUOrEgbworvPwvCAiwtfnpHEP31ax0K25pKfNDX6nko1
 aVFiwKsI4fkPKPcoiU/rg7JRJjGwqYXlE3u0G+YwX6stZknIRwwdF0qITQupoDcY6Hizix0jgXW
 PYvWsqpsHjW64Hez+XuRjaMD47btem91DzSynDI5o68xBuVp2aTufCJgFBPJyJp6NAXpSPWr+b8
 O40JUUBgv
X-Received: by 2002:a17:907:1184:b0:c46:8b87:c1f4 with SMTP id
 a640c23a62f3a-c513ab08b3bmr1935358366b.20.1796124157118; 
 Tue, 01 Dec 2026 03:22:37 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513ae8d0dbsm1258676666b.31.2026.12.01.03.22.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 03:22:36 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 12:22:36 +0100
Message-Id: <20261201112236.1388853-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/azmq: fix build with BR2_STATIC_LIBS
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: RJ Ascani <rj.ascani@gmail.com>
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

In static-only builds, Boost is built with link=static
runtime-link=static. The CMake config files installed by Boost then mark
the libraries as using a static runtime, and BoostConfig.cmake rejects
them unless Boost_USE_STATIC_RUNTIME is ON, so azmq fails to configure:

  CMake Error at .../lib/cmake/Boost-1.83.0/BoostConfig.cmake:141 (find_package):
    Found package configuration file:
      .../lib/cmake/boost_date_time-1.83.0/boost_date_time-config.cmake
    but it set boost_date_time_FOUND to FALSE so package "boost_date_time" is
    considered to be NOT FOUND.  Reason given by package:
    No suitable build variant has been found.
    The following variants have been tried and rejected:
    * libboost_date_time.a (static runtime, Boost_USE_STATIC_RUNTIME not ON)

Pass -DBoost_USE_STATIC_RUNTIME=ON in that case. Building Boost with
runtime-link=shared instead is not an option: b2 then links its own
configure checks with -Wl,-Bdynamic, which fails with -static.

Once configure succeeds, the build fails linking the documentation
examples, which are enabled by default through AZMQ_BUILD_DOC (the
generic BUILD_DOC=OFF passed by the cmake infrastructure doesn't apply).
azmq is a header-only library, so disable them.

This issue has been present since commit 96f10934763e ("package/boost:
install cmake files"): before it, FindBoost searched for the libraries
itself and didn't care about the runtime variant. It therefore affects
2024.11 and later, and 2025.02.x since 2025.02.

Fixes:
https://autobuild.buildroot.org/results/976c3f01b83ca9167e2a67d2bb6f073ca0ccfaa8

Fixes: 96f10934763edd7ca781de44c6a7cc9e915e4cff ("package/boost: install cmake files")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/azmq/azmq.mk | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/package/azmq/azmq.mk b/package/azmq/azmq.mk
index bb918bd529..07f4dd34f9 100644
--- a/package/azmq/azmq.mk
+++ b/package/azmq/azmq.mk
@@ -15,6 +15,14 @@ AZMQ_LICENSE_FILES = LICENSE-BOOST_1_0
 AZMQ_INSTALL_STAGING = YES
 AZMQ_INSTALL_TARGET = NO
 
-AZMQ_CONF_OPTS = -DAZMQ_BUILD_TESTS=OFF
+AZMQ_CONF_OPTS = \
+	-DAZMQ_BUILD_DOC=OFF \
+	-DAZMQ_BUILD_TESTS=OFF
+
+# In static-only builds, Boost is built with runtime-link=static, and
+# its CMake config files then reject the libraries unless this is set.
+ifeq ($(BR2_STATIC_LIBS),y)
+AZMQ_CONF_OPTS += -DBoost_USE_STATIC_RUNTIME=ON
+endif
 
 $(eval $(cmake-package))
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
