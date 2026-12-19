Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9F6606A331
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NhpwG9vf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NjtJro+2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A4A740C3C;
	Sat, 19 Dec 2026 10:28:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eF_bDRRKtbmR; Sat, 19 Dec 2026 10:28:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4F67A40CCF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797676104;
	b=qhSKwhJQPUpgKdrj53BO6Kwsh1IkzAMCkMa36ArzF0mYOd9R/Cxt53z0Y0ScLqQQqQc/
	 9URXKwWcqoolrSQWeNB665ETzgA2VrW3C+Qd91MZ9jRHjFTXjftnfL/xb2zu5cZJuyINZ
	 DP6Edk5dPE4tWUgUz/YPWR+3aMcHAKuGFOWutu5nmb6HzSv3AeEuofq3UZBPgqE988x/b
	 Avsug6M3wpm3MclNCY1QtTwfF2z6wkwrdXZbud9miUve9DXCusFGi+vUmJS3a4HUmspqZ
	 lEz+z9S27kK3GI+rXGXMc9nFf1OcT5L4pNw5q2ujTRCXJbZiRTq4mGd+VjI9UoR3PVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797676104;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=yOC3oCcN3qavDO0rd80VN2nUPUOdNgf9KYXz5ogArqI=;
	b=ftVFkDNJkXCRoIqe3vKcM029rV9jdwePjUzX1FfEpLkw+HeRECUjj85DSoMZXb6mjxhC
	 lBAsxrk9xMST7UwgoPAZHObPBMt8Sgdn2bkzyGcmUnfty2qHC3ANe4xswtoVi8ah5qLh3
	 JLNMzaQVtijILxauFxT/vlPQOgYXkgOFd5Iz2hgteyVhKJS+0J0PYEsDPaVXUoSmn+ZB0
	 5s/0lqO58swttrIof/3/vfk8aZQZx2XSsgK5pGnzd1SRnHC7mcli/2piDq30JcpYKYnc3
	 spxghRAge1c1WMoXv3T02RNqOGVjCoXZAUVoq+LfeWy+iHsU84bx4iB1eHSlrz0BL4w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797676104;
	bh=yOC3oCcN3qavDO0rd80VN2nUPUOdNgf9KYXz5ogArqI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NhpwG9vfAAFKAX21zSdte0NUYM2DDU3pKaKuqpMvQb6/Bmq8ig6/XV1WkEIKSr9Ul
	 yiUNF/GJO/lSVXKXluQv7w0L1YwWlII/3j8IPibbNaoSrJH5L7SPaKq6VFwyS0vFxI
	 riBowrn5sz0IZKdgOc9u48oO0EIs8F1K5fnQeLdUzQ4moI7Rnvi6RAR7dO/D7qxoe2
	 0HBaNeH+2BEe7PluoDA8jwWdBof4Np9losjs7DfiVOEE2dDXQa1WlkH57flh9Zqq6W
	 1MWGlMcqO2RkCXikQXEdY/5qJpIsgHjQpcpRto1hC20TcfVolo1ss1IzgmObwxSJ7g
	 hlS/PC4+KBe5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4F67A40CCF;
	Sat, 19 Dec 2026 10:28:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id F0860E4E
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EE04A6066C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PVd7tw0o_X_O for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:28:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F12C56065D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=NjtJro+2
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F12C56065D
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:16 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erffxsgFAW4WderfixMscs; Sat, 19 Dec 2026 11:28:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797676094; bh=cqBVcoqgtPqdnjXhuAq9cyyEn4R+k4WWwrmrA9AaYbI=;
 h=From:To:Subject:Date:MIME-Version;
 b=NjtJro+2yqSxj3XKiTSbCDI9rH28KYACnU1hys0CTMWBw6H2X18rWJ0PiItyyiRE8
 QbID2D/NPCaceCKrlwbEXNYyqOYIv6YrjNFxSEPAsYk3323i9g5Fr+JNy8Js4KF6R8
 bWkZ1ZikazAE5Hujp56/zirO8YpiNRUxVhwMHyynz8BVQAvReAoODQNWXLTkfxns33
 NEcvqbAWyqSBho8tLIvzij+VnPijS5FEPr6KYYeI8ew1HoJARkiJQS48NlGta06trB
 Otqd3KbZUFzA6+rNkA7F3IvMBHytG1Hi99Ydh3haTcsrhDyGcumnc1GO+20yvlEkhI
 0DTSppxW/w3rw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Joseph Kogut <joseph.kogut@gmail.com>
Date: Sat, 19 Dec 2026 11:27:56 +0100
Message-ID: <4f1c0e9689dd98b56f59d8380f850898ff9a311a.1797676041.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
References: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAYucL2SaYstdso2NA0LhPcGG7GdZNmBblP1y+xGeKeaL0niWlElCBofWXtB+i+vnKkA5lTcNb9V6mZyZQLVLSuengEBfGpqqYe5q1t1M/iweW14Qe1i
 kudrBmW4GCp4dtteyTm3X6wWAAYdUkhVNMfjnORP0JEmGR8io7dkZPZJxZBDp6w3+23UTWFd1NNS+/1/pbddAkPnXLzTGQ1tkBVgNK0d603eo2dGKTRqNEx8
 SzfnIzWArhrUfIAs6swHYlPOu07C1s899mJ2klmLPZQ=
Subject: [Buildroot] [PATCH 06/15] package/llama-cpp: fix build without tools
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The unified llama binary is built by default, but it needs libraries
that are only built with the tools, so without them the build fails:

app/llama.cpp:1:10: fatal error: build-info.h: No such file or directory

Build it only when BR2_PACKAGE_LLAMA_CPP_TOOLS is enabled.

Fixes:
https://autobuild.buildroot.org/results/176/1760eb85232f59243694663fefdc16b1efa584f3/

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/llama-cpp/llama-cpp.mk | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/package/llama-cpp/llama-cpp.mk b/package/llama-cpp/llama-cpp.mk
index 8044ca05b9..3dfc82813d 100644
--- a/package/llama-cpp/llama-cpp.mk
+++ b/package/llama-cpp/llama-cpp.mk
@@ -43,10 +43,12 @@ endif
 
 ifeq ($(BR2_PACKAGE_LLAMA_CPP_TOOLS),y)
 LLAMA_CPP_CONF_OPTS += \
+	-DLLAMA_BUILD_APP=ON \
 	-DLLAMA_BUILD_SERVER=ON \
 	-DLLAMA_BUILD_TOOLS=ON
 else
 LLAMA_CPP_CONF_OPTS += \
+	-DLLAMA_BUILD_APP=OFF \
 	-DLLAMA_BUILD_SERVER=OFF \
 	-DLLAMA_BUILD_TOOLS=OFF
 endif
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
