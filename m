Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F74A606A33A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 08:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=d/V3Sugh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=a1UtEq+p
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DDD5C80DE6;
	Tue, 22 Dec 2026 08:40:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XseouLXoF8sd; Tue, 22 Dec 2026 08:40:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 17B8980DCA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797928823;
	b=YHv2uUt6gNbGpbQWYeQs8rtC1YmIry5PqVzn7WFYKEAWWCI8o93huBRhrdS2EHRYpEu4
	 PJI8MWG0juunXkkmb6jqdi8sCmFcX7gMyVi0IkMT5UpoLJXwXCIzFomlROESpoRljb6vq
	 LMAMDuyJg1OUCltX1FOFk70+4IQn82aP+s4dMw8X3LZDGfRUxms5EyT3plNLKGxqkUbEs
	 El6c08oFIRe9RIz/593bPR19dvnNKjbetA8jYOY99AYw6bgGdZHjJbEukt+W+KZRp2cPN
	 rkbtvtt+j0Yh8sp4f2hK0SWfEdb5yzh3JdHPRNFicbXh1HA4XEfwf9NezfcuyPaoL+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797928823;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=5GkW7LeR4vE7NDHWaMuDal00S4SJ9BTcBUJSL9nrnu4=;
	b=J9KLY4GuQxO9bTcok2OBAScX3gOCm9Rjlp/KquTHKXyrHyiy45S7ykWDPrXhCrpwk5fr
	 snTK2HA0Qlv+g7UK4dqNbth2glIA3ssg2xtAVDt+7W9VaFIVVlrShW/Dvci3QvakybSsW
	 BQUdNoX38IpxW8FSiSQ9PpP5H9b/X4JN45fjIfLC2zaxtwH2HoqMDa4cjsGC3BA5CgT8E
	 lNFLxOfEZeyUR/nd/I/ID0rxwBuC+a7X4o6Ocphtg6HCoctiTNRsKTvWHIcogbD0Q4/wd
	 tZcyZetuSpHHzSowDY4/55Zfj6VhAN19yL39aljbyKi7Bc2oWzYO1O1DGh7+QXRYfBg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797928823;
	bh=5GkW7LeR4vE7NDHWaMuDal00S4SJ9BTcBUJSL9nrnu4=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=d/V3Sughrou7e/f9ChXF6M9y4mx955MBzN9nSD60HmWKOfPGFK0AnQQJwHsC64HqS
	 /aCvNNmFLn4w9OhJVycQrvY+R29xHjxk0oYFxuMunjSJzkcTPO35d2Fw06HQ+KXrje
	 LgPKJ9eNIoqzjL2nYyfPC0KWC7EaA1NPWxdFLLtIj1jm1KdVkyfgCVL9rY8Iz6dspM
	 SmZHkiA5/Kp4MmLlmfZFUybpCFOGpMCwqVVx9quLkElNHVU00k3rwfZUHA145lHX9i
	 ijHhfOu6L9rnwH8SyMwfV1jl6IfCzX1B3nxa4I86CdZBo8fun4z9UDLXjKTdSTcByO
	 /5D1IaOolAhNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 17B8980DCA;
	Tue, 22 Dec 2026 08:40:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A4BFBEC9
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8A60D401C7
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FtRtGISuqE5Z for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 08:40:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 67C2640120
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=a1UtEq+p
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 67C2640120
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:17 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fvPsx6cqLtleFfvPsxIbMd; Tue, 22 Dec 2026 09:40:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797928817; bh=zb4JCSaJ8elpRyAsecElZICPOLgyjqEqa+JJnuK9bZc=;
 h=From:To:Subject:Date:MIME-Version;
 b=a1UtEq+pwLQEYfKSqkquC2ihsf2ZCuVKPcQHJ6E6BItt5I3Ians7O1tcK/L7PpKAe
 CoWhQm1Uu7hKfI/1qLxxaT0VndE0+DQ27BzEkqxs8N5dFVTV2cKZlhv9Kibmu9vpw9
 ny9pENPMPKpF6CDS/SJOinDo9i29pzsOlE3F++RXii6S0sWkc+5oUh8wAqXP9YsUjQ
 CUl9hnlV+qYeaO/EIgjpBD8I6uMtHcTzS7vef9/F59tJoWWrxiAepTNYD77OQrp1ei
 Kj8vWg7xseG3isFUneYvfzoXTkLFsnlSXVDXwYrxGVu5aJ393+FmaAFpUvPDfJ1wpt
 UYmwCBMMCGn7Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 09:39:42 +0100
Message-ID: <20261222083950.198742-13-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCsYDJqkSN9emcG/UQ/CET/m5LjddlawEvmNeJOYDBTPBmhF1Apb29ACh6rh9/MrPVgIQHehwCtF9HjmjJ7MH6zJbyUCp61WyAqm2Qhnd2SDG4WHODi7
 kY/ejf4fxlnFBdhn9OII9rYsteGWaEk/7J5/pti8wluEUxZ7LPy10KaawK1+H5UcbzyziBN/dr0HW4cWyRJx2zeJSk6cYS3d0D2e2H+A1VujgbAciSapr2Cn
Subject: [Buildroot] [PATCH 13/16] package/kismet: fix build of the rtladsb
 v2 capture tool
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

capture_sdr_rtladsb_v2.c uses stdio functions without including
<stdio.h>, which older rtl-sdr headers used to pull in:

  capture_sdr_rtladsb_v2.c:143:9: error: implicit declaration of function 'fprintf' [-Wimplicit-function-declaration]

Backport the upstream commit that adds the missing include.

Fixes:
https://autobuild.buildroot.org/results/32ed268c837efae6be3efad2d9c0af469677706b

Assisted-by: Claude Code
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...ed-stderr.-I-think-rtl-sdr.h-was-imp.patch | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 package/kismet/0001-Patched-undeclared-stderr.-I-think-rtl-sdr.h-was-imp.patch

diff --git a/package/kismet/0001-Patched-undeclared-stderr.-I-think-rtl-sdr.h-was-imp.patch b/package/kismet/0001-Patched-undeclared-stderr.-I-think-rtl-sdr.h-was-imp.patch
new file mode 100644
index 0000000000..389e053b17
--- /dev/null
+++ b/package/kismet/0001-Patched-undeclared-stderr.-I-think-rtl-sdr.h-was-imp.patch
@@ -0,0 +1,28 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: o7-machinehum <ryan.cjw@gmail.com>
+Date: Fri, 23 May 2025 10:58:25 +0200
+Subject: [PATCH] Patched undeclared stderr. I think rtl-sdr.h was importing
+ stdio before.
+
+Upstream: https://github.com/kismetwireless/kismet/commit/ad6987d5f6db8228c8c30d4a164d2e388aa06364
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ capture_sdr_rtladsb_v2/capture_sdr_rtladsb_v2.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/capture_sdr_rtladsb_v2/capture_sdr_rtladsb_v2.c b/capture_sdr_rtladsb_v2/capture_sdr_rtladsb_v2.c
+index c0cd7b5..36b7559 100644
+--- a/capture_sdr_rtladsb_v2/capture_sdr_rtladsb_v2.c
++++ b/capture_sdr_rtladsb_v2/capture_sdr_rtladsb_v2.c
+@@ -65,7 +65,7 @@
+ #include <sys/stat.h>
+ 
+ #include <stdint.h>
+-
++#include <stdio.h>
+ #include <rtl-sdr.h>
+ 
+ #include "../capture_framework.h"
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
