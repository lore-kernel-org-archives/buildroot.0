Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DE1606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 09:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GOQ4Yn47;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=orange.com header.i=@orange.com header.a=rsa-sha256 header.s=orange002 header.b=SQyf/0SS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A6E6480AAA;
	Tue, 29 Dec 2026 09:16:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0wR58IISMxCz; Tue, 29 Dec 2026 09:16:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AC4D980A5A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798535778;
	b=Fc+yHb8VL5Ni/hMgrbevWvUErirbVQeRAS3c4AKm7a+5dai5Nv+liL8xnMW/QxyOxXZH
	 hXIzTqcBDPku0yvq3DUjWIer7M/sBPjbKIXM2p+2Uk3odyUOnW7BY7yh4l5/BP5O8NaCO
	 1nCZTuCvZilVaTCid3s+njqyluvr2AMjI+uiOMPMSvkEwJfhsXAACYzzbVW/4bERhmkVR
	 EeDA07MEjLz0j00NVrXLoCmciUsLcLCbQIvATJ4a+1M2VBgyDFhuqZYP9EjvYfIIsMlpg
	 WJz20KaB8Nxg1I+vatC+hnNN2a5dr+tW3hUQB2ruHqSGKtqZj4VDd1kqSiB6dKxhjaQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798535778;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:Received:
	 Received:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 From:To:CC:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Originating-IP:X-ClientProxiedBy:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=M2SdcRKcWOf3j5h1y54k0I2o2S1X0EvLcAWZKoEVNnw=;
	b=HNROTrVHjbCWATq8P6cipDjGE1wiFDHQTGTgOhs7BIrqhYBKtnbU0WcoWydwsI62qfMj
	 AtDfZXv7hnhm9z69Ez4Yy3hOXN8SYd1LljnMC1DKPlJKwGiBi5/MX3socZqOem5RdF+W2
	 PO26ndXen68iLW0E17sN7yhw5NvKFdbQ2GfKrEpWEOtkjUmPqlgxXWIM1cWFjeYL0RA7Z
	 5MrH6NRvwdGvXDRPddpIR5YlTQJ8Cirg60Vn2YdQi7uxKXBH24dv9D3Ir7VtDceRComP3
	 GOFL7U4xPbTPcCev0mQmB974MKwP10JNiAZiwl0+bRiVNXZZa9bQd0gDN+PPBwRV3hA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798535778;
	bh=M2SdcRKcWOf3j5h1y54k0I2o2S1X0EvLcAWZKoEVNnw=;
	h=From:To:CC:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GOQ4Yn47QEp6yS/MoBGeRYvILgt3iqZ055I42/hzwxLrnr9BDKGGYJi2w1o+JYs24
	 TMVIBXYxNX9HJSqeyVjk3ZhZoewLiFVnpmupirCsOqRMeqXXZVCz9/+3672H4CRy8Y
	 WB4C9hlSs8Ok+PQtU46Esjii7Q/udhGCcKPoIDR4KsoAWpOFWf15eKu/ZLnojqiCAM
	 V8dHWQASmF95bhdCme8kQ6+/1dp1GNdYdd7wNQ1sD+XCb0DYHzOOAAV1qQgle29mJ1
	 XC39lQgpDccYCtEtdFrlJg1AI+tdazbSuuqz3m33K36q0sZnqoX1shMHAdTEJFhKnu
	 oCUB1AJAmnvrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AC4D980A5A;
	Tue, 29 Dec 2026 09:16:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A7C6F49E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:16:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 99E7C60672
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:16:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mOyDXhSkkOD7 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 09:16:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 00407605E4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=80.12.210.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.12.210.123;
 helo=smtp-out.orange.com; envelope-from=yann.morin@orange.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=orange.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=orange.com header.i=@orange.com header.a=rsa-sha256
 header.s=orange002 header.b=SQyf/0SS
Received: from smtp-out.orange.com (smtp-out.orange.com [80.12.210.123])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 00407605E4
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:16:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=orange.com; i=@orange.com; q=dns/txt; s=orange002;
 t=1798535774; x=1830071774;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=pGvVHlo4TU0dLNLfk7FEdmBokOPCHzW0TLdzT7DXvVg=;
 b=SQyf/0SS3losCPz3fdL7/u/nNgRHdiZY1v0E/BXIuWya1mIkT//omv+3
 C+DD+F/5bJ6AeKA5tffQPuzV57vXwhPtIqeMXpNDkhN5gfCdUxeAAOQ/l
 SWEDNajlnTJ/yYxaMJ3nzhZIvz1rxhDOZdbSih9KDA2OmPoYG58Xsy1zB
 p4NNGl6amJ4twcB3TzV8VEKBXHvhLZqO31wVHKBJSfn6Mg9b3F+xLxtFs
 xwfpEVJdP06F52lRUCaSPGS9F0Rttyokz4v7Yxda+1y2j6ccctANVOSqS
 11zfBbo/BdHEpMCcSc8B4NQSTYemImW1VK8NyE4jg5lk1kKhuG4n++r0b A==;
X-CSE-ConnectionGUID: 09qyyn0qRmymwCo/irWFUg==
X-CSE-MsgGUID: dwzpNW7LSYukj5azOTV/OA==
Received: from unknown (HELO opfedv1rlp0g.nor.fr.ftgroup) ([x.x.x.x]) by
 smtp-out.orange.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 29 Dec 2026 10:16:11 +0100
Received: from unknown (HELO OPE16NORMBX506.corporate.adroot.infra.ftgroup)
 ([x.x.x.x]) by opfedv1rlp0g.nor.fr.ftgroup with
 ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 10:16:11 +0100
Received: from yd-6wlzhs3 [x.x.x.x] by
 OPE16NORMBX506.corporate.adroot.infra.ftgroup
 [x.x.x.x] with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58;
 Tue, 29 Dec 2026 10:16:10 +0100
Received: by yd-6wlzhs3 (sSMTP sendmail emulation);
 Tue, 29 Dec 2026 10:16:09 +0100
X-CSE-ConnectionGUID: u8kjjfSAR46J3vZiUnYjWw==
X-CSE-MsgGUID: XWPa6exHRN+a3FgdQ5RDvA==
X-IronPort-AV: E=Sophos;i="6.29,133,1794870000"; d="scan'208";a="517680283"
From: <yann.morin@orange.com>
To: <buildroot@buildroot.org>
CC: <yann.morin@orange.com>
Date: Tue, 29 Dec 2026 10:16:08 +0100
Message-ID: <ca105eac0b85edfa26008ed276a378ee176d63e0.1798535763.git.yann.morin@orange.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798535763.git.yann.morin@orange.com>
References: <cover.1798535763.git.yann.morin@orange.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: OPE16NORMBX604.corporate.adroot.infra.ftgroup
 (10.115.26.32) To OPE16NORMBX506.corporate.adroot.infra.ftgroup
 (10.115.27.26)
Subject: [Buildroot] [PATCH 1/2] package/distribution-registry: security
 bump to version 3.1.5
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Yann E. MORIN" <yann.morin@orange.com>

Seucirty bump contains fixes for:
* 3.1.3:
    * GHSA-gc9g-7q8j-mr8f
    * GHSA-4w35-5628-h8rf
* 3.1.4:
    * GHSA-25cg-9hf8-v4m6
* 3.1.5:
    * GHSA-9c5r-qj4c-4q98
    * GHSA-6cx5-23wg-g9j9
    * GHSA-jrf7-4m2j-9v7v
    * GHSA-prx2-w65q-px96
    * GHSA-gx29-7wvp-cq73
    * GHSA-49jg-287h-h94f
    * GHSA-2g43-c3h8-wmj4
    * GHSA-wmr7-6h5v-294g
    * GHSA-xg3h-gv6q-4qgx
    * GHSA-w93h-r2pv-959p

Signed-off-by: Yann E. MORIN <yann.morin@orange.com>
---
 package/distribution-registry/distribution-registry.hash | 2 +-
 package/distribution-registry/distribution-registry.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/distribution-registry/distribution-registry.hash b/package/distribution-registry/distribution-registry.hash
index 3ef8dac11c..2db7b9bff6 100644
--- a/package/distribution-registry/distribution-registry.hash
+++ b/package/distribution-registry/distribution-registry.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  593cb55ca7495b35620447fbec5cdb1748f2ddd2fc5763fa64d3fe8bb09bd974  distribution-registry-v3.1.2-git4-go2.tar.gz
+sha256  823083b54123814ec4e72d0b81b817f8ae0afab452cd5ac98148bf08a58f07da  distribution-registry-v3.1.5-git4-go2.tar.gz
 sha256  cb5e8e7e5f4a3988e1063c142c60dc2df75605f4c46515e776e3aca6df976e14  LICENSE
diff --git a/package/distribution-registry/distribution-registry.mk b/package/distribution-registry/distribution-registry.mk
index ed44c3c206..192905e6c7 100644
--- a/package/distribution-registry/distribution-registry.mk
+++ b/package/distribution-registry/distribution-registry.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-DISTRIBUTION_REGISTRY_VERSION = v3.1.2
+DISTRIBUTION_REGISTRY_VERSION = v3.1.5
 DISTRIBUTION_REGISTRY_SITE = https://github.com/distribution/distribution
 DISTRIBUTION_REGISTRY_SITE_METHOD = git
 
-- 
2.43.0

____________________________________________________________________________________________________________
Ce message et ses pieces jointes peuvent contenir des informations confidentielles ou privilegiees et ne doivent donc
pas etre diffuses, exploites ou copies sans autorisation. Si vous avez recu ce message par erreur, veuillez le signaler
a l'expediteur et le detruire ainsi que les pieces jointes. Les messages electroniques etant susceptibles d'alteration,
Orange decline toute responsabilite si ce message a ete altere, deforme ou falsifie. Merci.

This message and its attachments may contain confidential or privileged information that may be protected by law;
they should not be distributed, used or copied without authorisation.
If you have received this email in error, please notify the sender and delete this message and its attachments.
As emails may be altered, Orange is not liable for messages that have been modified, changed or falsified.
Thank you.

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
