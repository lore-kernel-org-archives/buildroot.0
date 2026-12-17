Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406EE606A334
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 14:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=d1URKNar;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nEcYWlEv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5056C82207;
	Thu, 17 Dec 2026 14:46:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KbI0ANlmtTZE; Thu, 17 Dec 2026 14:46:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C772F821D3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797518763;
	b=Be/0a0WMerqyjTUHMKcRiFn7wu5qpYO/k4lMTMhVyomXraRioCj5z3XlUkqeRFQUKi0N
	 cg6qlH2Sn4zs7zpBr/AWz+FMlEMSbyyC83W8Nls5qi2RcS+5qXqLUhGmPamu4EWk6SLE0
	 h2SpyFySNqOxt8NP4Y0X6Hh14wNulUx8/OflPOBwymWEDBTnpueBTOjexMt6+Dqgz+Rm/
	 k39QPgf+s9/tpeNx3cg7wg7U0GpqSHCmf7unyd0wgogq2ueebgr+KyiG2ikK8c3T+FxKC
	 nhND9bioz1VHGSOZySzY7XIrYh/pIu+aXI87YuU9Y9W9SXWSiVi6/GqT9k5gZ951sMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797518763;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=47erniOZOGCFikcM/UgAj7JFBJKqp2E+2+TKWYqzTss=;
	b=REqJVdjcaVvJGhZI9qdh03nNL7eAqZfp1KgfP5GpB1GfVqwxdSamotdEy79TSLukxBb8
	 /c5ozrFRWflG85edZiDcGj3aZNc4qFbOLprTi21Oh1Dc8zTnq/iuzaFEQfxS4aQLmJAcK
	 vsu6v6wBg7DoQPAs0gj6AmLC677qlrkT9FJD2WD8K41qVikbOBRTVv6IKZcfj/qwSA+9q
	 YWXcjkK+TIiyRt5FPsLzTvcu1b/r/oHIlNH6kooE/thbfMf+JbDRY83HE/bYSWZfYSuwr
	 eiJfSSJIouUEgPYsGiGpvB8s6dAFDgJz7v/qnTeOG7z3wSUCM6W9ieowC10TSFpFfMA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nEcYWlEv;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797518763;
	bh=47erniOZOGCFikcM/UgAj7JFBJKqp2E+2+TKWYqzTss=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=d1URKNarh4ELHnkyFkI9v8GVGkK3EkTXwZtSil9qn4MstED+G4jZk5To41XnhDxLP
	 sQbXMfAd0Kbw494PwXHqy2WGefDJquNkacY9+Ho4tYihyjc/iFkEG9GrmultTDp9CJ
	 cMvuBb8WblZDqZ/yHe6nM9aHL9fUfbThggsWot773QOY0CvYkmNQeAk9qCUVO/rGeD
	 xhqhb/NKQYoZkjXKm8YOuNfL9ec4qRta572w5xbmv5NfqHK5UKddfKKZiafaymxAye
	 Hn6IMp05/fc5pCpIbHg0QuvMdtW1jJAFchP7qYhmpsiIWTpawKPJv/A7mWNHw0pz0g
	 SBzODrpIjJmCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C772F821D3;
	Thu, 17 Dec 2026 14:46:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CD329105
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 14:46:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B2E86821D3
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 14:46:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nA5WllnVFkGY for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 14:46:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DB6A48207A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=nEcYWlEv
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DB6A48207A
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 14:46:00 +0000 (UTC)
Received: from localhost.localdomain ([87.6.138.161])
 by Aruba SMTP with ESMTPSA
 id eCk1xZSuX7fl5eCk1xnt3q; Thu, 17 Dec 2026 15:45:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797518757; bh=uMHWyNsB/m5fpmCS4G9M9p/UKuuDQYti9fuE22sL9ss=;
 h=From:To:Subject:Date:MIME-Version;
 b=nEcYWlEvU+8s0dAi86F1bhqXa0FWpWqjUSlQI7+k6uDFZpGeQuX8ghf95YA0f9/QB
 7o+pW+N/mDlTAefUiMMjwx5IMnypc0z1s+xHZCEvjniBMZQRymgD32QCJxQX42fPik
 +9H4WuZIBa9lZ+1RWDyPoufvFudW0XxW00MMzcoalGrlVXsn5DouG0wamB8E+0umXX
 RepbSuICb6tqRKesWPCYJmJDzvyhuYXXLZHAAH1AF3LeU7bmXnhKt9gaI4epaX8zxQ
 6qC6ICQds58e1v0j0X5iK4TLnYaQ57fntS94KCtlwoMOYgjK2jM3NGm3j/LdOqfNUb
 49tf1aHPgrlvw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Marek Belisko <marek.belisko@open-nandra.com>
Date: Thu, 17 Dec 2026 15:45:57 +0100
Message-ID: <20261217144557.467444-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJZ+YFKbgzMVZSXmrVaMaZHKvUCVDLgWLUI2Y/JbYlbF+YiCb6Z+7wc7ABHGPP/CfRX9kTWobN/Ime92fnVNQjZabLhUlxgeGPBik8fKK1PUjJHpu08+
 WuLoa6xA35ObmHJMLNyiSG7KObQVbtXBdBJVdzI2hQSrJixzRacHFXwTvFUX0kEfG1aaknWGcwR2vZnxPBik2JHXI+1eHwVjHtLHQ7DwJl/u2hH3xMOmW+D3
 xcGv9MTdrAkm5xgurrtVNhoF9iUEu0Q003NDNPKf2oS4LoVdrvQLU9pKaCFWmm3mnt8O6Du39Gepm9fWPOTWv4VXBFAn3diHL/EBAt2UvAQ=
Subject: [Buildroot] [PATCH] package/udisks: security bump to version 2.12.1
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This fixes this CVE:
CVE-2026-19567:
https://github.com/storaged-project/udisks/security/advisories/GHSA-8h7h-9hpp-hvhv

Release notes:
https://github.com/storaged-project/udisks/releases/tag/udisks-2.12.1

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/udisks/udisks.hash | 2 +-
 package/udisks/udisks.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/udisks/udisks.hash b/package/udisks/udisks.hash
index df8836524c..1e23453675 100644
--- a/package/udisks/udisks.hash
+++ b/package/udisks/udisks.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  dd709167fddf07b14f8175dbb3ab0c372147f66b437cc2341a9f97d79303c71f  udisks-2.12.0.tar.bz2
+sha256  8ce6fec464c309d6413869b19bc7bc6e80491c36c9a7cb0bd03332712d5d2381  udisks-2.12.1.tar.bz2
 sha256  ab3f14453ec92c176e414ce0efccab82bd8e8e51b5e533d9a11dfb87e6b12f10  COPYING
diff --git a/package/udisks/udisks.mk b/package/udisks/udisks.mk
index 6783042dbb..69bebd61df 100644
--- a/package/udisks/udisks.mk
+++ b/package/udisks/udisks.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-UDISKS_VERSION = 2.12.0
+UDISKS_VERSION = 2.12.1
 UDISKS_SOURCE = udisks-$(UDISKS_VERSION).tar.bz2
 UDISKS_SITE = https://github.com/storaged-project/udisks/releases/download/udisks-$(UDISKS_VERSION)
 UDISKS_LICENSE = GPL-2.0+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
