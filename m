Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947E4606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 23:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DfL0wFul
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 473C180BCC;
	Sat, 26 Dec 2026 23:24:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ur2WMjwi2mkc; Sat, 26 Dec 2026 23:24:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1264C80AA1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798327453;
	b=c5fdXYi4df7NkYrwMF98u1UK70w99r3i7rRgIDCEyIMUlnnrlzSDcxeTQtb4vvcPArc4
	 dNNCdAfQ2qWaaDymaPNbk6t/oUwSwKS3e2vQsYoymNZkZ8EW6KwgHmMv1B+KFRoKEUS7h
	 6jHydtZYUn12NEkJnapYIEp1tUwWqTONBkpSTEx2ftoiAc/z3etXuAwu8srsm4gCjEUwe
	 WzUmyQ1qJNzEQFIbjtMFxLU/pCnxe7nqZF9tTZ4qOzbzAdgUlMwdmZ/5pxbCvHFL4TVPS
	 TejQ2dlPGVf4BHE5zkRCkKEnaTRCLWjDqisVYuOJ2S3L5+/Zoz3GPgOzPvpJ/+vfGQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798327453;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=k2zfsw+ulOnVfrSXrPYtbEQhq2gqox6MFNGxg77bAtg=;
	b=E8eR8QR5tnwyRCinrw1zn6SbkRvH1vknwOwyhwmTOojIWEVUf+zGOx7XSB1JNYAwbCzj
	 02TEATky55l7MnZh5QLj9WFasAZj50c0nbcZqIZbqaTGvvbCC7TOb3SJHFo+YEJqzY76d
	 maM+nXA4UkEBUwy/h7K3KZLsXpRiXDNEv0hTFD1rmSzquzZ/RRnDP0+Tz2ygCX4BxQXZ1
	 DvngDqhWpXkgdCjA7FazWZiyJJSbLUXPIubpDb9cwXmk6Ds1kFQOrGq/AulCafrWLbhKX
	 umQAOQTwARrheYSxQ/x1tvaZnI2e3evC+UKRhn67LZ7F+SyxPuDk61P17X2hSm2HOOw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798327453;
	bh=k2zfsw+ulOnVfrSXrPYtbEQhq2gqox6MFNGxg77bAtg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DfL0wFulkgKRcJ6IcCPEuBTrizf+yMLABUWIi0fMpPgGOj8XLeuu6q24KAj+tprD5
	 PYGNDehYgv86KseX47a+usp9l3Jl1lw/PmliD5XVYfDL1Dl5GKTYMjcai/UouzAeeh
	 w/TMKQwrY27vGZIcVwu0BBKl6284Pw3cwGqkcM3urHItWt3e8Cgag7M8MEWW1sIw3k
	 ckXqmydce0ToBlkSlX188p9ZnNh9b5VTroLtwp1eXdHa2dxUBVDWI0+zlHiIdRa6OV
	 862rvNoJ3Bj2HzyZoCHEpOwRmtPXZqKERQExAcG8txj90NoUr5A8NbPRfIGx2vynDQ
	 /Q5pOORO5BaXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1264C80AA1;
	Sat, 26 Dec 2026 23:24:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A54BF2F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:24:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A32F16061D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:24:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cCEujkVWBCNK for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 23:24:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 55F0160600
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=77.87.242.242
X-Greylist: delayed 190 seconds by postgrey-1.37 at util1.osuosl.org;
 Sat, 26 Dec 2026 23:24:09 UTC
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Received-SPF: Softfail (mailfrom) identity=mailfrom; client-ip=77.87.242.242;
 helo=harvie.cz; envelope-from=tomas.mudrunka@gmail.com; receiver=<UNKNOWN> 
Received: from harvie.cz (harvie.cz [77.87.242.242])
 by smtp3.osuosl.org (Postfix) with ESMTP id 55F0160600
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:24:09 +0000 (UTC)
Received: from anemophobia (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by harvie.cz (Postfix) with ESMTPSA id 04D19180196;
 Sun, 27 Dec 2026 00:20:56 +0100 (CET)
From: Tomas Mudrunka <tomas.mudrunka@gmail.com>
To: buildroot@buildroot.org
Cc: Adrian Perez de Castro <aperez@igalia.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Tomas Mudrunka <tomas.mudrunka@gmail.com>
Date: Sun, 27 Dec 2026 00:20:48 +0100
Message-ID: <20261226232049.348467-6-tomas.mudrunka@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226232049.348467-1-tomas.mudrunka@gmail.com>
References: <20261226232049.348467-1-tomas.mudrunka@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 5/5] DEVELOPERS: add Tomas Mudrunka for hidapi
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Tomas Mudrunka <tomas.mudrunka@gmail.com>
---
 DEVELOPERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/DEVELOPERS b/DEVELOPERS
index 9e06af732b..185d5703cc 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -3496,6 +3496,9 @@ F:	support/testing/tests/package/test_redis.py
 N:	Tobias Waldekranz <tobias@waldekranz.com>
 F:	package/kmemd/
 
+N:	Tomas Mudrunka <tomas.mudrunka@gmail.com>
+F:	package/hidapi/
+
 N:	Torben Voltmer <mail@t-voltmer.net>
 F:	package/espflash/
 
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
