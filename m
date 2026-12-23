Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5953606A31F
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 20:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kvSFWFci;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=h2GmbUjf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B096580E86;
	Wed, 23 Dec 2026 20:35:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4V_0WkLt8eQw; Wed, 23 Dec 2026 20:35:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BEAEB80F76
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798058105;
	b=ex4HSvp1Pi0+CRRsyZlTG9O9kiRJlF7K8dGcRFujTphXMeJ0V5zYw7INpQ/j+P+E6Cnj
	 r2Z/I35F6PSqALa2esnG2LxoZ3ihMI6vVtpzR6RA4stL7GeVbww7ZgaCVyIIbLJQWP5Xb
	 4LFjWuqf64UHJDQDHoruqRWrd9n3bylzmvaynXmGNhvdKkSQXX+3kf1cHxGbqDjw2Xs6A
	 VU8FYqJ8LB/JbcHA0KdZbIpqZ7X6QiI8GPVmTl2SsCm4XAKMyVdJA3YuNTfniHJ2pDfpK
	 zEmngNJXZLoHmyI4zqWixSm12j6bk89WtcPP8qfYEWNkLFzWgWzr4vYGBnga295LBkA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798058105;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=EDl+ZJA1Vb0YZnN+shj9i1eymRGmnQ4bHgcstg85E48=;
	b=deEFF2KdVAS7ndhgJ2PAkqwLinPfuykb6Dc4RnOzS0v4A0plGTzKRt3o7/uaau3groR/
	 G6tHQoqQBzHJ8aim3GnEaxMIEf3EMjNwY4jys3KrFLcvADvApYXdTTJsxK59eSfUUZkxb
	 p18JMPjeduSPXI13pmhlUf8kfiN7ehP/acVV28mdKjLtWc6QDGcONnVNSJen+8PokZjWe
	 UdBGwU6rf1GNwk8ktfka7nwQvhdf2qTOHkK1NyrzRpaVDjeeq0Emq7jN44ApnQDr3tkpE
	 R1P7MP7foZ4n8PCTDdGDxYp5h23yO+9oVpXBAwPhkuNCqFCA6cpwbeV3nh/af1oP9Yg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=h2GmbUjf;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798058105;
	bh=EDl+ZJA1Vb0YZnN+shj9i1eymRGmnQ4bHgcstg85E48=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kvSFWFciydnOUwi+Q1d6fwb7vfr5Bzi+h0bU/5KC7vDQHBSpghnLbFAD5ovArS12Y
	 iORKY/pKlwVkDJIuPYtLyF4rB3LUlWSFErZDS1APFLJVfXRUmyGgWRCj4wqMsbKNih
	 yruRrr/svembWDS0KNpVYYVxiQVZHER7Rp7hTpC6HQ5i+j6D2ne999sFXr4FMrZIlJ
	 fEHFLOox/jUCrKAVDMBctnlaYZIQeHbizZETcXzWtH8j+KvwZcVkgZgElOEhuRellD
	 3VGnmb9Q+SzCnwJeLbRjolQ6qmU+Vhd2aVGEdOdh8dUEc0sl6iOFoZm2NwcUvnPDxa
	 ctlqryyu7Y5uw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BEAEB80F76;
	Wed, 23 Dec 2026 20:35:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1E576345
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:35:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 044B7810B7
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:35:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ohdj6tYKPXkc for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 20:35:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AF96680F76
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=h2GmbUjf
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AF96680F76
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:35:00 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gT32xpLe6kTaPgT34xQe53; Wed, 23 Dec 2026 21:34:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798058098; bh=LyLGgTs0+pJ1+DyWzCxxEpUE+lBFxrHDqZmD+xUtWdc=;
 h=From:To:Subject:Date:MIME-Version;
 b=h2GmbUjfIMe17CjnuTr8fwBRPETbA6y1eph11I4DdxhnX3pexgbPziHCrqJlkDKhC
 6k9tOvQPQDHaxo0Iug7P8nU9ThOeRextatmRF3wPFt9VyUJCJoqe+Y8L9utfwFVA8r
 UOQQeZMLBN0+srui6jE0pfIadrK0fHDAhKzxZkZKEQ19k+0KegXuFKkmWi3EBTZfdF
 MC1GSVvcKg77mi+IzjoNNx7SNItmjwvBagsnIz09jVi7lr6mnMYokQWkPpydxxZya9
 l5WSatrfhg+z53b24yTkU8RBdtIFh6IEdrB4O3g47/gLoGWMESThzMrbqlb6FlwMCH
 c0nAv6eZhU5YQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 21:34:54 +0100
Message-ID: <47715f08b52531f14635da2c529589af62418883.1798058051.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIDhGuENzqXgEnnttb3Mhxui7amat8jeaf2QuaBMQrMXtQ3jXPtTnbcVwCDlir1b6XDSYRstbKgd7I6v4kQQwoFBvAMH+YKEnEK9jMZmMeRtUMISNGw1
 4DYafN42SUCJE6R+/1kbcC/4kTBgvG3W4WVkjM0Z++b2gL4zCjNvV671c3Ftx3HjTqrTpjFunoUC/BO3uguguUkWN2NWD2HJizifI2+xLjI3Dv7ibQenyTmu
Subject: [Buildroot] [PATCH 10/10] package/opensc: fix build with LibreSSL
 on i386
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

LibreSSL defines DES_LONG as unsigned long on i386. The unsigned int
pointers passed to DES_encrypt1() and DES_encrypt3() are incompatible
with that type, which GCC 14 diagnoses as an error.

Use DES_LONG for both input buffers and remove the pointer casts.

Fixes:
https://autobuild.buildroot.org/results/b4d383f17f097dfa5a2feab1808eaf634a876bba

Fixes: 5eb0203cb05c ("package/gcc: add version 14.x")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...m-use-DES_LONG-for-DES-input-buffers.patch | 68 +++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 package/opensc/0002-sm-use-DES_LONG-for-DES-input-buffers.patch

diff --git a/package/opensc/0002-sm-use-DES_LONG-for-DES-input-buffers.patch b/package/opensc/0002-sm-use-DES_LONG-for-DES-input-buffers.patch
new file mode 100644
index 0000000000..220478e838
--- /dev/null
+++ b/package/opensc/0002-sm-use-DES_LONG-for-DES-input-buffers.patch
@@ -0,0 +1,68 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 23 Dec 2026 13:23:21 +0100
+Subject: [PATCH] sm: use DES_LONG for DES input buffers
+
+LibreSSL defines DES_LONG as unsigned long on i386, where it is
+the same size as unsigned int but has a different pointer type.
+Declare the buffers with the type required by DES_encrypt1() and
+DES_encrypt3() and pass them without casts.
+
+Upstream: https://github.com/OpenSC/OpenSC/pull/4031
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ src/sm/sm-common.c | 10 +++++-----
+ 1 file changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/src/sm/sm-common.c b/src/sm/sm-common.c
+index faa9107..3f75323 100644
+--- a/src/sm/sm-common.c
++++ b/src/sm/sm-common.c
+@@ -137,7 +137,7 @@ DES_cbc_cksum_3des_emv96(struct sc_context *ctx,
+ 	const unsigned char *iv = &(*ivec)[0];
+ #if OPENSSL_VERSION_NUMBER < 0x30000000L
+ 	register unsigned int tout0,tout1,tin0,tin1;
+-	unsigned int tin[2];
++	DES_LONG tin[2];
+ 	sm_des_cblock kk, k2;
+ 	DES_key_schedule ks,ks2;
+ 
+@@ -160,7 +160,7 @@ DES_cbc_cksum_3des_emv96(struct sc_context *ctx,
+ 
+ 		tin0^=tout0; tin[0]=tin0;
+ 		tin1^=tout1; tin[1]=tin1;
+-		DES_encrypt1((unsigned int *)tin, &ks, DES_ENCRYPT);
++		DES_encrypt1(tin, &ks, DES_ENCRYPT);
+ 		tout0=tin[0];
+ 		tout1=tin[1];
+ 	}
+@@ -174,7 +174,7 @@ DES_cbc_cksum_3des_emv96(struct sc_context *ctx,
+ 
+ 	tin0^=tout0; tin[0]=tin0;
+ 	tin1^=tout1; tin[1]=tin1;
+-	DES_encrypt3((unsigned int *)tin, &ks, &ks2, &ks);
++	DES_encrypt3(tin, &ks, &ks2, &ks);
+ 	tout1=tin[1];
+ 	if (out != NULL)
+ 		{
+@@ -277,7 +277,7 @@ DES_cbc_cksum_3des(struct sc_context *ctx,
+ 	const unsigned char *iv = &(*ivec)[0];
+ #if OPENSSL_VERSION_NUMBER < 0x30000000L
+ 	register unsigned int tout0,tout1,tin0,tin1;
+-	unsigned int tin[2];
++	DES_LONG tin[2];
+ 	sm_des_cblock kk, k2;
+ 	DES_key_schedule ks,ks2;
+ 
+@@ -301,7 +301,7 @@ DES_cbc_cksum_3des(struct sc_context *ctx,
+ 
+ 		tin0^=tout0; tin[0]=tin0;
+ 		tin1^=tout1; tin[1]=tin1;
+-		DES_encrypt3((unsigned int *)tin, &ks, &ks2, &ks);
++		DES_encrypt3(tin, &ks, &ks2, &ks);
+ 		/* fix 15/10/91 eay - thanks to keithr@sco.COM */
+ 		tout0=tin[0];
+ 		tout1=tin[1];
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
