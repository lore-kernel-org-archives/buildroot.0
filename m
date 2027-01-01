Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12BDA606A6A7
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MoZ5UuuW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E4CB280C47;
	Fri,  1 Jan 2027 18:13:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ljt8Dc5y-DCZ; Fri,  1 Jan 2027 18:13:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DAE8D80C17
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798827182;
	b=oY85zOkLeFkdPxf5D3q0oAtwV2K7h/ikl/w1YzI5KJ5S0J1ed83JAD15sLzbVw7UW98P
	 G0dXRh7I+x6nJb/9Rbm6j/UGVIFc9MjI0UDgj2Fg36XU4dvhvkQRqYqmkDqvUuV7k9OQG
	 x9irE8dhyXcsrvaHChmFlJpuQfm1pOPpjflvZw/cclOsyGzTXO8j15LGTBXyUKQK/Je1J
	 DaHi/guZkPrts25dxC87JSoVvTKvP49ne201LWDfFPepAV1T3JYFGYTlPmFjdNPSPd5WX
	 tUpPGydA4XxHHtm3u0feZU1R3Do5No+sp+ie4kBMWNCY8E+HAb1ASCVIo9znoCJ6t3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827182;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=WFkqnOWYPkABHv41bfDGJGhDR3WEquq8swlVJXCRleA=;
	b=K3TQxtLHrH7kdhJG7r/lOpxmshoTFLbfbqIiymPjBB1dRMHXD4yKGpxzR8Rz/lN+vmWD
	 tdTu09bo1mfsKQgW/9p9kYX/BzDh+9wQasXyUdCR3N7orgNdbXVEOcCyrpm0h+ehq7IOI
	 qpjByNSdIf5rkzoEI14RZ30KRyq57LAcdcW5mADYu8QZ0tS/bZGhZXW/7F5eLoXrUtEMN
	 eehiuaTeSY7lq4570kKBraaw/M8r+UyrfF4kqUbaBFiD3oFY4E0RgW8930NNS/n0KYcBW
	 v7VzaFao8p5WRh8D4ncOlMTSlyER20kYkl/FIZFu991CrT4im/PrP4Wjpm6xa3oIKuQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798827181;
	bh=WFkqnOWYPkABHv41bfDGJGhDR3WEquq8swlVJXCRleA=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=MoZ5UuuWjOPCtm6946+oI2t2iSzZwkt9LxswPz5Ot1pQF+GZSoxfEz2as2cP7ZCZ/
	 Juu1n5XbEumP3cLs/8N97e3kIbdBVGDO/Jh0Ympxkxo+YLYbTNGYZy6HY9Rd0qsWyR
	 54+Qnsrf9HRaNtMxZxE2exvXxwxfQQcgVTqZB2DmtSxqejW/T5+rlTr8r4c0qx/afT
	 0b9REN4axEIch74grdNn34/ohosgC2X6dYeNE+bL0S1zC5jboQHrEuAWnQosWSbgIS
	 yClZCnlXEionvoOSSnUsmL9asi3PI+t4DJSYRJilOnawPefsnKk9B2Ky9BbIVOK+/2
	 phrwIKQV3Uzmg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DAE8D80C17;
	Fri,  1 Jan 2027 18:13:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 957DBD7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:13:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 86E1740177
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:13:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SaT-QR6QE89v for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:12:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 869E540076
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 869E540076
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:12:57 +0000 (UTC)
Received: from home.juju.sh (unknown
 [IPv6:2a01:e0a:1065:2100:52d9:65fe:2df3:c492])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPSA id 23AD060129;
 Fri,  1 Jan 2027 19:12:52 +0100 (CET)
To: buildroot@buildroot.org
Cc: Romain Naour <romain.naour@gmail.com>,
	Julien Olivain <ju.o@free.fr>
Date: Fri,  1 Jan 2027 19:12:43 +0100
Message-ID: <20270101181243.3060408-1-ju.o@free.fr>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/qemu: bump to version 11.2.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For change log, see:
https://wiki.qemu.org/ChangeLog/11.2

Signed-off-by: Julien Olivain <ju.o@free.fr>
---
Patch tested in:
https://gitlab.com/jolivain/buildroot/-/pipelines/3271576536
---
 package/qemu/qemu.hash | 2 +-
 package/qemu/qemu.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/qemu/qemu.hash b/package/qemu/qemu.hash
index f418c3f488..8b866064ea 100644
--- a/package/qemu/qemu.hash
+++ b/package/qemu/qemu.hash
@@ -1,4 +1,4 @@
 # Locally computed, tarball verified with GPG signature
-sha256  5a8289c7940dc77d3873c81a6c29ba3afe1446fc9d36e77fa1658cdbecb84b22  qemu-11.1.3.tar.xz
+sha256  baae6eac4a6dbeffaff194e23f0fe7f72514480071bb2d0f0e9b70c3b4aaded5  qemu-11.2.0.tar.xz
 sha256  dd3ce02338c3a48abb6ba59b48809f7108a8bd242cb0cc8be90daafa30707c28  COPYING
 sha256  31c90ce76b6f5aab90a205851e71d5c27e31c0aa3d7017a4383b98a6fe3f1faa  COPYING.LIB
diff --git a/package/qemu/qemu.mk b/package/qemu/qemu.mk
index c15d4f22fd..cb3412efb2 100644
--- a/package/qemu/qemu.mk
+++ b/package/qemu/qemu.mk
@@ -6,7 +6,7 @@
 
 # When updating the version, check whether the list of supported targets
 # needs to be updated.
-QEMU_VERSION = 11.1.3
+QEMU_VERSION = 11.2.0
 QEMU_SOURCE = qemu-$(QEMU_VERSION).tar.xz
 QEMU_SITE = https://download.qemu.org
 QEMU_SELINUX_MODULES = qemu virt
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
