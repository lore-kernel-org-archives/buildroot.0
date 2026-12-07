Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 659A7606A31F
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 10:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CgaH8xzX;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=OuKO/zxz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2DC6D405DD;
	Mon,  7 Dec 2026 10:52:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i41NQS9MZ4i4; Mon,  7 Dec 2026 10:52:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 31C48405D7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796640773;
	b=iWQaXeFBhAxjgh8t9uZhJyCncSA9iF9d0BeeQ/qry/igqs4bXDB0Nhp/dvFaQ/QU873w
	 wEsQ5Jlx8/K9YGjWdSGgD3j4NNkidw4uNVHYILWRFdVdElgYhFeFcWmejo5qk/7EycDMS
	 cahu949YwJxTm3MThjbH+Chy/X/t4LVE/yjATZE2FyJf8yQugG76jmvGTgH7KzmvEtBEX
	 JdRdag2/HYSz3uA7Ln/vIz6b2hUoWHgSuaHnPZ/2zW6fxAwIfI0hnfO4RVxdJejYkXHY4
	 lYqFbQBr3xBxnDpXTBmA8zP0zMpl9lvx+JVtlJ9we/P7ytxVh2oDZytOPLfPHVHabuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796640773;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=LwMVUOnp0hDxLoIHsEgiPhujihH9SJRayBbqvCaYZwM=;
	b=Cmv/Sg9ZoCa0tR8aB4g6cPuwjWZS94BGaW9CkiHFcMfa7bed/ZDNlezk2GHJAgWXII3j
	 Umyer2x+dkV8fT8wf3M4PEfocnDstXPM88vuNo5If5JtIKyCJAmtQfmZyoATIpbUljkTZ
	 QNenkypXwRjp60w9mIlIURjvRt+E7+5rB6/ZokQ6lUU1IRdWdFASUvNjEGKFQulBYWXJ8
	 oyuAHOp9sD9sCgT0Cfq38tjS8g0SHJZRMACYvHX2X2VU5Cpp5DfcxTMFHRTrdozEU9g0i
	 2UWq64BSP38Sd9wsG/Uf2lJmPJtlOmFhGajs8qJQtYAZ7GoMWeZtugL951pM6hDi6EA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796640773;
	bh=LwMVUOnp0hDxLoIHsEgiPhujihH9SJRayBbqvCaYZwM=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=CgaH8xzXhzJpvkt9za4Er+uuK3kobt9M24Iq1lOEcrpjyhin87LyXQT4qgcqoJtQE
	 /CspSCWtkUxAdZWPDbcnoPV9VsvT3Tv9aovGNq7m0xtRFp9TCQIhUpuk74LVCi49l/
	 iLT2orGA/xXavQfcWy1K9y0P5PnVhus4+WMT6g31D9/aCkU2qKdW1rQv2j8WlVALmo
	 nBILCP80+geIOfjkYSGgT06MDiZ4MP5WkLvbPa5VZL5HGfhloL8rMa0XVnPAKSG2FN
	 vyrQOuSNBxXrCB2ozl9hkxjFp4fqDaPoaPliwVbYYy+wEfjj8wgvaGdSOYn23Vd0Il
	 vOrYqJByeEERg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 31C48405D7;
	Mon,  7 Dec 2026 10:52:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A120795F
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 10:52:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 85122606D7
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 10:52:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8TCIZZU2dC05 for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 10:52:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2458E606D6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=OuKO/zxz
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2458E606D6
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 10:52:49 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so1971848f8f.2
 for <buildroot@buildroot.org>; Mon, 07 Dec 2026 02:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796640768; x=1797245568;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Kli049LV2eWt6OZ9ntXnqrbQyzTt382tpWX+6N0tZhI=;
 b=OuKO/zxzvbdRA2HxJHWQgcsgC20d4/S2JMcIiIAyhLuAEMWhPUPbXN5I4GBzDFm7BO
 xpHH7FlAj8a2mJ2eG5/h5mRkgMQwEj/AiRKajlNbxuV2r3ZQjh3yY1/sP0piwSIdB1ae
 b/eKiQ/El2yhk+Moh49tL0oLpr3nBLXBo8s7A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796640768; x=1797245568;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Kli049LV2eWt6OZ9ntXnqrbQyzTt382tpWX+6N0tZhI=;
 b=dymlKVbH9ZcIke2qfQ3O9Rx7PrTTOiaJkwALG6kaM2ZqqLGWph4GluGfnROpS4+UgG
 pt2tAOauj8kyDlp4EaZxAqXLYbXOw3renixYtgWya8xdI+eqtvNeFNKapsDZMvhw7F0F
 6GC/Uc2Uoh8Db9yju1RRYbVSwlE0FCfhIpKRKF/2KYlnO/iJvc5hZYPvE1zpF0qEqCYi
 k1Zc/9/SfuDHc8tTkHWW88P70Hm1KQmkyej3HsxQenN5fZwIjdUczS37WU2j73MIMhSH
 tyvZLadM+1yDyY3i7ECGgxiFEMZIWdTGZb7Vm4UkFWrD2pMCoVHHUASzMPoupSeXAS/w
 XCKw==
X-Gm-Message-State: AB4q+uErXqexF3ZydEBOkj6jVRWfJazK830ji1XdRrRoqn8FBj2DzCQM
 lmyFT+M6FjYCEZfS+Oi+jIOl3sWW/XBOJUR8PHdziJzDOnYfg+jKQXaUvgaPSY342wEL5HBVQg9
 p7Zu9
X-Gm-Gg: AZFdTZepPNrPWXxeCQCVIEjhdmQjhc0IO6UqQzLIS8Bh8nFiRQ3YBbgb5DJ2BhOx0xH
 JqHuaUX0n/HSQlh8yu7EKcwgFWSlgMtXg3kieCuSIzYDkSYtLoY+zaoHAtSmLa65ZrNlIyBJdo/
 BMMtFgiWzoFsrfs/jMRAOzqWws9s9qyBErhhHGSDBKft6ugqGox8fkqcetO3/xgalBayATpkq3W
 +pU6AKBeFEZo1RnY1S4yzsEN8GrD24d3NBEpHLsT/SpZs19H5VMaXFuUKvk8IoqwBqCqVl55nCU
 AH28D0lFL67v1NWrkF+UKql9Q5SYbVUt0xpmf2ie/TRFnSrYzjODbExHxXR3/1/fm/gbNTKRlIA
 8UQwBUV+LEqBK9DwGWsoheHvmXEMFZnrlBnyD+myF/4JbIrcp645lmkOKP0xOCr3C/CEkBNJf8P
 92kHT9J7c5wZYS3G/NwortlAACEQBPfrkEIH0PBwSURY5QwPUUXpjYc5QOE1yLerNovEx6iQTDi
 WVXm8Q1pqdY8WTHB3jpfVwBIqGeleog1R/cEPJ/R4q/P3bpwpwrW4wivmrh9UZlQakMrcmjOGu5
 qqdxHxyDR8OnlN2UCqrBfs4w3Y4xV2Gsr+PHxMTnFgPMFNjuktKuRINpjhOYH/F4BArLT5B+OoT
 Jimm8IK7IaK52nlsGX615Nf/3oMsUfinBCR4kPSI+A3LGS8mYaAIx+kB6+zKJF/lmUlfkCrgoyN
 9AXnWQCA6kMABezArrkrdlUA2Qbg==
X-Received: by 2002:a5d:5f95:0:b0:48e:7508:bc12 with SMTP id
 ffacd0b85a97d-4d1e9b1f9cemr21515511f8f.10.1796640767930; 
 Mon, 07 Dec 2026 02:52:47 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1738cfa05sm23901554f8f.35.2026.12.07.02.52.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 02:52:47 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: buildroot@buildroot.org
Date: Mon,  7 Dec 2026 11:52:44 +0100
Message-ID: <20261207105244.21986-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/cmocka: bump to version 2.0.4
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>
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

Changelog:
https://gitlab.com/cmocka/cmocka/-/blob/cmocka-2.0.4/CHANGELOG.md

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
 package/cmocka/cmocka.hash | 4 ++--
 package/cmocka/cmocka.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/cmocka/cmocka.hash b/package/cmocka/cmocka.hash
index 2e273e7a167c..4bd27aebd203 100644
--- a/package/cmocka/cmocka.hash
+++ b/package/cmocka/cmocka.hash
@@ -1,4 +1,4 @@
 # Locally computed, after checking pgp signature from:
-# https://cmocka.org/files/2.0/cmocka-2.0.2.tar.xz.asc
-sha256  39f92f366bdf3f1a02af4da75b4a5c52df6c9f7e736c7d65de13283f9f0ef416  cmocka-2.0.2.tar.xz
+# https://cmocka.org/files/2.0/cmocka-2.0.4.tar.xz.asc
+sha256  3791c0dbdb3f685a6f199c1f80b75a02b3eb5f43c807163eb7e684f2342a6565  cmocka-2.0.4.tar.xz
 sha256  cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30  LICENSE
diff --git a/package/cmocka/cmocka.mk b/package/cmocka/cmocka.mk
index 747fd7b18992..32f98d2d132e 100644
--- a/package/cmocka/cmocka.mk
+++ b/package/cmocka/cmocka.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-CMOCKA_VERSION = 2.0.2
+CMOCKA_VERSION = 2.0.4
 CMOCKA_SOURCE = cmocka-$(CMOCKA_VERSION).tar.xz
 CMOCKA_SITE = https://cmocka.org/files/2.0
 CMOCKA_LICENSE = Apache-2.0
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
