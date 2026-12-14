Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBCD606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 17:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Te8JglOn;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=E49NnnBe
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0CF52406BC;
	Mon, 14 Dec 2026 17:15:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JqvgCdzqZrGj; Mon, 14 Dec 2026 17:15:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A0B6A40583
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797268535;
	b=dLEt+HUVskHP/yZbswE2vr0Efk5LBjj4tx40TmtH0SBuel/RywbUeDTnz4CDzl1vwmqM
	 ihYYAvlWr4J2a7QRUsAVT1wKyfisI6uH3lipd6Ezpa7Mv65Lmy+2EVxZu9YuwLmkFt9gp
	 o3bV+g+UMvyuPgUjrpT19cpssqTNYQ65HTdL/Sgo+s1gWQoDpbW88YvoQw3gp0IFVCGQL
	 ZYTvYHpNMMKdhex15IKoBg1qGpkOyrw3JvW+BzQpqRISiuM6fnLTZmuycG8bUKy5AF2yN
	 g7BPI2HbO5CQ/AMa78dv+2Of65rjxfGWWX96qB+GKRgz2SvATZKT72ehlN+yw8Y8PZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797268535;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=LEsZTM/iDqmqP1++k/J83Q/fJpW9C3Ne+cpXtz3ERGs=;
	b=rga+gMlikYbcSpQJsFI6AwjOBed65UIVPvXsHXeKGJjRWnRtLzLtXCI4wjAYw7mKZXB0
	 +EtR+pnigB+gKu9sFiJ9fP3uWxda5fzhWlKRnWo80ZQZoplgg5e6wG+h4FVOQ5QJQgyst
	 Cc90f923Ksi2JF33Vb2pBmPVfAtLq+CsoFZYlGvHEknTPjiOKHxV2Loe9VEfrt2PRLaq5
	 M0rWlAazq5+amS9VHcAh3QNHj7HO56qtSUd2gJoseZIsn39CKaKx1kto20iHZz5rdSRdC
	 iRvEi8eOi34LnCO3VCkLo3V2dA3x/YTrHdcY2wVO0928XV0JNhkKzr+N5h348bHQDGA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797268535;
	bh=LEsZTM/iDqmqP1++k/J83Q/fJpW9C3Ne+cpXtz3ERGs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Te8JglOnpMJ5m0auGHZR1wIqPOiiOjwwoFdMePVSolEI4hkD7S03yRt4Ird2Y6yHU
	 QPGg9l7Qva6wrBaJ1bnmcPFYzOvoFMLJZVQmOs5dQaU8LtZiNj2ZT4GEvUrcy8imN+
	 RRLWewaqT+2APK97Fnu5g+3QA4dDjBhjV8IYBfla9d3XAFegki1TvA3gp9uDziX4R+
	 VIHkbL8qXDyj5aSI5u67JfNqj76UGkWQyk3i7PucvspwuEab9cf5JBvest1qZ6EtDD
	 ykBb+5WQGNpXQY0GGThj4sOVEgcRra1pBCV54gFoNJdVkE/28ik7sjArGtTxoWBty0
	 DfSzv//EdM4Aw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A0B6A40583;
	Mon, 14 Dec 2026 17:15:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A44D9372
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 17:15:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8A47D40131
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 17:15:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z1gz2caPwVH1 for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 17:15:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5EE6840076
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=E49NnnBe
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5EE6840076
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 17:15:30 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id d9e3xF6ELiOfWd9e4x9oTw; Mon, 14 Dec 2026 18:15:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797268528; bh=BmC8+pt6Q7jOytLPGFQLuWDp6p0PGgHwoOVdT7K2S58=;
 h=From:To:Subject:Date:MIME-Version;
 b=E49NnnBeEJJ8IvPqEGs8Qqo3OwsQBT1PTZbSLBKIwwGwX2fUJiVZguf3GWtv7eN1i
 fwzcWI5rOEA0joGWpSLEDIoEw4gQy3rxhp1hzm0WJ2kx0gPLheuLgUugtHuatmKs/D
 6aNYbZkCmaI5yK1nbf3zv5ZI4Jtkqf9IUbPdjVUba0gGKCqrAMYgoBFEV2gfVeocBe
 9IFFW0uY9i1l6LMMvAILtO872TyJWfeV8ZglbtRIvpcY5OpLrK/ldrsaNNz3hLaKA7
 mg5zpowBkWs08q7UX8IGrpbTAONQ0Bo0CBIBSyDMX7vW9VLhROLyenAHvNmb1mdUl+
 2J/jj/HiGKXag==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 14 Dec 2026 18:15:27 +0100
Message-ID: <20261214171527.2324116-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261027173950.2315819-1-giulio.benetti@benettiengineering.com>
References: <20261027173950.2315819-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfK6fVQztWlWxpKFuCZWcyRz/TcT3zUKOeB11z/nhDtZ90yvWZN2Ajt6AWmD61nNhbrE9sySEMKwbINSKKakeyvkDv0QmogLXQM8lOzFDwnBtFAqhSQZs
 iZDjTJFXaGEyodu+TcemHxFRLI/gciMgGCIDRvY8zVMapv/Nm4+ruhZuWh49OdrhBLtregRqXQaDLGt2M3UwVimUleKjFoixiLsIa8BbK1deED8jcauhpT0H
 H01wyuvVXq+pZuDSW5QxI5Mgzzm0y0YAxn+TTbElgJJgHTvos1lPWkQlVtoFJYCJ
Subject: [Buildroot] [PATCH v2] package/mali-driver: bump to version
 2026-12-14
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

Changes since version 2026-04-03:
- fix build failure with Linux >= 5.10.266 and < 5.11
- fix shrinkers registration with Linux >= 6.7: they were refused by
  the kernel ("Must use shrinker_alloc() to dynamically allocate the
  shrinker") and freed with a pointer that was never allocated
- fix workqueue warning with Linux >= 7.2: alloc_workqueue() warns
  with a backtrace if a workqueue is neither WQ_PERCPU nor WQ_UNBOUND
- fix workqueue name longer than WQ_NAME_LEN

https://github.com/bootlin/mali-driver/compare/fd0865346db356f08295df49f96ce0df47ccdd2f...697015a8f6ead89f045d39e290a8c3c487083dad

Tested on an Asus Tinker Board (RK3288, Mali-T760) with Linux 7.3.8
and glmark2-es2-drm.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
V1->V2:
* bump to version 2026-12-14 instead of 2026-10-27, to also get the
  shrinkers and workqueue fixes, so the subject changed from
  "package/mali-driver: fix build failure with Linux >= 5.10.266 and < 5.11"
---
 package/mali-driver/mali-driver.hash | 2 +-
 package/mali-driver/mali-driver.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/mali-driver/mali-driver.hash b/package/mali-driver/mali-driver.hash
index 38fe03f459..5d3371cb28 100644
--- a/package/mali-driver/mali-driver.hash
+++ b/package/mali-driver/mali-driver.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  12623376da6c8a92c5bbbf5e71d8a61f5b88a0c68a17a0dfda26fb64af2fe00e  mali-driver-fd0865346db356f08295df49f96ce0df47ccdd2f.tar.gz
+sha256  9bdd8d001a52c3bf09a3309a847ccfd480ee4e2fc6fef9fa8037244baedc5aa3  mali-driver-697015a8f6ead89f045d39e290a8c3c487083dad.tar.gz
 sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  LICENSE
diff --git a/package/mali-driver/mali-driver.mk b/package/mali-driver/mali-driver.mk
index 9fde901bbd..554cb0a5ca 100644
--- a/package/mali-driver/mali-driver.mk
+++ b/package/mali-driver/mali-driver.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-MALI_DRIVER_VERSION = fd0865346db356f08295df49f96ce0df47ccdd2f
+MALI_DRIVER_VERSION = 697015a8f6ead89f045d39e290a8c3c487083dad
 MALI_DRIVER_SITE = $(call github,bootlin,mali-driver,$(MALI_DRIVER_VERSION))
 MALI_DRIVER_DEPENDENCIES = linux
 MALI_DRIVER_LICENSE = GPL-2.0
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
