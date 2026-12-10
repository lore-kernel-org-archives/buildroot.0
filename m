Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E567E606A327
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dkRHPRv6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+hE4I2v
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C359E40EAC;
	Thu, 10 Dec 2026 22:40:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A_Zvt3Q5-ra5; Thu, 10 Dec 2026 22:40:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E5C8040EAA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942405;
	b=JhduWGVQldre5ORu0tKxR2tZqsKfE0igUGy3KV0ZUHUEy2WBE7V00GxpdM9fHFe2UifK
	 dke7Ews4hhNqa8tpP2KJguOyR07flchJO5364wZSjo5rm6JoCMWT6XYIk5qArdE3NTdbe
	 RfI/OM2Zos8yLUaxKMOq0KkxCqqEe+urCJC6dKe2JfH6E8qc1Vh5NuX0DQM/i2Rz5bT6x
	 M6eQaiEMJjso369dMBbYbc1AGMryaqnF0eAHJrzDiW/rRM3/O2SKBdQOXvEcV8Ws+/6Sw
	 OF2NDn3q3/I7uNGdaOAxYC/BYdP7XI3cVsH6nrBGF919IDpL9/CO4jjQuzVqVcoKvQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942405;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=bLbwWtpyzHA8g9qYrGjA/0Ak0cq+PhmOMWJmeqsaAOs=;
	b=FUcYZMQhJt44MImB5RTqy5tOVUZ2796D2Xtj/6a4A22E3Y8mlSx0P4Wvm4Tv3jvmtgE1
	 +57N/j1wPYlH+VTwyxgQz2BcAlvQ7S8pYxoTGc4KB3hy4WyDiXr6WFRUOa7lImi/Xgeg3
	 1RY+ohKOVvkAa3NubI4FnkQwBqn9rmvVD4p3lwzn+7coLksj+PIfiLS4J37XQ752rg6Ef
	 FO/e9FLmAMm1zomnmNHQgSCmzIPWqut8Pi+hbJAJpDQZ9G7M7LDw6Yheqz8yj8cfITsFf
	 yWMLPF3t9HxBvONaWvCO4qwrH/aqM41R9H0ZqezGxguYua2Ps++xm+kQOOvQ7iIKT8Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942405;
	bh=bLbwWtpyzHA8g9qYrGjA/0Ak0cq+PhmOMWJmeqsaAOs=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=dkRHPRv6rrVTaRUIJvPMd0c89aMPsn6XtAPZqJCcaWBj98asKje1o3PiGv+217Cx5
	 VV/Vo5vwljUaaCalwHiD/PbGxlYuie57Pc24Rk31H5wJrAOpxXbH4DKMVqArZgRWdL
	 D/CoTAzmVA/SIBZzHO9yIEbG7wUHi+UFEK0rwzGO1vRTIZvenPjzgzI78e/XdqGy4F
	 0nSHuGyHUJUJfTDwdR2TIk2ykGk/LfwBXcNPXOa5eLXAR910sVLb0Xd88nF1tq3pPf
	 dgIVddkToXyHNedpLfETtM8MMKVUq5iK89HC3Rt1tkgPlrHDNQ/KP+Mg42A3RtpmVq
	 PWVVK6+fw8HKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E5C8040EAA;
	Thu, 10 Dec 2026 22:40:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B909F36A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AACBC81F85
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w49W8eSiBh0O for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AEEB981FAB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32f; helo=mail-ot1-x32f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=p+hE4I2v
Received: from mail-ot1-x32f.google.com (mail-ot1-x32f.google.com
 [IPv6:2607:f8b0:4864:20::32f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AEEB981FAB
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:51 +0000 (UTC)
Received: by mail-ot1-x32f.google.com with SMTP id
 46e09a7af769-8451a619da7so236170a34.1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942390; x=1797547190; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=wrVxZGbaC+LrHnxgBpk45vp09UfacmWw7FfIj7iJH8c=;
 b=p+hE4I2vMkwEv0Ndji2CJERUIBlBFA9VhwENLkQg+OC4SAZEOeVSfYceHuOda4+I0e
 pTa1pOBvy/LorY/9viFg+JU/aZxwWNXKtNBPTGgwEaqKlSfMgSFC2IYSrAZPatHhWY7O
 QT3J+Dx/3GCaIWZedn6ObK09WW+PW5z30qeXCPso4q5vYcqIqZuNfWpw7OToUHOwvJIv
 PJ9ZZQfUZ6vHAyWLVUvClxgVKh4MVbSh2GEKUJQxcQ6OuxFtDFRfHvn+jU3VttAPc2qY
 PACdBhxdimCd52eVn27YqeCUPnYWiK5AqqgP7A9UcwFsaQZZJqh4p238dZrUd2gmProC
 3NfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942390; x=1797547190;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wrVxZGbaC+LrHnxgBpk45vp09UfacmWw7FfIj7iJH8c=;
 b=HTsnqr96RkRpqT/4MSGaMMMB6n9IDsrg5/ugD8ICoSa0tut1QLEAecusVgJm/1iDvS
 1ezuQSXL3lzDxLUEdR1MWQo336LpZEkER09Wxh3YoZ8NVdz+BZYkUzO2mkiLK2jSyxXB
 9ar/+cEIioqeu14klr16JFlLRHhPo8SNUiEekyzHQD8957LckVXm/ZsxyhxqaS9vsqaK
 DyglWqVd4Aw7MBvwb8lIOKcaBTkWz4TFB6ZYL0aVbqVmXr0IqsJ5/5djN9OTpLYlJQuO
 Cbwl1/vuWXDA15oeVof/gH5FbkDIPHqOuRJSrh4liWcs2Q3bKFAhk5riMWWi9lxIsvBk
 1jyA==
X-Gm-Message-State: APuU4Z8Uwhed/B0G19qw/R8EgHpwtEUj4XS4kDxzq/xiy7M+70PeIPwu
 Wv3ClKQN03ijOOsX6qkUE2cdB7lJTwrwg0tVT0uwOOMZBhztOzG2CUkrsRtqHl5p8gk=
X-Gm-Gg: AZFdTZfMJSA95P9H2ENnYuDJw5kR923pTq6m3V+gjDKAk9CaB5RMQ8VhLeHRZxEiXLr
 IR2M3wb0qxd6KB2+NngWg5tFZGoq472ShZqZW81RqayJx0YcwvqlJm8i9vUrzIloO/BvpvWvIi2
 7ozXnjVBmBIWCFCRnttCfr/hb4qxsq6BzgBL7DPU/CzoBlObYuB0P1ln8wQ86H0ug3CVa9638w4
 /xpBU7elcraIPI20Ckn83twZED+RXh3RvC9uLwIYtsYbiOZ86zhrk1pj8bZCN00Fzo5Wijch7Nh
 3vwCwvLcOdqzFMikthRytjJCPkTOZuhchj61q56Wraq4Kv02s+JmeDy0AnCD0lsgFrHaYzdDI5n
 vyzIJiItQijXgEuARvseCrqP7GJPgPpBXoETfsEVSbBu5eRTe3rtLDGT9wgEhOH/e2QpMGH4tkM
 gB5nVkl5juGG7rYMcw3a3fe/TWn4EYnQLoikzKctVRR/J0oGfIVm4MxLPa2DLr7XqsaDcj42Iin
 y3f44CjG3Q0aUcbWKOeNChLCFiNePGu5GqfaAntb75/neUrqkkNkX+jYKBWxR6LraEogCXEWY8Y
 MCorvyV3nXMCkCYlvHvzHiMg9Oe+G2EHOPc4NFCn6RSxmPGFACGnU2Nl//uAjzDYdcOX7qpT5WH
 ISBh5ft16zhwFo2cIb3raGy2qXgkFMtbG/FhYqzWfzA3SZV0Lx9jj+6gzxDhKLMeWaKAnbh/h7/
 5HT8VbdRovkx5Kc9pCu3wQ9OQokIlQiLDQFFMw44ClbapsKHHoqgEtiMEsJ8ythm8ilOIdxgR+2
 vY8mS6jxjG2ELk3LxZ+Pffg
X-Received: by 2002:a05:6830:6815:b0:864:4a00:97c1 with SMTP id
 46e09a7af769-8645c012841mr1090158a34.28.1796942390682; 
 Thu, 10 Dec 2026 14:39:50 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 10 Dec 2026 15:37:59 -0700
Message-ID: <20261210223840.3536640-45-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/snagboot: bump to version 3.1.0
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

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/snagboot/snagboot.hash | 2 +-
 package/snagboot/snagboot.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/snagboot/snagboot.hash b/package/snagboot/snagboot.hash
index 7f28215061..1b2f4c5309 100644
--- a/package/snagboot/snagboot.hash
+++ b/package/snagboot/snagboot.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  084a48bfeb557014c194d64fe63ad376f203cd89ea28e1fc5d129bd08c91d29b  snagboot-3.0.1.tar.gz
+sha256  3c41afc5e88ae32c72761b8ba2b121838c7afbf954cf693fc80c89e485b83add  snagboot-3.1.0.tar.gz
 sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  LICENSE
diff --git a/package/snagboot/snagboot.mk b/package/snagboot/snagboot.mk
index 7a0c9612cd..57e37cb09b 100644
--- a/package/snagboot/snagboot.mk
+++ b/package/snagboot/snagboot.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-SNAGBOOT_VERSION = 3.0.1
+SNAGBOOT_VERSION = 3.1.0
 SNAGBOOT_SITE = $(call github,bootlin,snagboot,v$(SNAGBOOT_VERSION))
 SNAGBOOT_LICENSE = GPL-2.0
 SNAGBOOT_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
