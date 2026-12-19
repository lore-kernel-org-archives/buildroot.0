Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298F6606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=enFEqzJu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QuVKG8lg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F3DD6411E5;
	Sat, 19 Dec 2026 10:28:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eLhTW-8x-jcW; Sat, 19 Dec 2026 10:28:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E8FEA41229
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797676121;
	b=rKWJqxjL+L6OQ9nPKwbpkrHFcdc4b40qtEPw6uC8YUizAWHgaB+joEDwm/6376NScqbf
	 IBCv6ODcBeGHSekTthZ6/qgDXM5KD3zemGqKjChGKsSvmAjEHvfh995BZx1fyjdirw5sa
	 ga1XRRn3k2XzrQb7g53q6a9cQWeW0L3j9DZsA4U30MvCKtqV145P2IOCkeSzM79oXxUY1
	 X/6Lo7HjroC83pFeNhw0zalLUcyWi5taEy5rKY+UWmk/Hrqn9h9638WOwIzLl6Y5X8jvH
	 qcufF4N5TeIlPLbTta/bvsomgrw0xBtdHVynb1B1OxLMxSE6hUm8ZZvu0tW+bm/+B9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797676121;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=gBe8JZzCK1mnS4zz90CQ8irGGLpmTjWP5i7nC7AKg8E=;
	b=gZl60FLmVj4V4PL6bX6XtT9t7o97SU+TBcYrFLFdgLPlW8/2b8D+ZtrSutGJFtoefaeV
	 EtDOjapAUTzNJRJfSw01yTTimMCpWN3b8DxH7Y0PGJbaztXevI5wOogj2u2JxPqcFwNrx
	 bsFLmFjkOn4WcprFZwSKoSZTvTbLnZAXsQa02GjdY7z6kWG9Mc3qOzBzSTSegwsy13b5N
	 9QDz1nt5kwrcAQJUrK2ftCbwW+WM2Rq1ZFgHCYjItenfExFdRR9r05U2GLpCpnEnZwk46
	 9Tzm/2EjtcCHNWsABYaiJoPN1v/97/1jSki/UA2FgD2jXfAsI9ayVT8Kk2pFt2zcOlg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QuVKG8lg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797676121;
	bh=gBe8JZzCK1mnS4zz90CQ8irGGLpmTjWP5i7nC7AKg8E=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=enFEqzJuiPSe3s8FwKwiY2bxENF63JI0QFXWReSitPJG4p9rAuDiznKwtpi4fmhsw
	 iwmdb2puQ8wC3wk2SrvqWVY6kCrRWaSlD8YclddN7cFyjly+t9Ay3NtLs3pI2bpZLr
	 6p7zIDEUdadIojPoBUcSxD/jBV/6vRaKPwC5LD8azktQep+0fYnlPqEJM6E2BUbhPJ
	 /G0vb4WKzOj78usmi0OH0q5IeOO8mIAopOCdm0t4CTOSncECMkOq49djyRDhvWorfj
	 D+dwB4xrG7UFowGUcMHqZAy7UOpQI5iM43z8senuhSPM7reWzKzkLh6r/RrzVeBfsO
	 G+VsA3b6b0KFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E8FEA41229;
	Sat, 19 Dec 2026 10:28:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id F1292E4E
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E296540CCA
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ul4sO7PCqWYA for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:28:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 55A1740BDB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=QuVKG8lg
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 55A1740BDB
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:18 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erffxsgFAW4WderflxMsea; Sat, 19 Dec 2026 11:28:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797676098; bh=BQ/toQS79TKCdZewCxvjFM4A+RfTHFWxv+3Ygb73xBg=;
 h=From:To:Subject:Date:MIME-Version;
 b=QuVKG8lg9AfYN1sQNLujzwPXO8nNvEm9I+p8fquGS4E9KimnBs5Po7kVbV/8HH02h
 nJVmoStd4Eo3GudvDH18ZfI0l3R5P5VHdrmePNCKuI2ytxsviL4rqvrNDydJRclxDB
 kRV/HSKhc94bWmqZHGDJwqs6ChM4UC+KL3spoC+fgjbwvr4vRPEcb/OtFUZxPlLTHM
 Gvi2J5b+VprwhjrnUZwmrDnV7R3THKqmZ2eaInKwuf5x5m8jn9WBKO87TQeg7NeZON
 qsvewz72PjvSDSL/QagOloZi2olMIn++9jYSFfsITJkDCqYwygPMwGz1fH50FLnIrW
 mP+DcTPOVaatA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Jorik Devreese <jorik.devreese@barco.com>,
 Thomas Devoogdt <thomas@devoogdt.com>
Date: Sat, 19 Dec 2026 11:28:03 +0100
Message-ID: <9158e588e06b432c7e22d45b4bff292cdd8c796e.1797676041.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
References: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBL2DtrBVPs6su9CnI5sJR7Ay8DbmOV4Vo0fgFH4E3dZoh2CzxMtWX0TlfWJwGCwnrAs7EEd8MJuwVV4TwqifKgsz4/AJjhWOa6XUXk9+wJ3SMOTL+NY
 PjlUAUIbq5kXxuOkKbub0+dVW22yDQsKoqugu9css4GnddOwY7ZKwPgHksvY3OoeBCgzNyfNR6ShZ/zPW084Ygnsgybpj5jQsb6YcIx87sKZIDy6X1KvZVYr
 3xqrd507AYmqjQ/usql5dbvbzjFAoUQGMpANKnQKKCb3HTR7EG4ADqNjljKM920w
Subject: [Buildroot] [PATCH 13/15] package/sema-linux: fix data corruption
 in the secure nvmem driver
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

When a write to region 3 is made of more than one chunk and the last one
is smaller than 16 bytes, the driver fills it with the beginning of the
data instead of its end. For example, writing 33 bytes stores the wrong
last byte.

Add a patch to copy the last chunk from the right position.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...vmem-sec-fix-the-last-chunk-of-a-wri.patch | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 package/sema-linux/0003-driver-adl-bmc-nvmem-sec-fix-the-last-chunk-of-a-wri.patch

diff --git a/package/sema-linux/0003-driver-adl-bmc-nvmem-sec-fix-the-last-chunk-of-a-wri.patch b/package/sema-linux/0003-driver-adl-bmc-nvmem-sec-fix-the-last-chunk-of-a-wri.patch
new file mode 100644
index 0000000000..e5fb53e35c
--- /dev/null
+++ b/package/sema-linux/0003-driver-adl-bmc-nvmem-sec-fix-the-last-chunk-of-a-wri.patch
@@ -0,0 +1,33 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Sat, 19 Dec 2026 00:43:00 +0100
+Subject: [PATCH] driver: adl-bmc-nvmem-sec: fix the last chunk of a write
+
+In region 3, when the last chunk of a write is smaller than 16 bytes, it's
+copied to a temporary buffer, but always from the beginning of the data.
+So when the write is made of more than one chunk, the wrong bytes are
+written to the device. Add the offset of the chunk, as it's already done
+for all the other writes.
+
+Upstream: not submitted yet
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ driver/adl-bmc-nvmem-sec.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/driver/adl-bmc-nvmem-sec.c b/driver/adl-bmc-nvmem-sec.c
+index bfac6ec..f1e0410 100755
+--- a/driver/adl-bmc-nvmem-sec.c
++++ b/driver/adl-bmc-nvmem-sec.c
+@@ -263,7 +263,7 @@ static int adl_bmc_nvmem_write(void *context, unsigned int offset, void *val, si
+ 				if(size < 16)
+ 				{
+ 					u8 data[20] = {0};
+-					memcpy(data, val, size);
++					memcpy(data, (char*)val + i, size);
+ 					ret = WriteODMMem(region, offset + i, data, 16);
+ 				}
+ 				else
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
