Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05584606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 15:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JBwWQEgL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ZH1+eLYG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CC25D8122C;
	Sat, 12 Dec 2026 15:44:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UB07rtuBHB7s; Sat, 12 Dec 2026 15:44:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 04F8B811EA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797090284;
	b=QlWI8JiRrmty1Hxx3Ty4GoZ9u88UP69iXTVN2yc98niu1yoy0g1hCoh5Qv2tyo8065Z8
	 prveEJOYQs+qYg9M/+pdxjvo+G86GeyNQh7ZChXutT4UWKTs4n88t/ansvx4kVNGEj9La
	 nVJGFrGHEURZUjTaUbrzt/c38ZzsgE+Dfr5hD+8bSpZEfevN07y03Mp0PBOPO7TXu402l
	 p75pWNqZHZxB1qBwqF29VrCrKX/IfGkdbSv4Y14itNyHTV0p3A386P1jgHFmkJ5Kuh/sj
	 D58uHVeIbniF9B+vaCV3Q8WVSRfb8rhjnQA8bMHrRP+JJlKda1uwa7Hz744e63mZ8ZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797090284;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=fbeiAoIZ/5ysItpRpyXQM3Y0kaudG9rQjGfJRxbWvZE=;
	b=gJ36CY7j6h6HJK+GYE+FpmS47SixNB/si1HC0YLMlSAYAS7oGyoyBQexA495Dvaqn32M
	 shTcSPmtxw/ttq1sD97+XiASdvpyRoio/NV7mDXc8Ye4QK3Dl/4VC7jJPF3eQpHReTI5R
	 GrJgijAakpZsUddp0pC2z4Hrz12iFfLxzU3jxICImR5n/X781ZP5Sv0A4ZQ3KdA0XyouM
	 yEL21Rj4zmRsjafCZnQZvWesV+UxR7NpZDUWUENohqAUd2b2pFIKphz45UNcEZ6dIhgsX
	 aIWtd7c0Q6IIuFPd69OgvckzU5hhm1KR7ZXImyfQHu0dSF5L/J9+I1c9tDGfcEsh0qQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797090284;
	bh=fbeiAoIZ/5ysItpRpyXQM3Y0kaudG9rQjGfJRxbWvZE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JBwWQEgLkfmij+N/lWY78YMf8ZaFQktaRBPn7Zpqptrq+3Hs3z0X74fZgEk/+w3bI
	 8huNv9aGZpFbb50G4uHWjsxbCK9QUPX2cJqpJTFAu007UZxpA18ebYzxrOzJKNM1aZ
	 mYWuqqk809WiC68QZFiUy546+2Jmg0m8Ty8ZsD1n9TGidnKVEXPzoUMBXErA2xsJMY
	 At2BLDutHh6NgR0NGsD73RQldwDr6Sxl9j03o4KIaGEcSh6rYPo0YDkMmMviEvKGWs
	 TYj1jP7rIf1Y/E0/KuH2aJohUBAsemul6CdgL2O+2BzDA7mcPRwa2i+4nmo4MR0kBQ
	 13nxK3fJbBaVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 04F8B811EA;
	Sat, 12 Dec 2026 15:44:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F21C8A06
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:44:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E42F0405D2
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:44:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XJd5qANVCXZM for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 15:44:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 77EEA404F5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.165
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.165;
 helo=smtpdh20-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=ZH1+eLYG
Received: from smtpdh20-2.aruba.it (smtpdh20-2.aruba.it [62.149.155.165])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 77EEA404F5
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:44:37 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cPH1xoWJ1PJBKcPH1xboxF; Sat, 12 Dec 2026 16:44:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797090275; bh=4AHkb4WK7M3YT0tIEY+CNGbDlHhkgASzYWtrz51JHXo=;
 h=From:To:Subject:Date:MIME-Version;
 b=ZH1+eLYGekwjJth97IZP5vY4kPASw+5etRFIoBaPQhc96vIKZiTBjAiIVdg3ef8gw
 sZUxVUXTw9HpbShioW0saxiYQwjukozcxpGP8z+qQYAZpqoH4fKrhQpJfXw9rwTTRN
 XehLIvEXDAhPXOIDSdXge/3lyUBkkAqUCAs0XAnuK9Igs3fMpeo25NVt51Fx4QGU4R
 FZsZQHVkAbfy7JP1bzbpTJ1fwvTK5EAIiYjiQteAMfn8I+8cYDZ5h6fdIhfijPRv1a
 W7G4zc/72FLcP2wwIhYKrQuiQHn0LN4ZOBV9StZOwfSZcWTURj8ibhcDPOxLysxxO5
 bUB9s6EWUMDdw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Fiona Klute <fiona.klute@gmx.de>
Date: Sat, 12 Dec 2026 16:44:32 +0100
Message-ID: <d300d2100baf4e8a015541d18ba5560368e958e1.1797090185.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797090185.git.giulio.benetti@benettiengineering.com>
References: <cover.1797090185.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFJrhDv3FqdUXRophCgSeaHyPW5g9fwHapr8I7ndkyEwsWJ5qsJcskGVrmQ3OhfYxKVwxqm2KPqimRCv1ZuRmEh+s/Hk7BuCmK2gCZ+Gf/g+KlrTNHtt
 j3aEvYM8SdHKANl59ROAqKqCuE3LmQHB+Bh8jq9c10NCm1gcodzmChF3SmbFPE4r0mIrkvNjbQF3x8y13O80unsq43I790UE2KPrh1PBHL4oOwomqfMBoXWe
 GgX3DWvPf7X3F7dl1yRcyQ==
Subject: [Buildroot] [PATCH 1/8] package/at: fix jobs never running when
 /var/spool is a tmpfs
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

In the default skeleton /var/spool is a symlink to /tmp, that is a
tmpfs at runtime, so the directories installed by at in
/var/spool/cron are lost. S99at recreates /var/spool/cron/atjobs and
its .SEQ file, but not /var/spool/cron/atspool, so atd fails every
job with:

  atd[80]: Cannot chdir to /var/spool/cron/atspool: No such file or directory

Jobs are queued by at and batch, but never run. Create the atspool
directory too when starting atd.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/at/S99at | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/package/at/S99at b/package/at/S99at
index f132a46ce9..c0b8b7cb6a 100644
--- a/package/at/S99at
+++ b/package/at/S99at
@@ -7,8 +7,10 @@ umask 077
 
 start() {
 	# Since /var/spool can be linked to /tmp (tmpfs)
-	# /var/spool/cron/atjobs/.SEQ created could be not available
-	# Check if not exists otherwise create it
+	# /var/spool/cron/atjobs/.SEQ and /var/spool/cron/atspool
+	# created could be not available
+	# Check if not exists otherwise create them
+	mkdir -p /var/spool/cron/atspool
 	if [ ! -f /var/spool/cron/atjobs/.SEQ ]; then
 		mkdir -p /var/spool/cron/atjobs/
 		touch /var/spool/cron/atjobs/.SEQ
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
