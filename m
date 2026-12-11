Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFE5606A31D
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 17:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SF6reuX+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jbLiMejD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B7C4560B49;
	Fri, 11 Dec 2026 17:11:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rZaG9ZaJYSjt; Fri, 11 Dec 2026 17:11:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 971B560B2B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797009108;
	b=QhZK4vK0LjFF33bFPRLxxAeKIuZ+aO87Pbhym1pgxpVjlZVU6/O3kq68q9fJ+UjvZ7EQ
	 weZPi7Fz4Xz5qfRMG9h5tO9E3r0R4/AAoJsOETNMGxcipH3NDy2vCm5cTw0QB8/EJmi8d
	 mqkB4/BIk5zFmMaGrvSEZzGsP60OcovVb4SxCwJ9lxQkB49KMh/w1pylllthHrNz+RN73
	 xbVS+tHjD9BgOtw1F7t+9DgpZf5hEFAO2RH1et2ZSdMjWdGQW5wp9gF5KPhiGZg3zF3ay
	 qsY9nKChBMYuFatJw+REgUQv9Z2hUBbpIkX0zcmGgiX3x3EkofaRKL8fQdNrV1Gq+OA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797009108;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=dUcmKrDj52+LhAPGxucnxqSCsIDIjmPEeyT5aVLQXHI=;
	b=PKQGmeksCw2tipryZx0v4gduxgQuK/238FYileRame0P78oyqZmj8YSCdpGUMcbB2oZH
	 ocJwbySfwW1RnaSV1vPxwxHO3YK3BtTV1ZlsbQpMJnLcLt+Kq/mxBjQ6modA5BwHycTw2
	 Yplvmri+99ggk5mcqkdOkmqfFaROFzBCicblHPdG8hyVgoozbAmV3jukEH+rIz6AlOGco
	 pS7cIDAituH4gaXZLnXHjRSVVS9LPBNex60MzqfgT2+LlJMy7fyi/9RNa16f6DlFHKO+K
	 VmRkkD43B7Ty44uHxKpZdir86Rp5IuOjm1jwShf1Wgbil3kuxmjWrKmKhHY5ZTbZ93g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797009108;
	bh=dUcmKrDj52+LhAPGxucnxqSCsIDIjmPEeyT5aVLQXHI=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SF6reuX+Yarnl0BrUgWC/iaKYY93NHpibXMZJVO4anllnPsq6sfZOdq02m+/0bCUT
	 LV07+SEfmmEKptjXBK3bnNQ/GlmnId7ajBLY5dUIg9N+H+5yahsi08y30J8baHi1yy
	 b8p+9QO3TV0WJSxEQ1ZizcjufTDjP/WAWf1EbklAgsJcl+NZ5aSBM4zyQBu1ESJb4v
	 /VDu+fnmKCa3444ENn5acGGGQClDAvsOODT5rh/CyZI8yVCV3c/MDIQWFfojVDM+z9
	 4s4HDaV1eAQwhaEa0O/v4P7/KwzVj8MOWFAAl1ZXIXNNoWJNhC0S3l1OzYBJGuqH0h
	 A4VMrVmr7mO4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 971B560B2B;
	Fri, 11 Dec 2026 17:11:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id AD13E2FF
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9EC75400F2
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FLvfruH6MQS6 for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 17:11:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B6EA54007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c33; helo=mail-oo1-xc33.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=jbLiMejD
Received: from mail-oo1-xc33.google.com (mail-oo1-xc33.google.com
 [IPv6:2607:f8b0:4864:20::c33])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B6EA54007C
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:42 +0000 (UTC)
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-70b875f6f13so1296025eaf.0
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 09:11:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797009101; x=1797613901; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tOzdlfocBIFnmiKnKoSkECwjZ+80AMyUXFHPPD2oUg8=;
 b=jbLiMejDFC8psAxCVlF/ff/RnEdvcYp6jnaktuPZUX2NJhf3H0grQ9iO8VDwndS1aj
 ctpdxnmPqsP1HlwCIvYUycDT3Pdq283TcByNmKqCPP71/HU3glFMqi10O4iH8yJYfzOj
 qBI41wCwwKkXQmLz6wesUX6Pn/2wozE5bbWJIpVepxzFHSY598YAlyC178d02j8zDgyr
 g6L+Eh2eKd2Ge5NhSxxE5QCEu3inQv+AGo69nvbn/oMpfQsam0WDCeN+BWf8CPp5M/Vs
 u9nscq3jIc4bnDz0hKPNdVl3KHoJtv9lWib7zg9x7PZ9aAFf8jWpnOk22mRT2VljuHQo
 IsmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797009101; x=1797613901;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tOzdlfocBIFnmiKnKoSkECwjZ+80AMyUXFHPPD2oUg8=;
 b=vCkn8ahr/IcOTRRKDy7ZiL65DqkL8Syc3behJ9kxsXKT8PNjl08Kman4vGEyNwx5IH
 X0tzNHJpPFi1hoIKHHSf9u7ha3uH2QBxKUL9i0NYq14DLhqUpyox9QsJVrYnAGQB7S5v
 aiv3DYEaWVNM5osfQRuwRi/0xs4xTYpqBrAJ3tyTC6I1WtojREvCBCg5x9Hj4lAJQyP9
 8ZeN7rR890A+I1dDB6s86n0+y8bz+VFXn/ljmMDd5PKzHXFfPf/sUcJN5RahYbZe0UhB
 RklBjmOIgto1f+amdvyh2Xh5l+/sC5hrW+qpiF+BSnUgtRxU11HXQ+khhuwcQiK7xoxM
 PWkQ==
X-Gm-Message-State: APuU4Z9KYdexFgst8NO130dpXy+KfiunYWKcBtdsjblxCK1XNIAsawCu
 Nq0CmvNGfzpYQXGMHWzf78aOFZp0X+K2ta+6OlNRjNFx1e83F7QFcc/VNXhMn8jxnZE=
X-Gm-Gg: AZFdTZd4p+mbnMMv+ipP6XeSS4QDwuLgHeZSlsh6m58s9H0Sm4SQXo9EMPvRGwzngbE
 TOn/MWEQWInZrwDpk/Xa7dMZboMOEiU5JTIuvZCNXc7ne/XtLv7r9bxMMPWBP5t7ICmCQKCRYTK
 3Cwq5BA3IAq0MPTEfPz9ZTV5BAtLdl9/74nIcjH7ALokRKr6hmYwGkYf5//1FPMsK2Hebbw4rpF
 gSQGX61zXZ6LR64ffagChLbWhPrkPyvYbL8LSJMwcy+zxLk5k5MPG0A28d5/V52hVtxj4EAWpfl
 Rb0bKSwiP45oNw7v0J4UIuqp4MyHrfSazYxIvOPFXFnd5OLn91S0wLzhIwjApfIql7a3xzzzJt6
 weD+e7u8QBnDQTUh8gQNrH6mqYYT1OHjDR1iSyMvo1EDwDiGgNG56sejnN96/xptSis9HRzSjrM
 +t9Qvdlgz/X8xzFPBqK5c5zW53pR4Q3N3qM+Pk7q70rB93DNoMsnzZDHr7eU/6C+liFETM4B3Np
 a5vSOK+3SiEypKi/6JNxX7U1I3pFIp3TjxdI0BToLOn4sNg/iBHBl6AurQNAZxK60hgM416pM1i
 D6M3sxLsk9PARq6Ci7YvMirliyFAHuouPq0GbT89QkkooFeCwQZPMDAWN8iDbSahVE8oJWfzaku
 nwtvtuunXEebiwYTSLmchstbYgzG7X06gTWgZdF1zdRA+J16/aU3AJk3dcx9Pzf8M6/yHhKxC+7
 rzmHVcNRViVmCJdEHwLlvv4DcIfyY2U5ra6gc8+45hubarV5axmjPgkji9WJpsDCjXZEPx57RgV
 9NDoRHd9Nhxd3IKGxbuvqqHAg==
X-Received: by 2002:a05:6820:f0c:b0:71b:d171:2803 with SMTP id
 006d021491bc7-71c4cfe6887mr2814239eaf.90.1797009101260; 
 Fri, 11 Dec 2026 09:11:41 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86460d5778fsm2042827a34.16.2026.12.11.09.11.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:11:41 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Cc: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 10:11:23 -0700
Message-ID: <20261211171130.3630445-7-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/setools: bump to version 4.7.1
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Drop the patch that disabled the analysis imports to avoid pulling in
networkx. Both host and target already depend on networkx.

Match the updated, type-annotated library search path in setup.py so
the build continues to use the appropriate sysroot.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 .checkpackageignore                           |   1 -
 ...e-setools.InfoFlowAnalysis-and-setoo.patch | 113 ------------------
 package/setools/setools.hash                  |   2 +-
 package/setools/setools.mk                    |   6 +-
 4 files changed, 4 insertions(+), 118 deletions(-)
 delete mode 100644 package/setools/0001-Do-not-export-use-setools.InfoFlowAnalysis-and-setoo.patch

diff --git a/.checkpackageignore b/.checkpackageignore
index 9b89fee574..7edd2d0e7e 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -791,7 +791,6 @@ package/seatd/S70seatd NotExecutable lib_sysv.Variables
 package/sedutil/0001-Common-log.h-time-2-needs-time.h.patch lib_patch.Upstream
 package/sentry-native/0001-sentry.h-include-ucontext.h.patch lib_patch.Upstream
 package/ser2net/S50ser2net Shellcheck lib_sysv.Indent lib_sysv.Variables
-package/setools/0001-Do-not-export-use-setools.InfoFlowAnalysis-and-setoo.patch lib_patch.Upstream
 package/setserial/0001-build-system-fix.patch lib_patch.Upstream
 package/shairport-sync/S99shairport-sync Shellcheck lib_sysv.Indent lib_sysv.Variables
 package/shared-mime-info/0001-Remove-incorrect-dependency-from-install-data-hook.patch lib_patch.Upstream
diff --git a/package/setools/0001-Do-not-export-use-setools.InfoFlowAnalysis-and-setoo.patch b/package/setools/0001-Do-not-export-use-setools.InfoFlowAnalysis-and-setoo.patch
deleted file mode 100644
index 67a7395c3c..0000000000
--- a/package/setools/0001-Do-not-export-use-setools.InfoFlowAnalysis-and-setoo.patch
+++ /dev/null
@@ -1,113 +0,0 @@
-From ae84e5ef59bb24d5b8fd17e6756952f42c2d5c36 Mon Sep 17 00:00:00 2001
-From: rpm-build <rpm-build>
-Date: Thu, 23 Feb 2017 08:17:07 +0100
-Subject: [PATCH] Do not export/use setools.InfoFlowAnalysis and
- setools.DomainTransitionAnalysis
-
-dta and infoflow modules require networkx which brings lot of dependencies.
-These dependencies are not necessary for setools module itself as it's
-used in policycoreutils.
-
-Therefore it's better to use setools.infoflow.InfoFlowAnalysis and
-setools.dta.DomainTransitionAnalysis and let the package containing
-sedta and seinfoflow to require python3-networkx
-
-Signed-off-by: Antoine Tenart <antoine.tenart@bootlin.com>
-[Refreshed for 4.3.0]
-Signed-off-by: Adam Duskett <aduskett@gmail.com>
-[Refreshed for 4.5.1]
-Signed-off-by: Adam Duskett <adam.duskett@amarulasolutions.com>
----
- sedta                  | 3 ++-
- seinfoflow             | 5 +++--
- setools/__init__.py    | 2 +-
- tests/test_dta.py      | 2 +-
- tests/test_infoflow.py | 2 +-
- 5 files changed, 8 insertions(+), 6 deletions(-)
-
-diff --git a/sedta b/sedta
-index 9b580fc..bec89d4 100755
---- a/sedta
-+++ b/sedta
-@@ -12,6 +12,7 @@ import warnings
- 
- import networkx as nx
- import setools
-+import setools.dta
- 
- 
- signal.signal(signal.SIGPIPE, signal.SIG_DFL)
-@@ -68,7 +69,7 @@ else:
- 
- try:
-     p = setools.SELinuxPolicy(args.policy)
--    g = setools.DomainTransitionAnalysis(p, exclude=args.exclude)
-+    g = setools.dta.DomainTransitionAnalysis(p, exclude=args.exclude)
- 
-     pathnum: int = 0
-     path: setools.DTAPath
-diff --git a/seinfoflow b/seinfoflow
-index b4ad328..61f1ef5 100755
---- a/seinfoflow
-+++ b/seinfoflow
-@@ -13,6 +13,7 @@ from typing import Dict, Optional
- 
- import networkx as nx
- import setools
-+import setools.infoflow
- 
- signal.signal(signal.SIGPIPE, signal.SIG_DFL)
- 
-@@ -104,8 +105,8 @@ elif args.booleans is not None:
- try:
-     p = setools.SELinuxPolicy(args.policy)
-     m = setools.PermissionMap(args.map)
--    g = setools.InfoFlowAnalysis(p, m, min_weight=args.min_weight, exclude=args.exclude,
--                                 booleans=booleans)
-+    g = setools.infoflow.InfoFlowAnalysis(p, m, min_weight=args.min_weight, exclude=args.exclude,
-+                                          booleans=booleans)
- 
-     flownum: int = 0
-     flow: setools.InfoFlowPath
-diff --git a/setools/__init__.py b/setools/__init__.py
-index 1efd2cc..fe54ab2 100644
---- a/setools/__init__.py
-+++ b/setools/__init__.py
-@@ -81,7 +81,7 @@ from .infoflow import *
- from .permmap import PermissionMap, RuleWeight, Mapping
- 
- # Domain Transition Analysis
--from .dta import *
-+# from .dta import *
- 
- # Policy difference
- from .diff import PolicyDifference
-diff --git a/tests/test_dta.py b/tests/test_dta.py
-index 2398b3f..b943bd6 100644
---- a/tests/test_dta.py
-+++ b/tests/test_dta.py
-@@ -5,7 +5,7 @@
- import os
- import unittest
- 
--from setools import DomainTransitionAnalysis
-+from setools.dta import DomainTransitionAnalysis
- from setools import TERuletype as TERT
- from setools.exception import InvalidType
- from setools.policyrep import Type
-diff --git a/tests/test_infoflow.py b/tests/test_infoflow.py
-index ba2983f..9cd6ab3 100644
---- a/tests/test_infoflow.py
-+++ b/tests/test_infoflow.py
-@@ -5,7 +5,7 @@
- import os
- import unittest
- 
--from setools import InfoFlowAnalysis
-+from setools.infoflow import InfoFlowAnalysis
- from setools import TERuletype as TERT
- from setools.exception import InvalidType
- from setools.permmap import PermissionMap
--- 
-2.46.0
-
diff --git a/package/setools/setools.hash b/package/setools/setools.hash
index 26b893c09e..667c85579d 100644
--- a/package/setools/setools.hash
+++ b/package/setools/setools.hash
@@ -1,5 +1,5 @@
 # Locally computed
-sha256  3fc1d663bbe00e3e2c3f97b371ff55b468e70d7965908cfde35ccc8e55bb2491  setools-4.5.1.tar.gz
+sha256  13a39cdccae7fc8454c41e5bf619514d84d7113ffcdcd0cf6ea7ef867a74937e  setools-4.7.1.tar.gz
 sha256  0e58d74751e394f39748c7b7b4039d6a883b5def9711160668ba962b52e69e01  COPYING
 sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  COPYING.GPL
 sha256  dc626520dcd53a22f727af3ee42c770e56c97a64fe3adb063799d8ab032fe551  COPYING.LGPL
diff --git a/package/setools/setools.mk b/package/setools/setools.mk
index 81ae11d004..a061447af5 100644
--- a/package/setools/setools.mk
+++ b/package/setools/setools.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-SETOOLS_VERSION = 4.5.1
+SETOOLS_VERSION = 4.7.1
 SETOOLS_SITE = $(call github,SELinuxProject,setools,$(SETOOLS_VERSION))
 SETOOLS_DEPENDENCIES = libselinux libsepol python-setuptools host-bison host-flex host-python-cython host-swig
 SETOOLS_INSTALL_STAGING = YES
@@ -17,7 +17,7 @@ HOST_SETOOLS_DEPENDENCIES = host-python-cython host-libselinux host-libsepol hos
 define SETOOLS_FIX_SETUP
 	# By default, setup.py will look for libsepol.a in the host machines
 	# /usr/lib directory. This needs to be changed to the staging directory.
-	$(SED) "s@lib_dirs =.*@lib_dirs = ['$(STAGING_DIR)/usr/lib']@g" \
+	$(SED) "s@^lib_dirs: .*@lib_dirs = ['$(STAGING_DIR)/usr/lib']@g" \
 		$(@D)/setup.py
 endef
 SETOOLS_POST_PATCH_HOOKS += SETOOLS_FIX_SETUP
@@ -25,7 +25,7 @@ SETOOLS_POST_PATCH_HOOKS += SETOOLS_FIX_SETUP
 define HOST_SETOOLS_FIX_SETUP
 	# By default, setup.py will look for libsepol.a in the host machines
 	# /usr/lib directory. This needs to be changed to the host directory.
-	$(SED) "s@lib_dirs =.*@lib_dirs = ['$(HOST_DIR)/lib']@g" \
+	$(SED) "s@^lib_dirs: .*@lib_dirs = ['$(HOST_DIR)/lib']@g" \
 		$(@D)/setup.py
 endef
 HOST_SETOOLS_POST_PATCH_HOOKS += HOST_SETOOLS_FIX_SETUP
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
