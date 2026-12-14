Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A20606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 17:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qgMN+yi4;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Ec9A59Si
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 47AA780E05;
	Mon, 14 Dec 2026 17:51:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HYOur2O4Zs4f; Mon, 14 Dec 2026 17:51:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5E2C880DCA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797270683;
	b=QAjjYUhhwxkydWwPlgzswHOHkG0ekQjWxq5yo110K2lbHBn+dqLWf3SmdCuHkt16gFw9
	 Vt3c8+7qU4W4527WvYR5qReJyziwIaBsVLhtaNze3SNRYFPmhYSi/o38RFA3sK9rKSs5e
	 iUsydLMz3qJfNmhmMQUOTcEYr7pczGdXwH4RBhQAUMw1GCp3nIWznLQnK87zkG2LrNDyQ
	 blI6BZAF8j/Dpx2r8aYJhEHCRrIG7Sn9oJj0aBNMwbpNceFFtrAcYRgfTx7XT0JjhIDYX
	 eGxVGSWMD3iS3PigjcXT+FM8/4ECm+/aQlE17rtatXf5ffOmZIToN3eR2D+aE2egASw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797270683;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=H7ist3R3lREeF/RN0tGMz8hLwptI+hQFz881XpCjagk=;
	b=MhxMyrueBU2ZW0pgPCT3k3aJ1qW9M0mMnW0dTxX9DQEd22AIexuq7b/E4TxE3KQQdC1k
	 WCaup6fydTY6WiHZ9mLVHvw3qqstR7ZPmpOyD1A2iYyhM7W93WHeVBaLvnajEChHc4BvK
	 OocNYcM11n8/VMgza7S+2w03TJpY+e2ABcVYnI6UAjvhqpiKt7aS35lE1Fl8Fflq3o/J7
	 6+pK62JJMblbjyJP1PMlbsXdsWTAFgEkmaRM5CW1OtjzqAU9hXlfpbL7vMiHtN85oTEHh
	 MyEc3ZDFADLzEqyaB1COL3HmBciYpsUwckOYWZNrc3Kr0600b9nKNg4wpu9I2z3n1qw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Ec9A59Si;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797270683;
	bh=H7ist3R3lREeF/RN0tGMz8hLwptI+hQFz881XpCjagk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qgMN+yi4apaN+qyD2SBO9FlPG6GD/MKMdlWPid/cY6H637dGE8kUcaz6qhtDgJ7+v
	 Wq/4csQLRoP3PR3mg8T0QP7ZMdcNIHhFxsHX0+etJx0BxRHkT7YDupFHwCtfD5FV/R
	 1tRRRxtaJk+mm7e6g2n8eZCNnwPAUgKxhodAFss8TWJXcCrfOgKc3X2g1ehrRKheJJ
	 WWwiSUPpcfAEb/FmUV2DqCJEmlW2zLk/U8INy9tNjTxJ31uiw7wcMb5ZAFhFc4mh9D
	 r4s2dAeq+NtjHe2/L/y5KWlihlp4NVoOxQkxdw+jb2io4w72vXVw8GM78Fzv4AWUWC
	 ABZ6oTptoFp7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5E2C880DCA;
	Mon, 14 Dec 2026 17:51:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D298D3
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 17:51:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2ED4680DCA
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 17:51:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bVRVe-YAdQW8 for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 17:51:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D598F80DC9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Ec9A59Si
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D598F80DC9
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 17:51:17 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id dAChxFdpCiOfWdAChxA9E9; Mon, 14 Dec 2026 18:51:15 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797270675; bh=WxQ1EEH/NqfINe9nhYtFCAuNbuoOfXLyfeux7xDbkgY=;
 h=From:To:Subject:Date:MIME-Version;
 b=Ec9A59Si+iQfp0YOkEajCJlU5iY1H6uvn7ysCGYTIF7sGiCSWVd4eFyrWrNlr0h5O
 pcRL5ZPPV1V2zR+3JN6y5+4hd2WQbLl6O66gi5dmbtPvr04BFxDNjhAgQ5QzFHZ46G
 wC5CNqeeOtluwtRYEF4iwjNLb82RLrAED8frDzxlv58lpJbXmQIPSytkQ+vuXNkviN
 RQn6JJwB+ctlXh161vsfNiAJ5Yull+u7qDrUUfMczy3i5t/VIEnkoE+nYg6Er9xzFJ
 YhJ881yWNYmIVbXHdEwKPwJe/4v26P3aintHWq8szwGfJfzPs7yqilWnhQR3oTAH5n
 IM9JCujmDS7aw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 14 Dec 2026 18:51:15 +0100
Message-ID: <20261214175115.3407021-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214171527.2324116-1-giulio.benetti@benettiengineering.com>
References: <20261214171527.2324116-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLvBNqcB1nO5yqwaUZJ7JvxSq11wT1yDmxdBZgA24U635+B2bmmnvedpdTFmtMiVQo4dodEJCVLO9rnOMxPvEQg8T4ESrAvUzgFDBn/cofE6hgKySUsh
 RSIVSyOp3jeDJmBqeLTgEqMZGoVQbbVPX5krGUO2iTEJwjpnEUQtKuZ/fsb8Ox7rg3yKErAov+/fhKE4enHerzNgz/+aNpMZWDlpRzmlpJs7jUnc21GPZnHp
 ObHcSwoHXXx4etgoqXHQL1oPgIGLTyHfWVF8qYcCkoNyIt8Sp3kutX/bEyHkv5K7
Subject: [Buildroot] [PATCH v3] package/mali-driver: bump to version
 2026-12-14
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes since version 2026-04-03:
- fix build failure with Linux >= 5.10.266 and < 5.11
- fix shrinkers registration with Linux >= 6.7: they were refused by
  the kernel ("Must use shrinker_alloc() to dynamically allocate the
  shrinker") and freed with a pointer that was never allocated
- fix workqueue warning with Linux >= 7.2: alloc_workqueue() warns
  with a backtrace if a workqueue is neither WQ_PERCPU nor WQ_UNBOUND
- fix workqueue name longer than WQ_NAME_LEN
- fix mmap() failure with EOVERFLOW on 32-bit kernels, that made
  eglInitialize() of the Mali libraries fail on 32-bit ARM

https://github.com/bootlin/mali-driver/compare/fd0865346db356f08295df49f96ce0df47ccdd2f...168c4d1078ceabc27d7663b10a63cd83ffdd2ee8

Tested on an Asus Tinker Board (RK3288, Mali-T760) with Linux 7.3.8
and glmark2-es2-drm.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
V2->V3:
* bump to the commit that also fixes mmap() on 32-bit kernels, which
  the image tested on the Tinker Board already had
V1->V2:
* bump to version 2026-12-14 instead of 2026-10-27, to also get the
  shrinkers and workqueue fixes, so the subject changed from
  "package/mali-driver: fix build failure with Linux >= 5.10.266 and < 5.11"
---
 package/mali-driver/mali-driver.hash | 2 +-
 package/mali-driver/mali-driver.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/mali-driver/mali-driver.hash b/package/mali-driver/mali-driver.hash
index 38fe03f459..0f350ac714 100644
--- a/package/mali-driver/mali-driver.hash
+++ b/package/mali-driver/mali-driver.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  12623376da6c8a92c5bbbf5e71d8a61f5b88a0c68a17a0dfda26fb64af2fe00e  mali-driver-fd0865346db356f08295df49f96ce0df47ccdd2f.tar.gz
+sha256  bea031c306f6debc853242fbe008792f81564cdd24e951a9132e11d74c0814ec  mali-driver-168c4d1078ceabc27d7663b10a63cd83ffdd2ee8.tar.gz
 sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  LICENSE
diff --git a/package/mali-driver/mali-driver.mk b/package/mali-driver/mali-driver.mk
index 9fde901bbd..845303bcb3 100644
--- a/package/mali-driver/mali-driver.mk
+++ b/package/mali-driver/mali-driver.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-MALI_DRIVER_VERSION = fd0865346db356f08295df49f96ce0df47ccdd2f
+MALI_DRIVER_VERSION = 168c4d1078ceabc27d7663b10a63cd83ffdd2ee8
 MALI_DRIVER_SITE = $(call github,bootlin,mali-driver,$(MALI_DRIVER_VERSION))
 MALI_DRIVER_DEPENDENCIES = linux
 MALI_DRIVER_LICENSE = GPL-2.0
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
