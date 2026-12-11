Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2417B606A327
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 17:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XOZBDLFj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=naun7hlF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E6F1E81022;
	Fri, 11 Dec 2026 17:11:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r19L2GCdKSOJ; Fri, 11 Dec 2026 17:11:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 033D880DA9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797009099;
	b=GWUGbgr4RgecV6vHm9MNsrstTL63Tj8qubYBQcMBCfKNQUrqJzBHXMwGjh0MpDwjn/P6
	 ZnJteWFxMX1RX8nmGD1yaD7uuDbiRPWsHCjp8AwT5soAk0x87i4Wqwamq+JgdgtW4zLP5
	 NVAEJ/1AskHQsLVyxLF4RXFwAS64+r5HemleDBMUN83vsOV5B1cIE2XQny4vtuKONw03X
	 b8Y52DyzRPFQRZZFBxu2IzF0eQ1hqDIrnxcMXPq8rtc6DJcNbdqGJ6YfCLPwh525HUQR/
	 4BEWr0RPShI2z9y903kCLiWfa3YQowUZToib4X4Hb93m6HXLfvNV/HasA/wBY0nBL8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797009099;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=LaniSGwZMEKevjK3yfxMX09y05T0W/r9rDZiJeswwR4=;
	b=HvEnB3gTETWtRWKyAB5LnKgSryZEvVEQjpSDIBqjbIJ/fll83ma+9f9/8OlTVVAAs99Y
	 j2QVkLBDyZUbLgYzTD5eid+re6i9ogmeteCdXl4CK9mQiDTcKH1sXCAYs0x5WOj7AqyAy
	 sNyqu0rKz21mhjNA+A5z12QAWDUqkwP+2kgUbsNx/EevA/oLCgftHWHDtBWfj69+Y2DZc
	 himp/lcYA6ADmzmk+MGtNkbrKPcStjutyWcealzcSWtJF9xP5DTpBZLHijLyRUA2R73el
	 2KoAby6hFv8UCZO8DWZ9xFzGQ2lavS9pNIRwfyFgrFDBRdOj/JfKrmkgFc1m4TobGrA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=naun7hlF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797009099;
	bh=LaniSGwZMEKevjK3yfxMX09y05T0W/r9rDZiJeswwR4=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=XOZBDLFj6oNqk257zmQROI5zexvgACQ8Po7yjsw4ubV9H5kaxtXZJEuxJQhB65r82
	 Zikxkeu3PSn6tweH50LYOadUb+WrlnfzyrHW05WA3cDqHGqjzVM4Hjus5vXCYQcZj2
	 xNiYHXjwhcKXWu0PO0tak+YvqiQSjTqdsLtJxZxTQwZ1uwHY4Jo1ssdrCZmTxGxgfE
	 oWv9ggeq7VV9xaKuq3pCjat0oPq76KaFFEaKTksfZRQ1xxwiOdnVSgvV1lanAqsdHi
	 uuK3ZTmX7RAl6RLMkioaJM8Ixemrrl8vMu865ko4NzxW5uT3yQJXCLWJJG2x1NahAo
	 pVzQDbAW6HuJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 033D880DA9;
	Fri, 11 Dec 2026 17:11:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2738B2FF
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1977880DA9
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4pABr79fSsB7 for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 17:11:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 22FA080CAF
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::332; helo=mail-ot1-x332.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=naun7hlF
Received: from mail-ot1-x332.google.com (mail-ot1-x332.google.com
 [IPv6:2607:f8b0:4864:20::332])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 22FA080CAF
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:34 +0000 (UTC)
Received: by mail-ot1-x332.google.com with SMTP id
 46e09a7af769-862aca1ed4dso480704a34.0
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 09:11:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797009094; x=1797613894; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=kVDNjLREBX75sMyS9+A3u2CbEhMecqyTN18tATfE2cA=;
 b=naun7hlFXQ19JRgSjJASdRPChaVBcXRzV6BX9RczlfzmUhhAy4M68rGVa3IbIqygf9
 +NTKxivcKBC+Gq+w2D68OJUnu2ZLih2xc4pa3JDQRTj7Xeitxrs8ufVKTvfclyvmry08
 txkNmBBPVA6hpoPvlybGAs361EVMlRzCSOHeXC2iKFpZI+kCmLp6PtwXrCNUh3G2dTtl
 qof7+zDdWNZ/4ESG5U/YPmjZwH60+mrJeqOV4OAnJOqP5+0YF5vN/H4a2Rbe4sB9z4y0
 ht81g+9+n5HAeno4HWIOL3CRFwE5r4zSaDQJqmeYjAxQUdtMk2KHBMKaNMvSvNo4idEt
 KPEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797009094; x=1797613894;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kVDNjLREBX75sMyS9+A3u2CbEhMecqyTN18tATfE2cA=;
 b=W3vWV/FODou3fS/xffqOgSolRIhaeX53Obcxc7dvhOpypRzbe0zisIJ7BS0SZ63Qo9
 SxBV0sEsc+XxIA77SopGT2q/3hf+eJw21wiPqMRptZORjXIGhCOG1tBaTdwhT/u5Hujv
 y9Scro6hmnih7EtmLURuidIGvFQ4xplTCvOwz+iG/+D2uaD2Gu26XgHDjqYHyB0c91GN
 1kVzEVcSx8qdrNyC98pRyp9faABJHp+bNHazSG7Yvjk3bHgnCmOP1eU3HmvW4zRq0HBc
 rQGkdTKhjkPe2I2MXNN/VTFH9pIpkwy99m0deYdsqKqoFLsuGNZdDPfVyCtbg/EyuB6I
 seDg==
X-Gm-Message-State: APuU4Z8TdTlHFbNsWAV+wTk/Xs37vdpsO0PvXzn8Wf2F/4afdGQUz2ps
 EwRL75as033FriubZs0ad8M4E/T39lBm3fAt/rStSAqlZ5pH9FpC4Gik7tIp5Cz1KwM=
X-Gm-Gg: AZFdTZdSNybCzT6bZKrTLTMjCE5ocZkFRySd6y0wqD6J58563lecge1PnXfwtdZixHo
 QW0giUWz94sJ9c/mgSWYCxeIk27iy4FQvhUUCmbrMKvzaemTA5/TWhFyW7fzMmf1osbynQioBDx
 QqZSWV91AqcZ+CBD/furPpnzlIi2t+DOYBBC4AeJZPyWMRrthJvCtj1nRONnVcqPykeaNdTPJ2p
 T77WqfSN3f+8RGSaFx7iDQPrHJ+h8WTjHDu90ZDErF7IzNVFZQzCE43hONQaMr/dfxrUcjUWskw
 eg/7msxz+HDFGUu4sjO/fXXLPGg849NyeJhCPFYMeJCZg0m+YH0toRo+0bP6DSdnxp8j9pM/PrR
 hedzxPXBHvYUe3CanqrHGY2i1fxnmcQUKXFsace6tuc8LTAvUBEtfrobaLBRDSuu6B/PtCmv8xi
 asDz73nD+55vODd0KfMLv8Ynuq/M+18GldoQX/JRYhyZPVsI2pPkltlfWihGLrejUkL9aQH/5hu
 N3a+lVDN/yAYwhUbWQ12ltsJjafXlR1c1nOBRCQwBmpKkCpazZ3jJhxfbmlZDmiLjIkSFr4jTw2
 9ponrQF3jgUNQRF43zPKJjr4R5dqbMO9H0FbDKTMquVdVgWs+YG7YAQgvxtLbXXvPZ/yJkyDw4X
 rguODTBKgfDUmUuikhh0JpJGsDYmgpPVuw/uDfa1vhSYsG2jnMWIc/NY49h5tFD3KsPfBwpo9Xm
 eKh11EjgSh7b357yB7ziQLR9V2hZIQDfZf1ru7nYQDiPHgLmHAN0VvPHiFZ6hWasLbCZ/f4MTUu
 HZYlzytVxJNRlMOGLl7iaN/Vg==
X-Received: by 2002:a05:6830:82f4:b0:862:a0ce:f55b with SMTP id
 46e09a7af769-8645bfdb323mr3001784a34.20.1797009093612; 
 Fri, 11 Dec 2026 09:11:33 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86460d5778fsm2042827a34.16.2026.12.11.09.11.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:11:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 10:11:18 -0700
Message-ID: <20261211171130.3630445-2-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-libconfig: bump to version 0.2.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Search the staging sysroot for Boost.Python and update the fallback
library name to match the target Python version.

Use the three-clause BSD text now provided in debian/copyright:
https://github.com/cnangel/python-libconfig/commit/83cb4c72ff6f1f397057555d3d62025955afd180

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-libconfig/python-libconfig.hash |  4 ++--
 package/python-libconfig/python-libconfig.mk   | 12 +++++++-----
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/package/python-libconfig/python-libconfig.hash b/package/python-libconfig/python-libconfig.hash
index 6d77fad5c6..74a7b8c2b5 100644
--- a/package/python-libconfig/python-libconfig.hash
+++ b/package/python-libconfig/python-libconfig.hash
@@ -1,3 +1,3 @@
 # locally computed
-sha256  f4cfb7e60b8fcee32ca3392c99932c579038db0852c1c2c42d7c4b859eea3c5c  python-libconfig-b271c3d9dac938ad5cd29b67bd08cc5536a5a391.tar.gz
-sha256  7e47579751c8125eaa031fd10b197d3956d231323598a42612f30abf19c7fed0  README
+sha256  23fe61df173d4f73840b7e26b843122fb9ef40230d87d457c04ca9b02a31961c  python-libconfig-0.2.2.tar.gz
+sha256  b188bac4285e0ae7c611229d09947c6462a87d01bf15a19e660e2a7ea3a72f38  debian/copyright
diff --git a/package/python-libconfig/python-libconfig.mk b/package/python-libconfig/python-libconfig.mk
index c7d87f408a..aecf7ff3d6 100644
--- a/package/python-libconfig/python-libconfig.mk
+++ b/package/python-libconfig/python-libconfig.mk
@@ -4,18 +4,20 @@
 #
 ################################################################################
 
-PYTHON_LIBCONFIG_VERSION = b271c3d9dac938ad5cd29b67bd08cc5536a5a391
-PYTHON_LIBCONFIG_SITE = $(call github,cnangel,python-libconfig,$(PYTHON_LIBCONFIG_VERSION))
+PYTHON_LIBCONFIG_VERSION = 0.2.2
+PYTHON_LIBCONFIG_SITE = $(call github,cnangel,python-libconfig,v$(PYTHON_LIBCONFIG_VERSION))
 
-PYTHON_LIBCONFIG_LICENSE = BSD
-PYTHON_LIBCONFIG_LICENSE_FILES = README
+PYTHON_LIBCONFIG_LICENSE = BSD-3-Clause
+PYTHON_LIBCONFIG_LICENSE_FILES = debian/copyright
 
 PYTHON_LIBCONFIG_SETUP_TYPE = setuptools
 
 PYTHON_LIBCONFIG_DEPENDENCIES = libconfig boost
 
 define PYTHON_LIBCONFIG_FIX_SETUP
-	$(SED) 's/boost_python/boost_python$(subst .,,$(PYTHON3_VERSION_MAJOR))/g' \
+	$(SED) 's@"/usr/@"$(STAGING_DIR)/usr/@g' \
+		-e 's@"/opt/@"$(STAGING_DIR)/opt/@g' \
+		-e 's@boost_python37@boost_python$(subst .,,$(PYTHON3_VERSION_MAJOR))@' \
 		$(@D)/setup.py
 endef
 PYTHON_LIBCONFIG_POST_PATCH_HOOKS += PYTHON_LIBCONFIG_FIX_SETUP
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
