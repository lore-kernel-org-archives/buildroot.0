Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE25606A31D
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 18:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pRJLEgJY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EIE8SoBq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D495961566;
	Wed,  9 Dec 2026 18:47:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kWf2wjd2CkKr; Wed,  9 Dec 2026 18:47:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F155F6160C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796842053;
	b=L0wTd9fzp5Op2VE/nEOCQhHApuYj2ypRDdZhfPib/rjb2lqJMG7iJ/r35UGAE43zCa4o
	 i+hcD2+KdF+qybDiU9+bUPmtSCZAnQZZP5eFMLwhW3iKkamA0/Jm36UWt0qkIyjjWcDRv
	 02nEaDtMdq9rV+nlrkMOE1i4Bsz9vhKFmUN1k6NhwALdOc1xrnmAPJ8xHLwpomkbXLulZ
	 1BqgBsE098IS7yVbpPkhZztNvkrdj4UVKBEAIjj4LvKQWaJDqzVQ2J2vzxXPNMGdSzknK
	 4SryWiy9UaBy4KjrIFuL97RR5ha+o4fChoizASLStRStRrO2zHTXWLqKeQ/mlz6U73g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842053;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=dX/Ng9cviDSPgdCofd1WrU5BpmetC87xgmMBMjS1dVI=;
	b=CoibMm0oRxVem7yyQGWR2MwL6ygvplZz4UXLSOvcn/U5iq0lWFfPtRQvE96B800NfT9y
	 CvqXPRuzWoiHASgJg8bAol5d40kGXrclTmvYbjpSEMcTm3FTD4AktVqX9wXwopLvoJ87r
	 BbdWjG/eowuJ3tPBXB0v5rLICejNRC0HCRTXaMbE4Z2D9Y4d2HBe80CSJmHo5S++wCgUD
	 q0FHuk8G6anIlXUVCLalxJrCIZG2gKBC8F51GvNlfRUhtypZ4GLZUNqLhkF28oK+keQ9v
	 GeOrjXqx1XwhR2KeyPYgnPiQyAi3HhLZOi7TQT05ESF3I7+Re+bzMj7c5OPxXCtQqjQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796842053;
	bh=dX/Ng9cviDSPgdCofd1WrU5BpmetC87xgmMBMjS1dVI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pRJLEgJYs0e4QlEnudbfiA258ikgE9PcIJLwMjX4NZpTV06Gbo5r1C45rFvuXFMPs
	 qffenU8Cxs9YGFc1PTCwPwA40I8gnzhhX0IGJmmjldYMeGT9i6Uu76HOun0LoVsD5W
	 SisrhtfaHhLaw6ZW/fTQ6J28SqkjeZd5DG5SnJlIz/n/OipSGKTdLQepUcIpMhaSAh
	 2Nu511GKY+6qA7yjeT60OUlB5whgL90KQmL9t4Yv1P5ELisscTB1rdEEF4yKSzi3MG
	 /BiBJvRwhMqVaF74fAhlemGLoI2Ac1jGMToEySQLFg4J0iGt+WrSYVnIqfkJyldFnQ
	 8zO0wyk5f63kQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F155F6160C;
	Wed,  9 Dec 2026 18:47:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A1B8B74C
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 92A3540731
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3Bvkv_ZF2rJl for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 18:47:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B39D740653
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.87
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.87;
 helo=smtpcmd0987.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=EIE8SoBq
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B39D740653
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:27 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bMhHxZK5G2DgZbMhIx8Xgm; Wed, 09 Dec 2026 19:47:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796842044; bh=TX2RGEnYRIN9lDN+n/3ajgXWqmIcLNk7mYrjMN+FrM0=;
 h=From:To:Subject:Date:MIME-Version;
 b=EIE8SoBqnd1Wyq3OMTj2yrrSHOvWwE+4JJmcgRSgwTYyAMCiZifjEs1cGy/UVQEhf
 siwijicpaH0sEEmIy8FKgOfwSvW6kSbRKJd9JkzmovezI/CKiUW3iNTZPj/ztmhSyb
 mvAmuqUSdISv5klTipwM3imE+6Q7cPejiXKWXtZHlhsQtG/3nwBwX8F/hFF2syR+zH
 gHXh9ynAxUK62ShPCeLYVp92XtBA4P8rx3uAL5tA+6SlPuA+xNMs42wKw6GjXEWM+f
 fD86x708rLYGSIJ0+ZKfwzmI1BnHW8TuSpvs+KAQSr4nz4hJVQGKsMS378Q7YNCG6M
 9tR14lMx0ED9A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Wed,  9 Dec 2026 19:47:18 +0100
Message-ID: <20261209184723.15908-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209184723.15908-1-giulio.benetti@benettiengineering.com>
References: <20261209184723.15908-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFQPEbtloSC5SnFW1WVQOaZ3u1CC9TyQwrl7bzY31FZyPfzjtFPTzIS1j+RDChDGrw8ttudzlqS+eyzVIs6UpgtmEwO8efx82ql5YwcTwy1u4onSc8CO
 0g+8jT5X4xdpWq/5Jh3m8zNbWAtZkqpwLnoASAzCTzTv+cI75ozCfA0Nos5eEgSNy+JRc+eue4SNsm95M15A2y2/jVUW8Bdt9eNgTrEBW3FLTpZLipwCYeno
 H4hYvUSr3WgoDYLrX0duKAV99EkHwho2PRjXlD9yt/gPF+eH6+2H2qnY90cbV8nP
Subject: [Buildroot] [PATCH 3/5] package/dahdi-linux: fix build with Linux
 >= 6.13 on x86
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

Since Linux 6.13 and commit 13b25489b6f8 ("kbuild: change working
directory to external module directory with M="), kbuild no longer
creates the vpmadt032 loader object from its .o_shipped binary blob,
so the build fails on x86:

make[4]: *** No rule to make target 'vpmadt032_loader/vpmadt032_x86_32.o', needed by 'dahdi_vpmadt032_loader.o'.  Stop.

Backport the upstream commit that adds an explicit rule for it.

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...ly-create-object-file-by-copying-bin.patch | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 package/dahdi-linux/0008-vpmadt032-Manually-create-object-file-by-copying-bin.patch

diff --git a/package/dahdi-linux/0008-vpmadt032-Manually-create-object-file-by-copying-bin.patch b/package/dahdi-linux/0008-vpmadt032-Manually-create-object-file-by-copying-bin.patch
new file mode 100644
index 0000000000..59fd7dcab6
--- /dev/null
+++ b/package/dahdi-linux/0008-vpmadt032-Manually-create-object-file-by-copying-bin.patch
@@ -0,0 +1,37 @@
+From 963833fb0d6c1a58d1957564fc3d7662f1cde674 Mon Sep 17 00:00:00 2001
+From: InterLinked1 <24227567+InterLinked1@users.noreply.github.com>
+Date: Sat, 22 Feb 2025 19:53:33 -0500
+Subject: [PATCH] vpmadt032: Manually create object file by copying binary
+ blob.
+
+Since kernel commit https://github.com/torvalds/linux/commit/13b25489b6f8bd73ed65f07928f7c27a481f1820,
+the architecture specific object files for vpmadt032_loader, e.g. vpmadt032_x86_64.o
+is no longer implicitly created from the shipped binary (also known as a binary blob),
+e.g. vpmadt032_x86_64.o_shipped. Although kbuild should be creating a copy for us,
+add an explicit rule to create the dependency as a workaround.
+
+Resolves: #78
+
+Upstream: https://github.com/asterisk/dahdi-linux/commit/f6fcc7e317010a59017ac56a3c3dd9a9e0a0e020
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ drivers/dahdi/Kbuild | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/drivers/dahdi/Kbuild b/drivers/dahdi/Kbuild
+index 9c9355a..7b13d2d 100644
+--- a/drivers/dahdi/Kbuild
++++ b/drivers/dahdi/Kbuild
+@@ -126,6 +126,12 @@ endif
+ 
+ dahdi_vpmadt032_loader-objs := vpmadt032_loader/dahdi_vpmadt032_loader.o 
+ 
++# Since kernel commit 13b25489b6f8bd73ed65f07928f7c27a481f1820,
++# the vpmadt032 object is no longer copied from the binary blob (.o_shipped)
++# by kernel kbuild for some reason. For now, do it manually:
++vpmadt032_loader/vpmadt032_%.o:
++	cp $@_shipped $@
++
+ ifneq ($(DAHDI_ARCH),)
+   ifneq ($(wildcard $(src)/vpmadt032_loader/vpmadt032_$(DAHDI_ARCH).o_shipped),)
+     $(shell touch $(KBUILD_EXTMOD)/vpmadt032_loader/.vpmadt032_$(DAHDI_ARCH).o.cmd)
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
