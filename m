Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1EC606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:03:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GPz8CZ9Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVGlJALM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F1636608B4;
	Tue,  1 Dec 2026 02:03:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TJ33HeB0tH0q; Tue,  1 Dec 2026 02:03:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5437C6088C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090580;
	b=W1G9xDNb8V96FGkNNBE1ZOkj0jHxdn95SPRwE7VdyoNMou6gZI2xe2ze6V1hKHVCmTsf
	 mynJlpKQJHuxfcl9kymjLtzxF6y4g1SDGyMtB1pyFc9kOZzcbx+u5NN0u1bA4T2zwvLat
	 ALc4+H9zY/+0UCZQvbWmnQhXffOf75CMVj9+ugsYFzde+ZT0ssi+Z4iZAGcbrzPoZtmpP
	 mtfCebI0Qy2DH8eYTRxaAk3F+EmwAZ+HVaEXjJkO7LLjSFmIv8rc2nEvxdeqDFVCG+uKF
	 o309Kjv5W1drh96ilnu552+gCRgqzK9XQJlxMgPjUkzI1nHsH9HjSpUVe8Ay//t4Yew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090580;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=lG8hr1EexTO20vEjQxWdgKSl9w6RHGt4OefE8ubs5VM=;
	b=souFULlic89L02vTjrp5Ym2jLqH9H+6GUi+gT8L+fNwEPV3b/+7mnNVt4YhmIByWuyyU
	 Ys+7OmJfVBJk9hsXMQkG9D5JehJBFiGH6OjknQRVfazkChIAOYUwYADX2GjG+Gtl17osn
	 I3RXAfOE4uWQMHdG7DlzM449cVFbQu99F40hKnKjF6WcsPKGbL5FvqC5+LGG6K1BjGDsk
	 Bayrh48QBPP4jajVf1mQ2s+s00wRxQhuV32TYCg00RQlZdWYeyYS4d8NXb+Fe7ABnizue
	 q/NYZUhAZ5+ubpMATX/8J7lsONuTMR2V5LHtEKadFnUJV33B3mOZ0nIKL0HRL5fRZEw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVGlJALM;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090580;
	bh=lG8hr1EexTO20vEjQxWdgKSl9w6RHGt4OefE8ubs5VM=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=GPz8CZ9YFr0926gJHO4v5kfV9RNhEM42CYRfxMgMtLdAb5yA/r40yNX16oiLTzIra
	 MLo0RYDoeMcNzbM9p4AoKiRI3Jd0RUQHlaZILnhniR09Pt8kFGp+fAEc3pc+B5c9TK
	 WzvSE1BOLUjJVvCbXQZejqk1MToWFKvzsXSdDSHs1NPv096Grui3TGWym8S+psTYxT
	 G9OF9fkgKwVQD2BJ79i3KTP2WSvrHe4+iRQBtTr3QamqTuYI+j/X4v56Rc0LO8ngy1
	 /kdU+YscQFRlVZyncLHtSHAuIbsW8DF6nHqhXOr3RssIrACnNVlzpJchtNeJ1yV3bN
	 E7LV5qVA2qsZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5437C6088C;
	Tue,  1 Dec 2026 02:03:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 09577325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EE13D6084B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lvqG6KqIXFRu for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D34F060860
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2c; helo=mail-oa1-x2c.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=RVGlJALM
Received: from mail-oa1-x2c.google.com (mail-oa1-x2c.google.com
 [IPv6:2001:4860:4864:20::2c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D34F060860
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:50 +0000 (UTC)
Received: by mail-oa1-x2c.google.com with SMTP id
 586e51a60fabf-4932b13c4ccso6373087fac.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090570; x=1796695370; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0/6MYU73yu/27VYkbefBUQ2qVtuW9J0Nr5U/+k8oGMM=;
 b=RVGlJALMuCFgZGmMZm+S1TLNtFTreOe886s0kRZ/D1aiIwR2TuY28G6s3tji795b3B
 5qd4xfBlM35qr1ABNY4u0Xq+6zgO1k4n/s3X0ZU6yVMBqygT9XNjlTewwcJpAvcNytdD
 PVPiB+StjKGeRgte9tYbPYLKP2Nbdwqyy0HgEv5eI7mbNqZQAa7SOjOAv0nDl1tT+1KG
 /YeSuyMrqnwFLkdhuQDUbPWHRCYm6meZmuIsfM1m8roG78PNOprDqQOsxMPAlZbCJp86
 mP/7on+OV43hu+4J2sVrIrb3J7rrFV1V1NaBNfN5tP9QIQ+93oOtsT5QJRbAZBk/w+Tz
 bVKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090570; x=1796695370;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0/6MYU73yu/27VYkbefBUQ2qVtuW9J0Nr5U/+k8oGMM=;
 b=L3foyILRxAtzRhjX9Ig3r/pncNiofqmAp+rm6NfR/3RdMgIQLOEvP3tE+hHH+fv1Ct
 VC4warLHzlgfl9UsqNg1LCVBjzWPpzrn8cYjH9g8w7nHXSXocEodolkcEa5wF4X4m78O
 2iCDuG5wgOZDMGYdzj6xi0/LdKbFZKJ3MaLMFxghio6l2vP8ncdTT3o3FRT50cTojFST
 9ySC0j9C26lfEvWPLahYYuUXSc2QafDCPVn3RUu55kWtuGk0sAo+zlNvD9bWjnS1m4+4
 j7q9COCCCwDespLLiwyTxrT4ALgAtdKPFJyX3jMcsgvQcqUWkuTgOukS1C9DsDVaypgL
 +pSQ==
X-Gm-Message-State: APuU4Z99Rakv5gOmM76i2DbVVdv/Iq85vqPlDm5B1QyPCtmnJK0em0YS
 8LuVS1Y644g/dCvg/RejRL1Jf0sdR0x04Qb6zWRf+DJESRNOkkl0C+7bzj0Y6X/c/hY=
X-Gm-Gg: AZFdTZdQju+8aI3mUcZPPsHJ173T9iZs8YUgj01JAWRp5uws3RqrM4naBRrGJ1drO7e
 uQ7JHA9NBGaCHSEbuHUVjUOw4s/aH470yDTgG02KA7IeiTwiozFFmc8ESt4WwS6WxgsZWw9+e3G
 U+PPhf6Pv3ch5xY1hdeOuAe35KqJwxpQypqRotT90Yg98zui5SDXPH9mRMNyXUZuKgmaHlSoPKT
 UOzncKS2KZ5Bixn5krMTkurY5gvIoiR19CFttsswxAeE5bNV4kLTxif+OhCxY4UoGOcfwwv9Rfj
 Kvv+IxKwJ1Wj2rd2fKADKhnkALzODZ5W4lWcZSl1+fmftycjZLFFd7w1M0jhOJ5I6LhUqQFWHJx
 2kFuSFQQsS92oCwZqqCczlD5xUyHabL/J+ZRSIr+FVwH7B19wjykxUMqAXkxkRP1pwsqxBT5mxP
 k3jtMWcR7UUCLViMve1jwO5ovnDAtg9imG/Xq66bBuQ/sdIaI/slTDlwkMeeyowbTZTCfcvGmv0
 WduC5G7Oia+uMygucllPnT9VjIP5BchhAI8/TnsFy/077vcdW1ebZH9cR7BgA5o8QOymqGTSJzY
 jiPrqisEUdct+zfwiCLizOCY/Oqf/vu1t45D5L6l8lJVX64bwG41lkk6aoTgEji1M/ywNpAmD+Q
 fK3uhargA+OzM5fwhuiOqkE/Qmj+3KABAbud9ZKSs7b/yb5jUERNx3xSrNl/Hzyeo1Q1o/b2R9J
 7Wll0YyC9ucz1I8S/M4dq57HJH/F5Czo5uOk9j6UcWaT7Psow9MQuFQwjzE1NhDTbwjIx6T4XDP
 aJd
X-Received: by 2002:a05:6870:210d:b0:48f:e21d:f751 with SMTP id
 586e51a60fabf-4bc85af42f8mr31889732fac.58.1796090569558; 
 Mon, 30 Nov 2026 18:02:49 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:21 -0700
Message-ID: <20261201020116.1873731-56-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-xlsxwriter: bump to version 3.3.5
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Select the Python XML module used to parse custom ribbon definitions.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-xlsxwriter/Config.in              | 1 +
 package/python-xlsxwriter/python-xlsxwriter.hash | 4 ++--
 package/python-xlsxwriter/python-xlsxwriter.mk   | 4 ++--
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/package/python-xlsxwriter/Config.in b/package/python-xlsxwriter/Config.in
index 59fe3ba91c..9ff2698979 100644
--- a/package/python-xlsxwriter/Config.in
+++ b/package/python-xlsxwriter/Config.in
@@ -1,5 +1,6 @@
 config BR2_PACKAGE_PYTHON_XLSXWRITER
 	bool "python-xlsxwriter"
+	select BR2_PACKAGE_PYTHON3_PYEXPAT
 	select BR2_PACKAGE_PYTHON3_ZLIB
 	help
 	  A Python module for creating Excel XLSX files.
diff --git a/package/python-xlsxwriter/python-xlsxwriter.hash b/package/python-xlsxwriter/python-xlsxwriter.hash
index 2a396846c6..dac4d9e5e9 100644
--- a/package/python-xlsxwriter/python-xlsxwriter.hash
+++ b/package/python-xlsxwriter/python-xlsxwriter.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/xlsxwriter/json
-md5  5ff0e214918865da98e084153c2a5d1b  xlsxwriter-3.3.1.tar.gz
-sha256  0867761912cceac76f97ffa76eeda18c623ae9217f601be8512f55b1af4bdb6e  xlsxwriter-3.3.1.tar.gz
+md5  c7b7f9af875f33f8b4259ce55832ba82  xlsxwriter-3.3.5.tar.gz
+sha256  428f41ab403564b0c4572112aa1f6ff92bbe2a4a75eb2f18e4e631b8d3645808  xlsxwriter-3.3.5.tar.gz
 # Locally computed sha256 checksums
 sha256  79cd3a88b65ecd9996f4bbfb7f3adf0a75df366aa1d3bbb7fe150b9e43d5b4c7  LICENSE.txt
diff --git a/package/python-xlsxwriter/python-xlsxwriter.mk b/package/python-xlsxwriter/python-xlsxwriter.mk
index 6f92aa7b77..42f1a1a4d0 100644
--- a/package/python-xlsxwriter/python-xlsxwriter.mk
+++ b/package/python-xlsxwriter/python-xlsxwriter.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_XLSXWRITER_VERSION = 3.3.1
+PYTHON_XLSXWRITER_VERSION = 3.3.5
 PYTHON_XLSXWRITER_SOURCE = xlsxwriter-$(PYTHON_XLSXWRITER_VERSION).tar.gz
-PYTHON_XLSXWRITER_SITE = https://files.pythonhosted.org/packages/9c/fb/31bdbf3737222d92ef7d2db4d50089b2253dbbb63ceb6d20a4447f6b7ed0
+PYTHON_XLSXWRITER_SITE = https://files.pythonhosted.org/packages/bf/48/7f8ca4313f31fd49cd2461eb7e73cf5d18689a5f723f2eba15a32eadeb95
 PYTHON_XLSXWRITER_SETUP_TYPE = setuptools
 PYTHON_XLSXWRITER_LICENSE = BSD-2-Clause
 PYTHON_XLSXWRITER_LICENSE_FILES = LICENSE.txt
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
