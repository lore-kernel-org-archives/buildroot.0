Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78793606A337
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nVJD37Fn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=VKiBNF1b
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5533D60B4F;
	Wed, 23 Dec 2026 11:18:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LM5SixwMDTx9; Wed, 23 Dec 2026 11:18:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3B3C760B49
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024686;
	b=I52Wu9gaRoavGcdhwygKod3HLIhCc5ljwCC6yoffN9PyUTx15rOlJs4TLalNi60N9vSW
	 l4FWk1VUfc+aQU+1FcgkF0bxYLFT0tEIo2pjcu3xisEVzrYmZkR3yF+H5e+VUUBPWXXiR
	 SCjqGn/kkfyTX5V6QKC2EWsKWa66nIAhEYiLpgmaAq2qJgMTVbFw2GXq2veads8bJBFMr
	 +toTjCb33Do10NbYKA/kIOwP+h/Ept/NjRexcsRDy4DQh6fxMYueK5E3maGnUZXG7v3TM
	 FhG3i9RTqsM8xyXi8tLu781Q05wWwvqoqibtpV0V+JTY8FnVvRm2UoBQns88Bf3ys3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024686;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=cEv2W7pVwMZ1jlXSDZa72gU2lHVxx/tnZVSwBUjK65I=;
	b=ma40tfskEI27MFKypOMsMPKJBDI6kNWX0Xxh/cWhKEHGE2Wg8nA9wakf1JF1gVtJTy/3
	 lPOLk+4+fv/5auDi/eYBDgUty3EILDwbHZnRyTDcElrdBWTTAZ7lrF1Ye65c3w7gLIbux
	 CilXXF9sdEiTyrtL5t0VPoCZN6Xk/2yRaPDV7HXdOl43oGhNwBfbqyiXIlN7q5LmtJSH9
	 31UhVzdJlPHhCECnL0IkOcxGROm7yw63c0mZfiTKAMxbnGzuTOaLzbNAwa6uYpMHMufmO
	 5jJh4sZK9DDwOCQz+tKxqG564pKbUXwMupoXW0ymrg1mkRReopGUdbUvO5YlY1ga3YA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024686;
	bh=cEv2W7pVwMZ1jlXSDZa72gU2lHVxx/tnZVSwBUjK65I=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nVJD37FnNoFS4Gm5a2K8ptvIyRMWWvyiUxGxrdAwwVHDeFX5/4148er5Zq56CzCKv
	 2BFqaN176vLJvY/Qwje4GaS/CpDIqE4QB7ArsbuVLEgUiIwKMIgKytWhv/yTZxnAJl
	 tW0UwTCda7Db2lxY4uwiwt2jCzfViEM0v6GlrvCHhq0Gf2xxYf0ez4Ti7gokjj1u/l
	 fKp6bw0ZdnnReUV1XSV2/iur+pKN/E+F2M3GuVaWp90ky4t7QzHqqSY2VrJGSoeKOS
	 rXV3chkrmeiehWKmX36yWiLCVmAd4HyRb/cESSRpTed7bMvA578+dt4XhC9dFbFIbu
	 ErAInguaRp1ZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3B3C760B49;
	Wed, 23 Dec 2026 11:18:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D6EE875
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C9036401B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f6vn2kfSxRKS for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:18:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 871BC40120
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=VKiBNF1b
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 871BC40120
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:01 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKM1xTesiV5J9gKM5xEgmN; Wed, 23 Dec 2026 12:18:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024681; bh=96mdKCj5l2JIjHb8Rx/rkwJO5aiREBdCunTzSqPOMIM=;
 h=From:To:Subject:Date:MIME-Version;
 b=VKiBNF1be7fT3T0pHZWhZEuPvq9qsfCiCXaByLmgO/wiYA2HJ7bTgwGXU8hrYzcmx
 vuHkPG3LgkdW90Ss2FRlN/jq/dJJabR0Wn1/S1/VMUoalM2exZ6gpAPfFvavGV0Lfa
 LiXvaDyYDuORhXZDH3f3Ja1dGN2amFpJmUS5nlwtWZkjHqvWSnrnUdmjrTx14Ir4o7
 J7YmSevKA48+fZj45xLRt/RbEICZEW/Mt/eE0Q1vklmz0TD9GawjgvDgZoIaa9JJYl
 aGfsJGxC0U4gPgpyMcrEaVYYO3Qqe0T0F3/Mfi7XYn61MU4Q8MtT0ae9G8To0gjuXg
 pTtR2RFNjTDaQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Jorik Devreese <jorik.devreese@barco.com>,
 Thomas Devoogdt <thomas@devoogdt.com>
Date: Wed, 23 Dec 2026 12:17:49 +0100
Message-ID: <de4ab9ba346baaf83a8a5ec7804a6e4bf8a16713.1798024579.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
References: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNjrm/il6uh0uAP62A3ykG9p2ZdoNyzLB827ZZKGB3bXBS36NF7/bHq4OO/4VlgMzqWV5Rh2hG1lY6CJ+2b3PH+r9YwRDF+zWHugfySPVBeCIUcGr+yY
 7Q35Ju/ewH2aeVXmw2g5jFBT9t/NckTyz8o7lTJu/1EsoKzg5M8GbzB1NkRSI7Cws3yRb5qAb4wJjMM1EM4Tqq0K4XCsYE7r07jpr6kpjXKb87eU0V8FdbUm
 UJvxphPaBimKbpJIIqgETg+SRXNkY+iP9XDjxZQsm5l812IupZZ7lKK2OJtG++uX
Subject: [Buildroot] [PATCH v2 4/9] package/sema-linux: fix build with Linux
 >= 7.2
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

Linux commit 079a028d6327 ("string: Remove strncpy() from the kernel")
removed strncpy(), so the build fails:

driver/adl-bmc-nvmem-sec.c:266:41: error: implicit declaration of function 'strncpy' [-Wimplicit-function-declaration]

Add a patch to use memcpy() instead.

The patched file has CRLF line endings, so the patch would need them too,
but they are easily lost when it's sent by e-mail, and then it doesn't
apply. So convert the file to LF line endings before patching.

Fixes:
https://autobuild.buildroot.org/results/ed6/ed6a0368a7b4b9f43f1cff19df84b37e559161e2/

Fixes: 562171bf8560 ("package/sema-linux: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---

Changes in v2 of this subset of series 2682 (originally v3)
- Identify the introducing commit as requested by Thomas Petazzoni.

https://patchwork.buildroot.org/project/buildroot/list/?series=2682&state=*

 ...vmem-sec-replace-strncpy-with-memcpy.patch | 34 +++++++++++++++++++
 package/sema-linux/sema-linux.mk              |  7 ++++
 2 files changed, 41 insertions(+)
 create mode 100644 package/sema-linux/0001-driver-adl-bmc-nvmem-sec-replace-strncpy-with-memcpy.patch

diff --git a/package/sema-linux/0001-driver-adl-bmc-nvmem-sec-replace-strncpy-with-memcpy.patch b/package/sema-linux/0001-driver-adl-bmc-nvmem-sec-replace-strncpy-with-memcpy.patch
new file mode 100644
index 0000000000..fc0e1fbcce
--- /dev/null
+++ b/package/sema-linux/0001-driver-adl-bmc-nvmem-sec-replace-strncpy-with-memcpy.patch
@@ -0,0 +1,34 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Fri, 18 Dec 2026 23:57:51 +0100
+Subject: [PATCH] driver: adl-bmc-nvmem-sec: replace strncpy() with memcpy()
+
+strncpy() is no longer available in recent kernels, so the build fails:
+
+  driver/adl-bmc-nvmem-sec.c:266:41: error: implicit declaration of function 'strncpy' [-Wimplicit-function-declaration]
+
+The data to write is binary and the destination is already zeroed, so
+memcpy() is the right function to use here.
+
+Upstream: https://github.com/ADLINK/sema-linux/pull/3
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ driver/adl-bmc-nvmem-sec.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/driver/adl-bmc-nvmem-sec.c b/driver/adl-bmc-nvmem-sec.c
+index 091fb5e..dd26285 100755
+--- a/driver/adl-bmc-nvmem-sec.c
++++ b/driver/adl-bmc-nvmem-sec.c
+@@ -263,7 +263,7 @@ static int adl_bmc_nvmem_write(void *context, unsigned int offset, void *val, si
+ 				if(size < 16)
+ 				{
+ 					u8 data[20] = {0};
+-					strncpy(data, val, size);
++					memcpy(data, val, size);
+ 					ret = WriteODMMem(region, offset + i, data, 16);
+ 				}
+ 				else
+-- 
+2.47.3
+
diff --git a/package/sema-linux/sema-linux.mk b/package/sema-linux/sema-linux.mk
index 1fd2e37167..f9082c491c 100644
--- a/package/sema-linux/sema-linux.mk
+++ b/package/sema-linux/sema-linux.mk
@@ -10,6 +10,13 @@ SEMA_LINUX_LICENSE = BSD-3-Clause or GPL-2.0
 SEMA_LINUX_LICENSE_FILES = LICENSE.BSD3 LICENSE.GPLv2 LICENSE.dual
 SEMA_LINUX_DEPENDENCIES = util-linux
 
+# This file has CRLF line endings. Convert it before patching, so that
+# the patches don't need them too.
+define SEMA_LINUX_FIX_LINE_ENDINGS
+	$(SED) 's/\r$$//' $(@D)/driver/adl-bmc-nvmem-sec.c
+endef
+SEMA_LINUX_POST_EXTRACT_HOOKS += SEMA_LINUX_FIX_LINE_ENDINGS
+
 define SEMA_LINUX_BUILD_CMDS
 	$(TARGET_MAKE_ENV) $(MAKE) $(TARGET_CONFIGURE_OPTS) -C $(@D) app_build
 endef
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
