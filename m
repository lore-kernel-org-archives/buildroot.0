Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CC5606A31F
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 12:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Qnq4ffPz;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Yzcojd4O
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3845D60B5A;
	Tue, 15 Dec 2026 12:15:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id So-k6VV-Ab-u; Tue, 15 Dec 2026 12:15:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 66B9660B09
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797336954;
	b=IKMaV1RerHvTG3ka6krlL6qt2RJ/m60b+H9B+j2NU0Z16aQ2uI3siu+kzaQf1tXBB325
	 f8MGxcEde0rtssrxV/JRz2cO553ui/d71Hax6RHXMWDzu6Ug/ACARsmsI3rkWCChLRgd2
	 Pv2/fBBGEz8IU8JRkQoUkjeybqLbVwfm64sFq5odSeVVtkXu4kFT4EYkwtM4DEseL3Dk7
	 +TFAP3K8NRj9Kkk8uspldoqgDdp6KYAMFw7kv3g4Ab56S1NweggPq0QD/DBrltgGVtl3P
	 vi2ZRZAOj90kn5izCD9c0jwArqCzdIr73JtmMdjDHLkXdwCuR3Npva/hKlWQkICKrlg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797336954;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=PEG9hkKlD5mIQoUbrqPNrx5pExJo9t/0/FThvnfEwRo=;
	b=Eu+4yGWu5Iq+dorYgzePAD4UG5CCu39M102lD8/k0U/R8X8VlRh1OCrb0A6nA1rS6Tbr
	 qRJUgOrgeU8PltGPU2zDQOJJ8vXJpFgJCl1QahhiMeoA2Ni25EXyAdzEWTdzzTifhtkO3
	 F+atswECtNY2U261APxvLpyK+iXhxbvORgUQCH2wb6QwdsCRPQPW6zB9IDClvl8dSqYBP
	 mnpG6/pExSOa0PVzTjlAuqRa4jxfKnMu+779DLhVo0oKZZPem8PrHN2Tz3PRfIowy3NZz
	 eHs23F7lRPzgFlL8W8o/4ujNc8jkuSp0YjVcs/5SVWQAEQfFpGBav1M3W1l9YDJqomw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Yzcojd4O;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797336954;
	bh=PEG9hkKlD5mIQoUbrqPNrx5pExJo9t/0/FThvnfEwRo=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Qnq4ffPz8WJJFdmXEaToLm9f8rvoHaeIZ4bAztmTEIiFarTNmPOKfSjvweshXsFYR
	 eAGRlkibxX0i7+lJkdL+KzLzqfcfjD5/0WYgE6xOjoMgvwyuQ4i8f9gNpmPzGM4TWN
	 Xujgs3N7C1vGv6h6/FVuqlRhZcuxVW//swc2HP1R3Z01m3KdGbee71WG/GV5suwkLN
	 QlDKDHZyHE5pUWs8kcxmaq2komVSlnH3VcFEgDTj/TMXny4i8MmDCdlmE9fb/Uj3ga
	 mDvlfMRIN6++A0Q8vNrZDDWZNLHV8wyvVmzyzGXCOXqH1grfrOgySYRePzalidgDmL
	 zjLmtuFqVoCJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 66B9660B09;
	Tue, 15 Dec 2026 12:15:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D328105
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 12:15:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E7BD260B09
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 12:15:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t2N57wummGLg for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 12:15:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A738F608D6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.86
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.86;
 helo=smtpcmd0986.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Yzcojd4O
Received: from smtpcmd0986.aruba.it (smtpcmd0986.aruba.it [62.149.156.86])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A738F608D6
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 12:15:49 +0000 (UTC)
Received: from localhost.localdomain ([87.1.52.11]) by Aruba SMTP with ESMTPSA
 id dRRaxqk3n2DgZdRRbxkKa9; Tue, 15 Dec 2026 13:15:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797336947; bh=FO0QJJdDYglBEE6pK+MIisYAOZinIEYCToWKWpKE/w8=;
 h=From:To:Subject:Date:MIME-Version;
 b=Yzcojd4OyIkZAJu8625WbakMkhojnZYG9gSr+cxCwvPWSE6HyrNTvelPYx7dT0g4E
 7b9BzzveF5OBC7VD5qVsfdJgnrXu05AaDwmoc9o/bjuIRDfaJH+6gdAE/wjQY9Ouzj
 j8VUhfJzTYjpV51uMyYkuxbmu8yi+z7j0Xq5LdT7iuXF+q6Qc6l1mRYRElX7rYZuqk
 72mb6z2QZvNaw089qzsn7FqVYYUZGiVoW+Mi2m1X87GcA6jqPIfgeni+IaXP5tt8jf
 oqFYLDOGHEXNLyLVT7c4/DhZ1AH5PUb7o8f9IHaKNFzXzYXqQFapmrM4szXCZkJdxo
 BMEKaFJXT2YPA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Kris Bahnsen <kris@embeddedTS.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 15 Dec 2026 13:15:46 +0100
Message-ID: <20261215121546.3033960-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOzS79wNMtYPKW92ZOQmAF4BdQZYiiUT2zW8xSzOlRB+Z/s0CUuEdyZFTOPUwupzTXAOCUuABuVjkQkR1kcVs2TF6En+1zvwh7qSBB7FbxXnRpWWEqT9
 7YEuf3iZqhibx4P2DFohGfCyaYjHqLfVn+DANi7Xsnj/3yBPJLG4kKA4VOy5lcc4rHKOeUKnDneAZ/zKdcMYq8pVsPqiPqnYk+VkioQY4iiwYmPpUATjh8IA
 fdUvGKZyFni/iCpZ+Q2cyPM1xtDa4gV9KvQf5rFotm3RxNYy+MrRItLA8b14TNNy3I+lHFWBMKYoqKNPwL3P4Q==
Subject: [Buildroot] [PATCH] package/wilc-driver: bump to version 2026-12-15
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

Bump to version 2026-12-15 to fix build failure with Linux 7.1, 7.2 and
7.3.

Fixes:
https://autobuild.buildroot.org/results/3fa6f79b20053cb7a86094b819918ece9bd92a93

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/wilc-driver/wilc-driver.hash | 2 +-
 package/wilc-driver/wilc-driver.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/wilc-driver/wilc-driver.hash b/package/wilc-driver/wilc-driver.hash
index ff2f282eec..089467ac11 100644
--- a/package/wilc-driver/wilc-driver.hash
+++ b/package/wilc-driver/wilc-driver.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  3baad326c84b212e7ee960e6afc3e0f4c2f4a770a35c0990f040bd9d845ace8a  wilc-driver-2fe5db970acc0c0df1cfd6a49087ee87dfdd01f8.tar.gz
+sha256  f88e57610ea98ccee651c0d19cf4e222b9bd00da8a8707067f1c727815d8526e  wilc-driver-100206bb76ad8e40f7c46d3ed6e11f5fe1c54cbf.tar.gz
 sha256  f6b78c087c3ebdf0f3c13415070dd480a3f35d8fc76f3d02180a407c1c812f79  LICENSE
diff --git a/package/wilc-driver/wilc-driver.mk b/package/wilc-driver/wilc-driver.mk
index f33cd49f02..99eb01a924 100644
--- a/package/wilc-driver/wilc-driver.mk
+++ b/package/wilc-driver/wilc-driver.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-WILC_DRIVER_VERSION = 2fe5db970acc0c0df1cfd6a49087ee87dfdd01f8
+WILC_DRIVER_VERSION = 100206bb76ad8e40f7c46d3ed6e11f5fe1c54cbf
 WILC_DRIVER_SITE = $(call github,benetti-engineering,wilc3000-external-module,$(WILC_DRIVER_VERSION))
 
 WILC_DRIVER_LICENSE = GPL-2.0
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
