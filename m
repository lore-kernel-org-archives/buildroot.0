Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E1F606A31D
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 10:37:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BYliSk9P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KsQL2F2O
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2AABF60EF7;
	Thu, 17 Dec 2026 10:37:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ErP5eGPLqphx; Thu, 17 Dec 2026 10:37:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0D64A60ED7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797503829;
	b=Xw4XVg6O85oENnzVnKk/YsQ0pjbUC5D3DrBMjX7gOzdAS3NEaH7EsgL01nX7lmdGz34d
	 tZfOx6uycE1YZkI4pS1kVAoE/H8SlhoSrWAcOMxE+wsUMBTXOO1zOL3FttmhDYNxnvQmW
	 t5pDpKoTR9TS0sAol+pqTEiJ+PzbG2XnsmvBPeJGow1lF33rdo7+tYP6hQgWGolWqwzPx
	 mrOSSZF/aq0XemjbjsDZikuo562uFMh/4V2KBd6gsNJ1iLoX6z1hzuzW4WyXF/pkPboAG
	 0MyTurzgkiGo4kLwyYKEEBRWJqzNo7GuvJJMOMnAcpdakLM++gnjFK+bBmRjmvuIC0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797503829;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=KLD1ipPh7jHDF92O6qYQ6H0uoNIiIYU6etuEwmFqLMY=;
	b=M3XT9D4nwRUIDNk33wI4TXzEcpuh2NgkXyVfsNRdAfQBI22FXebHGx4nEpE2woAAhAyy
	 B8aHMLl2Oe0ItIx5PSv//a6Ghb95ufawBe4HXpyzk2bNdB+iNpGG949MobrIvAd/fxYjD
	 mBazKrByk79xGktWyRO6k4GNt+NRT9b+XU+kHieDVysfjCf1rLkvJC0yQ09G/bvlGX2US
	 vAKvEofNC4xexWf5zcg1AFgPaxidkxWjnjFJjyV8eCSRno/NdcM//dMsvp29qv/1CScaK
	 eGzVKI7ovFaim38ERckE0CkdaMQS4ooo9D4ARbQBmCylJN7X1gv9xIzBuXxzJIfE9vw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797503829;
	bh=KLD1ipPh7jHDF92O6qYQ6H0uoNIiIYU6etuEwmFqLMY=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=BYliSk9P6BEri/KRtTMHED2OPT9kL5Ow07Cpc6LUHxVYiSpB9fxxgVlEXOjjK9uI2
	 w4xwT1olAJXe4yMCQSZbsThoxvkSjHxjsSKaLcupoCOrh3v6E0SxDE0CozGwwM+y5J
	 7H4APv7pXWXy8AmFOXVbOKPfp1n5L5GDjaIKCAraaz9YWC1VMwl0+XpqLkp38sGYxz
	 q7DVBPRgJrTd95jFqlIS50ZNiTyG0FCVEbMLZXLs7uYN+FJuI8Y6xNp6T8xgHAhgRh
	 rrSXKwysZ2t2N8FKdKi4Izb1YNBIRZswdsuKwv7YdoR1x5QfuJDjzjV+i9jA4wVyKD
	 WmghxfCIae/xg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0D64A60ED7;
	Thu, 17 Dec 2026 10:37:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B5EB4D7
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 10:37:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9B89E40712
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 10:37:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AdLVG4b2AmfU for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 10:37:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B5CFA406F4
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=192.198.163.6
X-Greylist: delayed 63 seconds by postgrey-1.37 at util1.osuosl.org;
 Thu, 17 Dec 2026 10:37:06 UTC
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=KsQL2F2O
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=192.198.163.6;
 helo=mgamail.intel.com; envelope-from=mika.westerberg@linux.intel.com;
 receiver=<UNKNOWN> 
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B5CFA406F4
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 10:37:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797503827; x=1829039827;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=u6MlTJihV+9w05KFMhVSthoPgOzuTGPo0wkQMUFAJEA=;
 b=KsQL2F2OGYpi53aba6PyDSXKPGQBSasRuPykBmEgLQqMdZVguHweK27A
 tAP9ejJhIbZrbklahEgIM0oynxvexN9I3/1Tbu2B6sD8/yl3q7YJzKnMs
 csVN7EiX6wY68dVcdmC9if8ZlXgkcmUn64hy2ygFkem3nfPI13kl7NZiv
 jGZ1TTYAz2Irkcy+ViameEwAPlJ5UMtxKwDxjlzyaU74N7DuAnbK2AJ1I
 /V88Nvb+WrlMjsQ2E2wQYWJBWQJYcwLJdtOW1DlpQ3ZIlEhDpvpePCZ0f
 bjrKOiqKqluiYlyuCH2fjftfx5iAmNnfeMeXRfjyva9DrOcXDKvkNbPY0 A==;
X-CSE-ConnectionGUID: ipcTa6HPSa+sSzxDIl5PEw==
X-CSE-MsgGUID: 5Nq00+tHS/eFQVD0j4b0zg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="168128"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="168128"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 02:36:03 -0800
X-CSE-ConnectionGUID: HMfhjWOyQ1OMS+ZeKChtlg==
X-CSE-MsgGUID: i8xqBO0gStaseYMDoQ+T7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17885312"
Received: from black.igk.intel.com ([10.91.253.5])
 by fmviesa009.fm.intel.com with ESMTP; 17 Dec 2026 02:36:02 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
 id 34F8599; Thu, 17 Dec 2026 11:36:01 +0100 (CET)
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: buildroot@buildroot.org
Cc: Mika Westerberg <mika.westerberg@linux.intel.com>
Date: Thu, 17 Dec 2026 11:36:01 +0100
Message-ID: <20261217103601.264098-1-mika.westerberg@linux.intel.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] DEVELOPERS: update my email address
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

My @linux.intel.com address will bounce soon so update to use my
kernel.org address instead for tbtools.

Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>
---
 DEVELOPERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/DEVELOPERS b/DEVELOPERS
index 8455abc38a..fd9877ff78 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -2537,7 +2537,7 @@ N:	Michel Stempin <michel.stempin@wanadoo.fr>
 F:	board/sipeed/licheepi_zero/
 F:	configs/sipeed_licheepi_zero_defconfig
 
-N:	Mika Westerberg <mika.westerberg@linux.intel.com>
+N:	Mika Westerberg <westeri@kernel.org>
 F:	package/tbtools/
 
 N:	Mike Frampton <mikeframpo@gmail.com>
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
