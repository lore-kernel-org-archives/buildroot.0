Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBE7606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 16:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RB5VemjG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=D3xk7TJo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 33BE8401B7;
	Sun,  6 Dec 2026 16:59:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4t-Mu4GGQd81; Sun,  6 Dec 2026 16:59:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2FAF0403FC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796576348;
	b=ZQ4eFhBISxXOzYKQTfSOe8bAKFliQh7cYq1ED/NJo/CfbfPz+brSjGfmO9ImCKcT+aQi
	 ENLqpaoML6O04/Hbhve+onlABAcN/tFG1nEoHa5Vytv/RX4RG9K6gUMfl9HkkNsGlCBKp
	 UNaRrBAwANbkyX5cLyWiMpPPGejvGzEKnxE57IkgjJ4CbnZm4e+6QBFMh8Jie4fNk9VIx
	 INSlmHyu7cskfsK1OKC/zwqzXGoo/s5yeQMoP81W3VTLrXWSRC1Xqy6f25Id0rDWKSeJ5
	 rDSE8GazQ1+hQwn45AwIeHGtUxU3OOQT/aPpARqqKPPC4lfTgZTKqEtjSEFKqo6wLAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796576348;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=QK6245px+O7uTGADVBHCLBacVYWNh0+fSgd5fRfubXo=;
	b=hxdBUszurzN4FJewdrVYokZajn1gwHZuCayEPJl21inC/tl6ZDKk4F9nilIea6/ZEZHZ
	 e+ZO00cRMeWt/hBTKJ2XrCvriCjZwcO8fdrAPNVwvKOgX2gWwEaMnKISvYT/bOnLSye4W
	 mbwUaHvOTRI6Oeac4iz5n0VThaiAm/8YqzHMACYeD9ooGdNPPxnYt0N1wgdoVwm1AeVPd
	 +jGVuAm1ELLjdsK9xy8ND0Keczxmh0Cd7ljm6A0Jb2mGdw/0PPA3dCOCo7HL+CQ2NIg9u
	 Rmv/hr44ADwk7Dnhs90croOg7hfOFzzYyBo9lN8IFchBWZ4Hm+FFZWeXGw8DckSPqNw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796576348;
	bh=QK6245px+O7uTGADVBHCLBacVYWNh0+fSgd5fRfubXo=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=RB5VemjGtm1J/gwjTZfk+SxCMxkizVSSDoQCpxRjhUH/U8LQPmEqvo5YFjl+pTjJf
	 kRAfBY8DsZsScF9R8Aia1zfRU0l6cBCiBkvqH03zjcMK7BI/aDt13qPmBpGLwhjfvD
	 hBy805Ka0REiAWoIya8ALrT5NMyadbng5ex4HyM9fzbI5wTIfZEyRj4txNStM4aGy6
	 khRibn3g1Ie8/5Qg3cDfSpCm+4JylcFzbk0blBOzGEeQ9JjhtaLvNdt0U3NZmO/4hz
	 u9WE/hoFCizUilfE889k/jzHOC2KCziDxD7qU4AYJi26+pwzq6MDMuCnph2y4oVZKi
	 a8JFA2AIo9hag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2FAF0403FC;
	Sun,  6 Dec 2026 16:59:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 258537AA
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 16:59:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1743180E81
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 16:59:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UioVmjgGfTQJ for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 16:59:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 96A6B80E5F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=D3xk7TJo
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 96A6B80E5F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 16:59:02 +0000 (UTC)
Received: from localhost.localdomain ([87.20.76.210])
 by Aruba SMTP with ESMTPSA
 id aFZjx1WOGuR3TaFZjxG4fY; Sun, 06 Dec 2026 17:58:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796576339; bh=kR7XvPb1TaqDE30EQ5/va+7RITGsNwcseLyy+jm7jv4=;
 h=From:To:Subject:Date:MIME-Version;
 b=D3xk7TJo0mMtrbpvTgGXUb1QpVHaJ9HiegcVqXp+I+6Ces9BwMIgSjs62uwk4ZIdm
 zd1eErvpdihNXUcrABrIrPwKZ9Fm5ans/IUT3mO14HGczWybydhPzhtQGWVFbpN92V
 VORPoGnHNL9oJCfhWhTB/Y4iKlUF9mNOTB0UGs9423NaQex9mtXzu5J9a+y0ItSG2k
 C1tfqQNEqKycTywxldZhEjyE2ziZOjgWC7ohxd7FcGcJJYvWvpOmFIsV8t77/8K1L8
 4JJdOb11vhVgoRc36h0N7981PAYDXshUjkFapmvC24QRTuYLpH+WhUqP5NYd4+5jnI
 mxIPRa+7jDZRw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Paul Elder <paul.elder@ideasonboard.com>,
 Marcus Hoffmann <buildroot@bubu1.eu>
Date: Sun,  6 Dec 2026 17:45:42 +0100
Message-ID: <20261206164548.1613416-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJ70uytVQRscoPx7VNDeywyWuPi/y0HkMoYqktSF6QBudmAuXBi7byC1JZ7evtnCAeHCN8BzT7CGZLQ8SG86/3W2iSoJUJtgSNOAVtDZnIQZHxUpBsC2
 N3Pazw2WHWpS7mTfAXs+hiDTCmGFwNZiSqPjVU3JJu9ZnI5ReKfzO6zko4af+9UC+cNpU4m5M5nxeCarTCrlWjtUHMU34eVDOPaD50JA/ZZLkiKZBT6AeABc
 hXxLYwILQAW++xEIEJDfFsQD2KQLeBGMwCWIatlcRl569JoMLO30SCGGvVr8K1mv/0T3KrCg7cHhiZAURfQsK8XMZ333wbN6Smr2Rztu6Vh2W9FlfDQzVT4X
 tPYQ7FRf
Subject: [Buildroot] [PATCH v2 1/2] package/raw2rgbpnm: fix build on 32-bit
 architectures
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

raw2rgbpnm enables the werror meson option by default, and on 32-bit
architectures, where long and unsigned int have the same size, the
comparisons between the long file_size and unsigned int values trigger
-Wsign-compare:

../raw2rgbpnm.c:173:36: error: comparison of integer expressions of different signedness: 'unsigned int' and 'long int' [-Werror=sign-compare]
../raw2rgbpnm.c:185:23: error: comparison of integer expressions of different signedness: 'long int' and 'unsigned int' [-Werror=sign-compare]

Add a patch, submitted upstream, that checks the file size against
UINT_MAX right after ftell() and stores it in an unsigned int, so that
all the comparisons are between unsigned values.

Fixes:
https://autobuild.buildroot.org/results/800/8008fbc421bee58be3e180b118710be2c0fe1f3a/
https://autobuild.buildroot.org/results/f1f/f1f070bc5ac72d8b0f2ed403273635b7459a9ae5/

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
V1->V2:
* fix the sign-compare warnings upstream and backport the patch instead
  of disabling -Werror, as suggested by Marcus Hoffmann

 ...compare-warnings-on-32-bit-platforms.patch | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 package/raw2rgbpnm/0001-Fix-sign-compare-warnings-on-32-bit-platforms.patch

diff --git a/package/raw2rgbpnm/0001-Fix-sign-compare-warnings-on-32-bit-platforms.patch b/package/raw2rgbpnm/0001-Fix-sign-compare-warnings-on-32-bit-platforms.patch
new file mode 100644
index 0000000000..3cf05456d4
--- /dev/null
+++ b/package/raw2rgbpnm/0001-Fix-sign-compare-warnings-on-32-bit-platforms.patch
@@ -0,0 +1,58 @@
+From 2a0acfeac7df4f0e4d19ef8f852b2bba20f84efb Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Sun, 6 Dec 2026 17:42:21 +0100
+Subject: [PATCH] Fix sign-compare warnings on 32-bit platforms
+
+On 32-bit platforms long and unsigned int have the same size, so
+comparing the long file_size with an unsigned int value triggers
+-Wsign-compare, which breaks the build as werror is enabled by default:
+
+raw2rgbpnm.c:173:36: error: comparison of integer expressions of different signedness: 'unsigned int' and 'long int' [-Werror=sign-compare]
+raw2rgbpnm.c:185:23: error: comparison of integer expressions of different signedness: 'long int' and 'unsigned int' [-Werror=sign-compare]
+
+Check the value returned by ftell() against UINT_MAX right after
+getting it, and store it in an unsigned int variable, so that the later
+comparisons are between unsigned values and the casts can be dropped.
+
+Assisted-By: Claude Opus 5.5
+Upstream: https://lore.kernel.org/linux-media/20261206164303.1570127-1-giulio.benetti@benettiengineering.com/
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ raw2rgbpnm.c | 13 +++++++------
+ 1 file changed, 7 insertions(+), 6 deletions(-)
+
+diff --git a/raw2rgbpnm.c b/raw2rgbpnm.c
+index 0c71be3..fcff6a0 100644
+--- a/raw2rgbpnm.c
++++ b/raw2rgbpnm.c
+@@ -159,8 +159,11 @@ static unsigned char *read_raw_data(char *filename, unsigned int *width,
+ 	if (!f) error("fopen failed");
+ 	int r = fseek(f, 0, SEEK_END);
+ 	if (r!=0) error("fseek");
+-	long file_size = ftell(f);
+-	if (file_size==-1) error("ftell");
++	long size = ftell(f);
++	if (size==-1) error("ftell");
++	if ((unsigned long)size > UINT_MAX)
++		error("too large file");
++	unsigned int file_size = size;
+ 	r = fseek(f, 0, SEEK_SET);
+ 	if (r!=0) error("fseek");
+ 
+@@ -182,11 +185,9 @@ static unsigned char *read_raw_data(char *filename, unsigned int *width,
+ 	if (!line_length || UINT_MAX / line_length < *height ||
+ 	    line_length < *width * bpp / 8)
+ 		error("stride %u is bad", line_length);
+-	if (file_size > UINT_MAX)
+-		error("too large file");
+-	if ((unsigned int)file_size < line_length * *height)
++	if (file_size < line_length * *height)
+ 		error("out of input data");
+-	if ((unsigned int)file_size > line_length * *height)
++	if (file_size > line_length * *height)
+ 		printf("warning: too large image file\n");
+ 	if (file_size % *height == 0) {
+ 		padding = file_size / *height - line_length;
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
