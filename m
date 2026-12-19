Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79DE606A332
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 12:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BJBCFlqy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=MA9rpQZv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A0E6540D5B;
	Sat, 19 Dec 2026 12:41:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id huyiLvoZjE3B; Sat, 19 Dec 2026 12:41:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 655CF40D6E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797684093;
	b=sMYqsuSctahS+znS0hEDBFXaiUsOayIqmZ0nj6ZwfiscdLQD0e7OtF1i/1gQzvO2by9j
	 fCkUqw2+zi7DSebwrx1j0chlUCdfeuIMYevQAiMFluxka6SEOEEs0wZaUjKc7dzlGe1rq
	 mtDV9BBnIT8dheb3Qhrf9Q5VRHXR7yw+p8+rq1Oz7lInYoGBWE0MO9CRLZhqsV8XSR53W
	 A1ypUvR86Ecml+z4XFxhVTRNMXNbFeXYQtENxn9fKaO8rot/AxLCmfmI7s9NNN+VbEzbO
	 z/HZeq/DqA9nI8Ig5rbFkHbP6UvaLyL+5Mi8jWGXHMrjScoRJKVOpvCl638TByTUSAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797684093;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=snevsbj+gvmhbxBvIP5RVzqAj37wV1cEhUMSu6l8vsg=;
	b=Gp5DfF1/ambCoJ4cRPCkEkYECcfceCpFSFyYUtydY/2611badmkPvqUIJbNcO1zOAGQ2
	 9XZnUtPbScORPOgKpJz9IL15Xgez0QYef54iiyND50vmwSkUfdXJdxxK1vqgfL+2b1Of8
	 yAnFvAVsgqW2bYX2ZWBANBSzChqBFF7LSdZWo/CGVn7SIJd+LR227xBFOvnubSV7pV6Y+
	 AF5a31D08LFVy8tqTqfMNNuQXzDyX91VTmvg5tsdYj1kWFHfRQ4g1lZk/CFt8WxJalmRz
	 IC+/CQgi6hlDMOfSIzxRoaxVq7VQLMWwPufQUjE/az4fZSnEFWEo6gzwC7SQLmWC+0A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797684093;
	bh=snevsbj+gvmhbxBvIP5RVzqAj37wV1cEhUMSu6l8vsg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=BJBCFlqyGms7Gwyk/Q+6r0dOuoHe+Lb1rhZozOMpGFKwSGzClfNwWRUGr+bvOa8ac
	 vAR1FM0otDgosSNtrnkhjdz/hJvDO9KCbuUYv+PtGF+vLzSB3kRoMj6rag0dErRq0F
	 V4wperJT9i3u35tpmuPGX6gTZ2dswyHxocv2rfclNKWCHUhV6it13a7oTjWBM1Und3
	 TY1G66LO5HQIZ0PH0TU1sRatQ+/v6Qoq/4sest8qlKvFapOZfW6cogCjw+Rk/hRCDR
	 LnWVa0CiKzwqAe3mpxTOSSNm1Efq86rOSwRwGh6dfO72tRkJc6YB6U8sRS2CdV2LEi
	 /qIr9M4V2YFDA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 655CF40D6E;
	Sat, 19 Dec 2026 12:41:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C87BD3499
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:41:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B9F8860657
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:41:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9ZdGcqB01NH9 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 12:41:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 78F8160664
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=MA9rpQZv
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 78F8160664
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:41:24 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id etkYxtryXW4WdetkYxNSp4; Sat, 19 Dec 2026 13:41:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797684082; bh=NIc5qRibvKxKT0hdIzdDXT0A3M8BqZ/yVrLBp9G7iOw=;
 h=From:To:Subject:Date:MIME-Version;
 b=MA9rpQZv2/X6nQs7Z2MWoZkkkkhAVHL2aWV8XbLyVyII8+JIBG73koXe67CuLBF2g
 V7OguAQ8KVvNWyugxlA4Z11pImIUvnnqzTtVfhzhz3Fi4BzhsJiKYsh80wxkucaIu/
 KqAQ88/+bC10RB2ql6z9bCJ1EZQ62Q70BqDizY5KqQWlYT8eWsH3iACzowhz1B5cte
 IzF/aqiLRfwrjwwDLF7lUPDiqD5WiKx6Awcav+qVpDfwDhDL01GTw/n7jp+UqyJ4aY
 Wn0Rmk0VuOGNlYbTrhkaIM2cS2kK1pqdrPXyQyTCK0AQpdKrfv3oD70/RMSdlgJovR
 TE9lAYpPb92HQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Jorik Devreese <jorik.devreese@barco.com>,
 Thomas Devoogdt <thomas@devoogdt.com>
Date: Sat, 19 Dec 2026 13:41:16 +0100
Message-ID: <cover.1797684039.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHe1DUCmFi+1i5ZX6W2opxGV0EaDB/jmQruXypdMlvTd/kJCoZ4CwXX0gaNDQBYwwr/gta19bDwou6Z6/SMrKRNXFG0jaLK5voGrQWoYFMJI4HNdb9Q1
 yG3KjjVkWKxYtyFI5og21kSPUdbmF7aKEXTnqJipugwPQjXG34uTXuxXvLc1mjbITQLkjujD4fv1mTkD6owTkGcAiB2mUFEWCyNJjYN+Tfqkd1Sa1AmotEbS
 LSCBIv6AMVt2HDHHBGo2VB6T5SsnerRZXI+K+PFxbq+lmd1VVLQ4zP2iAvAHlaOX
Subject: [Buildroot] [PATCH v2 0/4] package/sema-linux: build fixes and
 nvmem driver fix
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series replaces patches 10 to 13 of:
https://patchwork.buildroot.org/project/buildroot/list/?series=2676

Please don't apply patches 10/15 and 13/15 from there. They add package
patches for a file with CRLF line endings, which got lost on the way to
Patchwork, so those package patches don't apply to the sema-linux source.
The other patches of that series are not affected and can be applied
independently of this one.

In this version the file is converted to LF line endings before patching,
so the package patches don't contain CRLF any more.

Build tested on x86_64 with Linux 7.3.9 and on i686 with Linux 6.12.115.

Changes v1 -> v2:
- patches 1 and 4: convert the patched file to LF line endings and
  refresh the package patches
- patches 2 and 3: no changes

Giulio Benetti (4):
  package/sema-linux: fix build with Linux >= 7.2
  package/sema-linux: fix build on 32-bit architectures
  package/sema-linux: enable the MFD core in the kernel
  package/sema-linux: fix data corruption in the secure nvmem driver

 ...vmem-sec-replace-strncpy-with-memcpy.patch | 34 +++++++++
 ...use-div_u64-for-the-64-bit-divisions.patch | 74 +++++++++++++++++++
 ...vmem-sec-fix-the-last-chunk-of-a-wri.patch | 33 +++++++++
 package/sema-linux/sema-linux.mk              | 10 +++
 4 files changed, 151 insertions(+)
 create mode 100644 package/sema-linux/0001-driver-adl-bmc-nvmem-sec-replace-strncpy-with-memcpy.patch
 create mode 100644 package/sema-linux/0002-driver-use-div_u64-for-the-64-bit-divisions.patch
 create mode 100644 package/sema-linux/0003-driver-adl-bmc-nvmem-sec-fix-the-last-chunk-of-a-wri.patch

-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
