Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D57606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 11:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bwljPonO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AA3EC406F5;
	Tue, 22 Dec 2026 11:24:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VYwNqr8q4eeb; Tue, 22 Dec 2026 11:24:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A3DD7406FE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797938667;
	b=kiyTX5xiSDBkR/VSKgkADzusDCbGlmJmOBsIuYK3nIcx8tB/hIZS2L0G6HefVoAvJXT8
	 vzMi91H+x5wZ89qm2OISZQVmEGKPx3aqiIqEl2OkKXgTrlKQQaJRFU2KVM50OQIMHRk5v
	 h+sc20Q02rjsqZk747xntZ/wfoBbDqbGdyg9giNxMVJepbB7MP73RfiLhVfnu1Y+KPaEQ
	 z0No1mDYTsXjBg4pq2tsKMVI9pKWm1WXQ6elA3vYH0smEB2lMLnk+3ySxlwWSMGeWSYF+
	 w++AlnmL74lNObFSiSGDm6PC76EGGVyDwwsZuwe9TysCFqV8WJa6efLtCGVWMJcRaEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797938667;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=NfOphZCz59cds2MG9TI5xA+EZqZi1Q92g6iapn+xYpQ=;
	b=CmWPFG9KX24Eai8ndmu65r/G48wL/KRl05hAE6VYK4ImliTJD7YLT2PvZpa+mS57BAmG
	 WM3kMShMKJr2SFHcEV3P3dV7LgQixO3gtHZxqyPO5U7lBC9qBdiY25lUNZ1g9gVVfKzJK
	 uC54HcWlX4n1Maxn/O757OlHPakAOA3eQG9YERuYP4ypD87Cg6cLPwovlG5F58dAYVRFk
	 Ml6Tmji1ZIh9ZFfey3Ow5Z5WAaH54ff9oWWdTN49lFR9bsLO2+klzXRKsHef05mGz7U5q
	 yuzfQjK9+r09H0eWs9coQ0/7ZB8hbPap6nIYNl1aVzFLPggowcPXEtQWWFMMsyVlj1w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797938667;
	bh=NfOphZCz59cds2MG9TI5xA+EZqZi1Q92g6iapn+xYpQ=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=bwljPonOMahhpvFkR/G/r1HTTAzRqqRrCnkAVJBsksveeqcfHym8Aqg4GFW9SUC2o
	 4TDPEP+bXKZaC3QMyWWS3rsa76tvecB0QC0iBOs2HSCowU+FiIKhq90ktQaBLJR7T7
	 0uLDtpcr07B66Vt9DHogCrk2cdH2BNtkREFrPXCNouVxKb6eOEN/QDPOYJQ3m2jrN9
	 qW8IkXOKbRwpI4oJlGTSHlb2rmRbNuTx75kTIgXnu/sRkb7HQGfwlfMEDfmE/i+Ps2
	 RS8JYXJwFlEO7a1TyeRMN6842y2iAQNiqgx4HJO6Tr2Tkf88mQRQ44rvX/rLHR6PVr
	 7xgPbUZ1+O4TQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A3DD7406FE;
	Tue, 22 Dec 2026 11:24:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 22FA01A6
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 11:24:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0884160821
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 11:24:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JqA2_9NaOw6R for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 11:24:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CE0696078F
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::633; helo=mail-ej1-x633.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x633.google.com (mail-ej1-x633.google.com
 [IPv6:2a00:1450:4864:20::633])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CE0696078F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 11:24:23 +0000 (UTC)
Received: by mail-ej1-x633.google.com with SMTP id
 a640c23a62f3a-c598e30a5a8so105858666b.2
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 03:24:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797938661; x=1798543461;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GipbbUraf0wUPEo/YCXAQNnI2aDPyNjVe/vV4x4JVR4=;
 b=C4MjscX34Gp2TZK3JoejUI4ozlznNxzCuWuTksul6SJFzsppWiYcnBu4Z+bXt2ivqE
 TqPVGS0E7IRLhjUa3Mv81cTioEhWp+RbCbMvyAKXj27djXHVjcDaw74slwP7vJ6pNgdN
 /eDhkOuKTCZ37pO4On5Hs+TbUE052swV51T0gzjAMLs/MHqm2Bj/25A9kF+s6K9Q83ab
 ZJdH0aJzyD7PDXsdEb2f3KNnctQeWstCqltmOF7I18TSDH0OBch6XRNcjUSjp9o/ZVaN
 p332Xs2up6svkRQQsTiRuTfwyskFB9etxahCsm023CTw3bJSCMynwXO0lPJtnL/vDWLY
 RFAw==
X-Gm-Message-State: AB4q+uG4mGN/NrjnrZLQZLRfqavlAwCxvvEJE3lwCAFLi2cRip66qUOs
 ULYDjJKA8NQXut7iWX2G2zAtsZmT7GTnnJmev4RicaHavP71ZBuXu3NvNw9RRA==
X-Gm-Gg: AZFdTZe9teTWyRSYrOpvxWwU2K+mZCxjEqDQ653bXjy8ZwsDK++XhuBGjMSZ/W5jNgV
 V1KVgWwM9F4sSjUfe81Pnrc3zBODAFEKddshhHP+q23HR4dDLDr3h/w+qYrL0zftqjrm0Mr3xfA
 Tk+Dt/N0GL9dYIJFuQml1NjrIEuibb0opLwLTXfIF5UQniUfhVsDw7jjg+skmgyP0+/WHwB24w9
 ZFAlEcWrd0e7QEKEgMcz3FWxDZJVnWraHsXEr4oJ8SX6qhMQFJx+4kJMHCJ7jJhdgdG1Gi7Jh+M
 X27LcTvM4Ib1Iv5TGyWtt6K/HaqFhApbMrs/J5CLi/alfNDfhLnQLHiwXCxcsJdcEYuSpTnBdLm
 QOLqB4nknpRGK/9ydkbr6iXPXjqkIFBMq7I8y/HgsdybAXRvrXimtOowPQvtrWaePf7H978lgTH
 UxwuJzbjQzn1T4WUPBLkKGuIIGWim1054JJ1iIDAspi46NPYH/5FZiWdJVgi2TGH/XJ6gFIfoGO
 UepxeDEa4M63i78rUMjI5QF/tHU0BmNDewdV99EbxSlWbdf+lhY1prKNRLW8+R1wdjj0PFKZ9HC
 z/IkSb1LjKYa2Jtil1eQ1lxhdoD+oz6Aivdqj51eyBIe/PGb9jBimJPquvJoOJCbRRLucOKKF7i
 j6s5Vtcki5QzBdEYa5L2TCW+eTVDz3BvyTCouUQXay2pRSpS81UY=
X-Received: by 2002:a17:906:9c82:b0:c49:8fa2:4a22 with SMTP id
 a640c23a62f3a-c59ea82ef99mr116443866b.41.1797938661177; 
 Tue, 22 Dec 2026 03:24:21 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a632746sm236613466b.49.2026.12.22.03.24.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:24:20 -0800 (PST)
To: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 12:24:18 +0100
Message-Id: <20261222112418.3665612-2-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222112418.3665612-1-yegorslists@googlemail.com>
References: <20261222112418.3665612-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] package/python-h2: fix build without
 host-python-wheel
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backport an upstream submitted patch that removes wheel from h2's
build dependencies, as it is not needed with modern setuptools.

Fixes:
https://autobuild.buildroot.org/results/ea5025d5e3b3add73b098a7580024ae89a7e97e4

Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...01-Do-not-require-wheel-for-building.patch | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 package/python-h2/0001-Do-not-require-wheel-for-building.patch

diff --git a/package/python-h2/0001-Do-not-require-wheel-for-building.patch b/package/python-h2/0001-Do-not-require-wheel-for-building.patch
new file mode 100644
index 0000000000..920684ec6d
--- /dev/null
+++ b/package/python-h2/0001-Do-not-require-wheel-for-building.patch
@@ -0,0 +1,32 @@
+From 179c9fd67b1ee70463f14b6292895537a1392ead Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Tue, 22 Dec 2026 11:48:48 +0100
+Subject: [PATCH] Do not require wheel for building
+
+setuptools >= 70.1 builds wheels without the wheel package, and
+setuptools >= 82 is already required. Listing wheel only breaks builds
+without build isolation where it isn't installed, e.g. in Buildroot.
+
+Upstream: https://github.com/python-hyper/h2/pull/1381
+Assisted-by: Claude:claude-opus-5-5
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 9ea90be..d36de76 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -2,7 +2,7 @@
+ # https://packaging.python.org/en/latest/specifications/pyproject-toml/
+ 
+ [build-system]
+-requires = ["setuptools>=82", "wheel>=0.46.3"]
++requires = ["setuptools>=82"]
+ build-backend = "setuptools.build_meta"
+ 
+ [project]
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
