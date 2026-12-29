Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1912D606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 11:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ltP/ND+Y;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXZqqE+2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ED9F980653;
	Tue, 29 Dec 2026 11:08:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EsWlqy7i-4dd; Tue, 29 Dec 2026 11:08:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1D48480798
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798542488;
	b=EXLf47MRoPkTKbiz6N/LJEoH2O3JqqQFaCcrVh6PYTF3vRsLfr7PR8s5DaMUtw1clk/N
	 xYtAdAEopE4S5YruN+hDVAW5uF/Sl6xHJeuJwP021/Ocij4KIqvtA4+M4XTN9pJ+ybe2p
	 dktrtVNG0zuGXqWod12FnsoJevMBFjueXt9kQTHbT/GWgmzXQI6AYUtgWTOR+4+G5LrE9
	 viVyWhR4ZKAVJh8eOv6rme0IqErKT1LQljJAd7yqecHUKkBImFH3ZdXKLFbI5SYIZx+7S
	 3r35C7w92kQWTz+AgEqZoIpBFdGGYCjL5klaS4DIuSg518z3sSjwQz9WCPUh/4cqJyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798542488;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Td2qRWE1lDaqP7bGkDa19/ehNqizx8lDRUGBe4F+ICk=;
	b=ULUUAPFGLRPAnYm0rjQSuSCxlMmEHQrAwW6x2czNIYHAfU9Kx7yF1nFSi90UuHw1fJPw
	 xXRKuoMWSXbqiiw+BkVjCMwrCp2kd83Qzw1Os7zbIvnGaLDt1GVv9gNuFrhfnpCFYjDLT
	 /WGYkVFtkGjXVXjM0gS/S+SN/K4TvClpbeFLUxVUfTlKe8pStEz3UEom8MkVSaFOjbwcp
	 oAiGSwMWWpt5JbQNjdv5Q0dpXw6vvjTsDtRlaOeaBpGkkn8pUfA/oMaIyM+NDkfKruEth
	 m0Q9pVeJSjzzs7EPt6GYxa6HBiY304t+wY6yMq7vYpcy1mCd8KGmYiXZ/bOK9JCic9w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798542488;
	bh=Td2qRWE1lDaqP7bGkDa19/ehNqizx8lDRUGBe4F+ICk=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=ltP/ND+YMvWqVoUC+siA/jh5VUf2XNcXqfB+aYdmNII6b0QzDNGaE0y0CZecmAp7M
	 EcxPYXrVJ6o8OMv11CrIwPiKUmxrJ7LAheLGcKuZlDWLMf2G7qjUoI+zT0QG5SZsRS
	 jwMw527PLFmVyoSfJw7Pq3NRGFOUrwSt1xoc0iygqP4HFjzal/srnPgAgsXBoQkTBM
	 icS53fgUWHqrbGEDNQPPmWOOXbsySxOZ7YkvDZxPYkJ/PNfPzFOfOBTy3FnKjE4WGy
	 238OBaMvXJjtdENl3B8M8mD3d+u85yPUdxKZpLuWkyIBl/ek+BPdX2fwYExblVzjGx
	 cGbRzO45nFMcA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1D48480798;
	Tue, 29 Dec 2026 11:08:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E61EA0F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:08:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6BDA940127
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:08:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iV4qN7FwL8qW for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 11:08:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 4C8BA40087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=QXZqqE+2
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4C8BA40087
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:08:04 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bdd71a0288so37306405e9.1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 03:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798542483; x=1799147283; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=AEtsfVIvOy2InNNRf+TgI8mHpSZEO8WTNUyFgwF+UHM=;
 b=QXZqqE+29jxAYPqgzlIF8F3LGzx3c9k3mZwsXU8V/cIsUfQEEKbgakZJ6DTW1x97QE
 K+8UvuttT6DVBcUfr5fNQ7Vu0XgnhOylSe0o9sJg+5mHPJi7I8PuUDu7t8o30QgiRBFJ
 ozLx0w+gR24KgfoAFmz9ZHpIuVak3gMwVKeTolGAAL8w/FcuTIM1qTMtAfDAC3RDkBJd
 57m5I3H1Yxx+S0xdQ66NgcRI2X7JAwl6yG9WUVJpxqfure40qrw29CtUgvigCidTpXD6
 06gD2VAuw0njOYfp0GIWdkZT64b8V4BPFZ1YJr6KfcfLMge+nx1cgfS1xnvAHWyMcJeV
 ua/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798542483; x=1799147283;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AEtsfVIvOy2InNNRf+TgI8mHpSZEO8WTNUyFgwF+UHM=;
 b=t7in3M/rbC5UunnrvVWOca0qaK8Hs/r54D/LkFGNUtpQ4jmTzc302C/BYkodAoiBub
 gnfL5pQoI+23K1RMrdEDTq1jkUxjcKFd85e5mAStjCIzY839NvccSySo8NAtK+o/hqXd
 DLVeKjAW6kz5sXBzhXro0qxtrUpz1ZDuW7eeAJ939VjzmzZS5ZoNcXnlmPRaEzU3EJDl
 b2EaJPi0Kn4Brj3yM7Gff76apF7EbhZsAx8UcEHlDKx/rvyiH4KVQuoerKZw1QW4POWy
 9A7+X6lTok6UE3l9MtMO3jUSGbQN8DLWZ3W1Q/RXrhsnWIOPr41RZ8l062NmZ01mz+r6
 0O9Q==
X-Gm-Message-State: AB4q+uEWxBNV/EjKmKYxN7Zc5TGTmGiqssZfbrm+2KIEnaagY1JXWSe3
 C1z3LGRG/T01mnZt20BHpd3ICRl/S9qtiIX0qqJEN1D7dXiMz1FLLYmHXQTE8McN
X-Gm-Gg: AZFdTZdMr61QOrXq0nb0DPe7bHfQ0ci+UFDXqy0a8cf8NHZ+33vJOl2cSLrlAyBGdwp
 oRBh/p4QLDl/0t+maGcR6xL/5CCRvPL4G04Hb7j9LMw5DPfO+TcBApbIDTkIh5VIsOwwtUgPZ5Q
 d4Be9AVJ0UhtRQ6sB+vIKsfzFV/rzO0VoG3xcxnDGEB7NpPxUmm37xxD/owO0vN70O7BqiJ3SlT
 0pkSB8+RoxH3A/wQiU8Z6ZZCRVml24lDb4qScvj38OmgBkH++xbF5z9/MaJofarROrF1YPRTyVK
 eEqjIBZ9W1c2Pwrr/7+g3DVSp5QveJ0yuCOeKxcMfG19Y4tC1e0CHQK+eXMoZqArNk+747ny8d6
 0/MHWnxPtT/i0iCo6sumT7Iio/Va17qVoJP5VcSn4F6opeAhXASuBYXGX/S/Mqvcgf1md54ZTc4
 9Tfm6d1tDMduGG7d4N18gMkROGyIzFE8xEuyIGTWooC7P5n5KL5f/c3eDmITTTdoKAETIr0a4Bi
 xUbph3P2oWmARYsoAp4oho7iFhgWQQ9KFBzrgBBqX/6MQQrCxhejmoiIDhgP0GS7Xbnhaph0inD
 Q5aKDCye8VIYsBYvf4xhPRId+8rqc5iku3uEaL/BR0pw89gGNNdXjnRdkSiiraznayf17SR4
X-Received: by 2002:a05:600c:a305:b0:4bf:3357:2ee0 with SMTP id
 5b1f17b1804b1-4bf3357305dmr86157855e9.10.1798542482925; 
 Tue, 29 Dec 2026 03:08:02 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdc8598d1fsm380856345e9.4.2026.12.29.03.08.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:08:01 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Tue, 29 Dec 2026 12:08:00 +0100
Message-ID: <20261229110800.2860196-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-cppy: fix build without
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
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Marcus Hoffmann <buildroot@bubu1.eu>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cppy lists wheel in the build requirements of its pyproject.toml, so
the build fails when host-python-wheel is not installed:

  ERROR Unmet dependencies (checked against .../host/bin/python3):
          wheel
                  wanted: any
                  found: not installed

It worked until commit 13b242fdaf77 ("package/python-setuptools: remove
obsolete wheel dependency"), because host-python-setuptools installed
host-python-wheel.

setuptools does not need wheel since version 70.1. So add a patch that
drops it from the requirements, like for the other packages.

This also breaks python-kiwisolver and python-matplotlib, which need
host-python-cppy.

Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 ...-pyproject.toml-do-not-require-wheel.patch | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 package/python-cppy/0001-pyproject.toml-do-not-require-wheel.patch

diff --git a/package/python-cppy/0001-pyproject.toml-do-not-require-wheel.patch b/package/python-cppy/0001-pyproject.toml-do-not-require-wheel.patch
new file mode 100644
index 0000000000..210dfa6ba6
--- /dev/null
+++ b/package/python-cppy/0001-pyproject.toml-do-not-require-wheel.patch
@@ -0,0 +1,36 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
+Date: Tue, 29 Dec 2026 11:49:31 +0100
+Subject: [PATCH] pyproject.toml: do not require wheel
+
+setuptools builds wheels without the wheel package since version 70.1,
+and older versions ask for it by themselves. So there is no need to
+list it here.
+
+It breaks the builds without isolation when wheel is not installed:
+
+  ERROR Unmet dependencies (checked against .../host/bin/python3):
+          wheel
+                  wanted: any
+                  found: not installed
+
+Upstream: https://github.com/nucleic/cppy/pull/59
+
+Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 4fcf14c..04181c0 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -42,7 +42,7 @@ changelog = "https://github.com/nucleic/cppy/blob/main/releasenotes.rst"
+ 
+ 
+ [build-system]
+-requires = ["setuptools>=61.2", "wheel", "setuptools_scm[toml]>=3.4.3"]
++requires = ["setuptools>=61.2", "setuptools_scm[toml]>=3.4.3"]
+ build-backend = "setuptools.build_meta"
+ 
+ [tool.setuptools]
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
